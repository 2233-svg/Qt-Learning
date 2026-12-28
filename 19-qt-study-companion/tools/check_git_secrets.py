"""Check this project's Git content without printing credential values."""

import argparse
import ctypes
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys


HOOK_PROJECT = os.environ.get("STUDY_COMPANION_GIT_PROJECT")
PROJECT = Path(HOOK_PROJECT).resolve() if HOOK_PROJECT else Path(__file__).resolve().parents[1]
GIT_DIRECTORY = Path.cwd() if HOOK_PROJECT else PROJECT
CREDENTIAL_PREFIX = "QtLearning.StudyCompanion.ApiKey/"
TOKEN_PATTERNS = (
    re.compile(rb"\b(?:sk-[A-Za-z0-9_-]{16,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,})"),
    re.compile(rb"(?i)\bbearer +[A-Za-z0-9_.+/=-]{20,}"),
    re.compile(rb"""(?i)\b(?:api[_-]?key|access[_-]?token|client[_-]?secret)["']?\s*[:=]\s*["'][A-Za-z0-9_.+/=-]{16,}["']"""),
)


def git(*args, data=None):
    return subprocess.run(
        ["git", "-C", str(GIT_DIRECTORY), *args], input=data,
        stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True,
    ).stdout


def windows_keys():
    if os.name != "nt":
        return []
    from ctypes import wintypes as win

    class Credential(ctypes.Structure):
        _fields_ = [
            ("flags", win.DWORD), ("type", win.DWORD), ("target", win.LPWSTR),
            ("comment", win.LPWSTR), ("last_written", win.FILETIME),
            ("size", win.DWORD), ("blob", ctypes.c_void_p), ("persist", win.DWORD),
            ("attribute_count", win.DWORD), ("attributes", ctypes.c_void_p),
            ("alias", win.LPWSTR), ("username", win.LPWSTR),
        ]

    credentials_type = ctypes.POINTER(ctypes.POINTER(Credential))
    api = ctypes.WinDLL("Advapi32", use_last_error=True)
    api.CredEnumerateW.argtypes = [win.LPCWSTR, win.DWORD, ctypes.POINTER(win.DWORD),
                                   ctypes.POINTER(credentials_type)]
    api.CredEnumerateW.restype = win.BOOL
    api.CredFree.argtypes = [ctypes.c_void_p]
    api.CredFree.restype = None
    count = win.DWORD()
    credentials = credentials_type()
    if not api.CredEnumerateW(CREDENTIAL_PREFIX + "*", 0, ctypes.byref(count), ctypes.byref(credentials)):
        if ctypes.get_last_error() == 1168:  # ERROR_NOT_FOUND
            return []
        raise ctypes.WinError(ctypes.get_last_error())

    keys = []
    try:
        for index in range(count.value):
            item = credentials[index].contents
            if item.type == 1 and item.size and item.target.startswith(CREDENTIAL_PREFIX):
                keys.append(ctypes.string_at(item.blob, item.size))
                ctypes.memset(item.blob, 0, item.size)
    finally:
        api.CredFree(credentials)
    return keys


def has_secret(content, keys):
    return any(key in content for key in keys) or any(pattern.search(content) for pattern in TOKEN_PATTERNS)


def private_filename(path):
    name = path.name.lower()
    return (name == ".env" or name.startswith(".env.") or
            path.suffix.lower() in {".key", ".pem", ".pfx", ".p12"} or
            "secrets" in path.parts)


def changed_commits(scope, action):
    if action == "history":
        return git("rev-list", "--full-history", "--all", "--", scope).splitlines()

    revisions = set()
    for line in sys.stdin:
        _, local, _, remote = line.split()
        if set(local) == {"0"}:
            continue
        revisions.add(local)
        if set(remote) != {"0"}:
            try:
                git("cat-file", "-e", remote + "^{commit}")
            except subprocess.CalledProcessError:
                continue
            revisions.add("^" + remote)
    if not revisions:
        return []
    return git("rev-list", "--full-history", "--stdin", "--", scope,
               data="\n".join(sorted(revisions)).encode()).splitlines()


def committed_files(scope, action):
    seen = set()
    for commit in changed_commits(scope, action):
        entries = git("ls-tree", "-r", "-z", "--full-tree", commit.decode(), "--", scope)
        for entry in entries.split(b"\0"):
            if not entry:
                continue
            metadata, filename = entry.split(b"\t", 1)
            _, kind, oid = metadata.split()
            if kind != b"blob" or (filename, oid) in seen:
                continue
            seen.add((filename, oid))
            yield Path(os.fsdecode(filename)), git("cat-file", "blob", oid.decode())


def worktree_files(root, scope):
    names = git("ls-files", "-z", "--cached", "--others", "--exclude-standard", "--full-name", "--", scope)
    for filename in set(names.split(b"\0")) - {b""}:
        path = Path(os.fsdecode(filename))
        full_path = root / path
        if full_path.is_symlink():
            yield path, os.fsencode(os.readlink(full_path))
        elif full_path.is_file():
            yield path, full_path.read_bytes()


def install_hook(root):
    hooks = Path(os.fsdecode(git("rev-parse", "--path-format=absolute", "--git-path", "hooks").strip()))
    path = hooks / "pre-push"
    scanner = hooks / "study-companion-secret-check.py"
    runner = shlex.quote(Path(sys.executable).as_posix())
    script = shlex.quote(scanner.as_posix())
    project = shlex.quote(PROJECT.relative_to(root).as_posix())
    hooks.mkdir(parents=True, exist_ok=True)
    body = f"#!/bin/sh\nexport STUDY_COMPANION_GIT_PROJECT={project}\nexec {runner} {script} push\n"
    with path.open("x", encoding="utf-8", newline="\n") as hook:
        scanner.write_bytes(Path(__file__).read_bytes())
        hook.write(body)
    path.chmod(0o755)
    print("Installed this project's local pre-push check.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["worktree", "history", "push", "install"], nargs="?", default="worktree")
    action = parser.parse_args().action
    root = Path(os.fsdecode(git("rev-parse", "--show-toplevel").strip())).resolve()
    if action == "install":
        install_hook(root)
        return 0

    local_keys = windows_keys()
    local_keys.extend(os.environ.get(name, "").strip().encode() for name in
                      ("STUDY_COMPANION_API_KEY", "OPENAI_API_KEY"))
    keys = [key for key in local_keys if len(key) >= 8]
    keys.extend(key.decode("utf-8", errors="replace").encode("utf-16-le") for key in keys[:])
    # Use a root-relative pathspec even when Git runs from the project subdirectory.
    scope = ":(top,literal)" + PROJECT.relative_to(root).as_posix() if PROJECT != root else ":(top)"
    files = worktree_files(root, scope) if action == "worktree" else committed_files(scope, action)
    suspect = set()
    for path, content in files:
        if private_filename(path) or has_secret(os.fsencode(path), keys) or has_secret(content, keys):
            suspect.add(path)
    for path in sorted(suspect):
        label = "[redacted filename]" if has_secret(os.fsencode(path), keys) else str(path)
        print(f"Possible credential or private file: {label}", file=sys.stderr)
    if not suspect:
        print("Study Companion credential check passed.")
    return bool(suspect)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except FileExistsError:
        sys.exit("A pre-push hook already exists. Its contents were preserved.")
    except (OSError, subprocess.CalledProcessError, ValueError):
        sys.exit("The Study Companion credential check could not be completed.")
