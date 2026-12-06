"""Offline SQLite lab; each invocation uses an automatically removed temporary directory."""
from pathlib import Path
from contextlib import closing
import sqlite3
import sys
import tempfile


def check(condition, message):
    if not condition:
        raise RuntimeError(message)


def migrate_v2(connection):
    with connection:
        connection.execute("ALTER TABLE tasks ADD COLUMN status TEXT NOT NULL DEFAULT 'open'")
        connection.execute("CREATE INDEX tasks_status_idx ON tasks(status)")
        connection.execute("PRAGMA user_version = 2")


def main():
    scratch = Path(__file__).resolve().parents[2] / ".build" / "workplace-sql"
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="session-", dir=scratch) as temporary:
        root = Path(temporary)
        database = root / "practice.sqlite"
        backup = root / "backup.sqlite"
        restored = root / "restored.sqlite"
        print("[05] SQLite transactions / query plan / migration / backup")
        print("temporary directory:", root)
        connection = sqlite3.connect(database)
        try:
            with connection:
                connection.execute("CREATE TABLE tasks(id INTEGER PRIMARY KEY, title TEXT NOT NULL)")
                connection.execute("PRAGMA user_version = 1")
                connection.execute("INSERT INTO tasks VALUES(?, ?)", (1, "first"))
            try:
                with connection:
                    connection.execute("INSERT INTO tasks VALUES(?, ?)", (2, "must roll back"))
                    connection.execute("INSERT INTO tasks VALUES(?, ?)", (1, "duplicate primary key"))
            except sqlite3.IntegrityError:
                print("duplicate key -> rollback whole transaction")
            else:
                raise RuntimeError("duplicate key was unexpectedly accepted")
            count = connection.execute("SELECT COUNT(*) FROM tasks").fetchone()[0]
            check(count == 1, "transaction partially committed")
            print("after rollback: row_count=", count)
            hostile_title = "name'); DROP TABLE tasks; --"
            with connection:
                connection.execute("INSERT INTO tasks VALUES(?, ?)", (2, hostile_title))
            check(connection.execute("SELECT title FROM tasks WHERE id=?", (2,)).fetchone()[0]
                  == hostile_title, "parameter binding did not preserve literal text")
            print("bound input remains plain data; tasks table still exists")

            # Backup before migration using SQLite's consistent backup API, not an open-file copy.
            with closing(sqlite3.connect(backup)) as saved:
                connection.backup(saved)
            migrate_v2(connection)
            check(connection.execute("PRAGMA user_version").fetchone()[0] == 2, "schema version not updated")
            check(connection.execute("SELECT status FROM tasks WHERE id=1").fetchone()[0] == "open",
                  "migration failed to retain old rows")
            print("migration v1 -> v2: old rows retained, default status=open")
            with connection:
                connection.executemany("INSERT INTO tasks(id,title,status) VALUES(?,?,?)",
                                       [(index, f"task-{index}", "done" if index == 500 else "open")
                                        for index in range(3, 1003)])
            plan = connection.execute(
                "EXPLAIN QUERY PLAN SELECT id FROM tasks INDEXED BY tasks_status_idx WHERE status=?",
                ("done",),
            ).fetchall()
            for row in plan:
                print("query plan:", row)
            # INDEXED BY makes this a deterministic index demonstration, not a claim that
            # every real workload should force an index or that the planner always chooses it.
            check(any("tasks_status_idx" in row[3] for row in plan), "expected index missing")
            check(connection.execute("SELECT id FROM tasks WHERE status=?", ("done",)).fetchall()
                  == [(500,)], "filtered query returned unexpected rows")
        finally:
            connection.close()
        with closing(sqlite3.connect(database)) as reopened:
            check(reopened.execute("PRAGMA user_version").fetchone()[0] == 2, "migration did not persist")
            check(reopened.execute("SELECT COUNT(*) FROM tasks").fetchone()[0] == 1002,
                  "reopened database lost rows")
        with closing(sqlite3.connect(backup)) as saved:
            check(saved.execute("PRAGMA user_version").fetchone()[0] == 1, "backup is not the pre-migration schema")
            check(saved.execute("SELECT COUNT(*) FROM tasks").fetchone()[0] == 2, "backup data mismatch")
            with closing(sqlite3.connect(restored)) as recovery:
                saved.backup(recovery)
        with closing(sqlite3.connect(restored)) as recovery:
            check(recovery.execute("PRAGMA user_version").fetchone()[0] == 1, "restored schema mismatch")
            check(recovery.execute("SELECT COUNT(*) FROM tasks").fetchone()[0] == 2, "restored rows mismatch")
        print("reopen, pre-migration backup, and restore into a new database verified")
    print("temporary databases removed")
    print("PASS")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    main()
