"""Compile and run guided lessons and selected contrast experiments without windows.

Python 3.10+, CMake 3.24+, a C++20 compiler and the configured Qt kit are required.
Generated projects, logs and experimental output stay under .build.
"""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse
import json
import os
import subprocess
import sys
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--course', help='Comma-separated course IDs; default: every shared workbench')
    parser.add_argument('--generator', help='CMake generator; default: CMake selection')
    parser.add_argument('--configuration', default='Debug', choices=['Debug', 'Release'])
    parser.add_argument('--jobs', type=int, default=4)
    parser.add_argument('--gtest-source', type=Path, help='Optional offline GoogleTest 1.14 source')
    parser.add_argument('--native-graphics', action='store_true',
                        help='Also run exercises that need a desktop and native OpenGL/Vulkan')
    parser.add_argument('--project-lessons', action='store_true',
                        help='Only run the project integration exercises')
    args = parser.parse_args()
    if args.jobs < 1 or args.jobs > 16:
        parser.error('--jobs must be between 1 and 16')
    selected = set(args.course.split(',')) if args.course else None
    scratch = ROOT / '.build/guided-curriculum'
    scratch.mkdir(parents=True, exist_ok=True)
    build = scratch / 'out'
    catalog = json.loads((ROOT / 'tools/learning-workbench/catalog.json').read_text(encoding='utf-8'))
    checks_file = Path(__file__).with_name('lesson_checks.json')
    checks = json.loads(checks_file.read_text(encoding='utf-8')) if checks_file.exists() else {}
    config = json.loads((ROOT / 'tools/qt-toolchain.json').read_text(encoding='utf-8'))
    qt = Path(config['qtPrefix'])
    if not qt.is_absolute():
        qt = ROOT / qt
    env = dict(os.environ, QT_QPA_PLATFORM='offscreen', QT_PLUGIN_PATH=str(qt / 'plugins'),
               PATH=str(qt / 'bin') + os.pathsep + os.environ['PATH'])
    if os.name == 'nt' and env.get('SystemRoot') and not env.get('QT_QPA_FONTDIR'):
        env['QT_QPA_FONTDIR'] = str(Path(env['SystemRoot']) / 'Fonts')
    # GoogleTest fatal failures and CRT assertions are logged instead of opening dialogs.
    flags = subprocess.CREATE_NO_WINDOW if os.name == 'nt' else 0
    cmake = [
        'cmake_minimum_required(VERSION 3.24)',
        'project(GuidedCurriculumCheck LANGUAGES CXX)',
        f'include("{ROOT.as_posix()}/common/Utf8.cmake")',
        f'include("{ROOT.as_posix()}/cmake/QtLearningQt.cmake")',
        'find_package(Threads REQUIRED)',
        'set(CMAKE_CXX_STANDARD 20)', 'set(CMAKE_CXX_STANDARD_REQUIRED ON)',
        'set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin/$<CONFIG>")',
        f'set(IO_DATA_DIR "{ROOT.as_posix()}/05-cpp-file-io-practice/data")',
        f'set(IO_OUTPUT_DIR "{scratch.as_posix()}/io-output")',
        f'configure_file("{ROOT.as_posix()}/05-cpp-file-io-practice/cmake/practice_paths.h.in" practice_paths.h @ONLY)',
        f'include_directories("${{CMAKE_CURRENT_BINARY_DIR}}" "{ROOT.as_posix()}/tools/learning-workbench" "{ROOT.as_posix()}/common" "{ROOT.as_posix()}/03-cpp-data-structures-and-algorithms/workbench/src")',
    ]
    cases, modules = [], set()
    needs_gtest = False
    seen_courses = set()
    for location in catalog:
        course_id = location['id']
        if 'workbench' not in location or (selected and course_id not in selected):
            continue
        seen_courses.add(course_id)
        folder = ROOT / location['folder']
        course = json.loads((folder / 'workbench/course.json').read_text(encoding='utf-8'))
        for lesson in course['lessons']:
            if lesson.get('interactive'):
                continue
            if lesson.get('nativeGraphics') and not args.native_graphics:
                continue
            if args.project_lessons and not lesson['id'].startswith('project-'):
                continue
            key = course_id + '/' + lesson['id']
            required = ['goal', 'exercise', 'prediction', 'expected']
            if course.get('navigation') != 'chapters':
                required.append('practice')
            for field in required:
                if not lesson.get(field):
                    raise ValueError(f'{key}: missing {field}')
            code = (folder / lesson['source']).read_text(encoding='utf-8').replace(
                '@NODE_VALUE@', str(lesson.get('inputDefault', 5)))
            specification = checks.get(key, {})
            variants = [('', code, specification)]
            for index, mutation in enumerate(specification.get('mutations', []), 1):
                if mutation['from'] not in code:
                    raise ValueError(f'{key}: mutation does not match source: {mutation["from"]}')
                variants.append((f'_edit{index}', code.replace(mutation['from'], mutation['to']), mutation))
            for suffix, source, expectation in variants:
                target = course_id + '_' + lesson['id'].replace('-', '_') + suffix
                copied = scratch / (target + '.cpp')
                if not copied.exists() or copied.read_text(encoding='utf-8') != source:
                    copied.write_text(source, encoding='utf-8')
                extras = ' '.join(f'"{(folder / p).as_posix()}"' for p in lesson.get('extra', []))
                cmake.append(f'add_executable({target} "{copied.as_posix()}" {extras})')
                includes = ' '.join(f'"{(folder / p).as_posix()}"' for p in lesson.get('include', []))
                if includes:
                    cmake.append(f'target_include_directories({target} PRIVATE {includes})')
                cmake.append(f'set_property(TARGET {target} PROPERTY CXX_STANDARD {lesson.get("standard", 20)})')
                if lesson.get('automoc'):
                    cmake.append(f'set_property(TARGET {target} PROPERTY AUTOMOC ON)')
                if lesson.get('shaders'):
                    vertex, fragment = [(folder / shader).as_posix() for shader in lesson['shaders']]
                    cmake.extend([
                        'find_path(EXERCISE_VULKAN_HEADERS vulkan/vulkan.h HINTS "$ENV{VULKAN_SDK}/Include" '
                        f'"$ENV{{VULKAN_SDK}}/include" "{ROOT.as_posix()}/.build/optional-deps/Vulkan-Headers-1.3.290/include" REQUIRED)',
                        f'include("{ROOT.as_posix()}/17-qt-desktop-to-gpu/cmake/triangle_shaders.cmake")',
                        f'course_triangle_shaders({target} "${{EXERCISE_VULKAN_HEADERS}}" "{vertex}" "{fragment}")',
                    ])
                libs = ['Threads::Threads'] + ['Qt6::' + p for p in lesson.get('qt', [])]
                modules.update(lesson.get('qt', []))
                if lesson.get('gtest'):
                    needs_gtest = True
                    libs.append('GTest::gtest_main')
                    cmake.extend(['if(MSVC)', f'target_sources({target} PRIVATE "{ROOT.as_posix()}/tools/learning-workbench/runner/gtest_runtime.cpp")', 'endif()'])
                if os.name == 'nt' and lesson.get('sockets'):
                    libs.append('ws2_32')
                cmake.append(f'target_link_libraries({target} PRIVATE {" ".join(libs)})')
                cases.append((target, lesson, expectation, bool(suffix)))
    if selected and selected != seen_courses:
        raise ValueError(f'Unknown shared-workbench IDs: {selected-seen_courses}')
    prerequisites = ['find_package(Qt6 6.5 REQUIRED COMPONENTS ' + ' '.join(sorted(modules)) + ')'] if modules else []
    if needs_gtest:
        prerequisites += ['find_package(GTest 1.14 CONFIG QUIET)', 'if(NOT GTest_FOUND)',
                          'include(FetchContent)', 'set(BUILD_GMOCK OFF CACHE BOOL "" FORCE)',
                          'set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)']
        gtest_source = args.gtest_source or os.environ.get('QT_LEARNING_GOOGLETEST_SOURCE')
        if gtest_source:
            prerequisites.append(f'set(FETCHCONTENT_SOURCE_DIR_GOOGLETEST "{Path(gtest_source).resolve().as_posix()}")')
        prerequisites += ['FetchContent_Declare(googletest URL https://codeload.github.com/google/googletest/zip/refs/tags/v1.14.0 DOWNLOAD_EXTRACT_TIMESTAMP TRUE)',
                          'FetchContent_MakeAvailable(googletest)', 'endif()']
    cmake[5:5] = prerequisites
    (scratch / 'CMakeLists.txt').write_text('\n'.join(cmake)+'\n', encoding='utf-8')

    def command(arguments, name):
        log = scratch / name
        with log.open('wb') as output:
            result = subprocess.run(arguments, stdout=output, stderr=subprocess.STDOUT,
                                    env=env, creationflags=flags)
        if result.returncode:
            raise RuntimeError(f'{name}: failed; see {log}')

    configure = ['cmake', '-S', str(scratch), '-B', str(build),
                 '-DCMAKE_BUILD_TYPE=' + args.configuration]
    if args.generator:
        configure += ['-G', args.generator]
    command(configure, 'configure.log')
    command(['cmake', '--build', str(build), '--config', args.configuration, '--parallel', str(args.jobs)], 'build.log')

    def verify(case):
        target, lesson, expectation, is_mutation = case
        runtime = scratch / 'runs' / target
        runtime.mkdir(parents=True, exist_ok=True)
        executable = build / 'bin' / args.configuration / (target + ('.exe' if os.name == 'nt' else ''))
        gtest = lesson.get('gtest')
        xml_report = runtime / 'gtest-results.xml'
        if gtest:
            xml_report.unlink(missing_ok=True)
        process_args = ['--gtest_color=no', '--gtest_output=xml:gtest-results.xml'] if gtest else lesson.get('args', [])
        run_env = env
        if 'WebEngineWidgets' in lesson.get('qt', []) and not env.get('QTWEBENGINE_CHROMIUM_FLAGS'):
            run_env = dict(run_env, QTWEBENGINE_CHROMIUM_FLAGS='--disable-gpu')
        if lesson.get('nativeGraphics'):
            run_env = {key: value for key, value in run_env.items() if key != 'QT_QPA_PLATFORM'}
            if os.name == 'nt':
                run_env['QT_QPA_PLATFORM'] = 'windows'
        if os.name == 'nt' and gtest and not str(runtime).isascii():
            # GoogleTest 1.14 opens its XML report with a narrow absolute path on Windows.
            # The workbench's normal temporary run directory is already outside the checkout.
            from tempfile import TemporaryDirectory
            with TemporaryDirectory(prefix='qt-gtest-') as temporary:
                result = subprocess.run([str(executable), *process_args], cwd=temporary, capture_output=True,
                                        stdin=subprocess.DEVNULL, env=run_env, creationflags=flags, timeout=20)
                report_file = Path(temporary) / 'gtest-results.xml'
                if report_file.is_file():
                    xml_report.write_bytes(report_file.read_bytes())
        else:
            result = subprocess.run([str(executable), *process_args], cwd=runtime, capture_output=True,
                                    stdin=subprocess.DEVNULL, env=run_env, creationflags=flags, timeout=20)
        output = result.stdout.decode('utf-8', errors='replace')
        frames = [json.loads(line[6:]) for line in output.splitlines() if line.startswith('TRACE ')]
        report = dict(exit_code=result.returncode, frames=frames, stdout=output,
                      stderr=result.stderr.decode('utf-8', errors='replace'))
        (runtime / 'result.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf-8')
        if gtest:
            try:
                tests = ET.parse(xml_report).findall('.//testcase[@status="run"]')
            except (OSError, ET.ParseError) as error:
                raise ValueError(f'{target}: missing or invalid GoogleTest report; see {runtime}') from error
            has_observations = bool(tests)
        else:
            has_observations = bool(frames)
        if result.returncode != expectation.get('exit', 0) or not has_observations:
            raise ValueError(f'{target}: unexpected exit {result.returncode} or missing observations; see {runtime}')
        flattened = json.dumps(frames, ensure_ascii=False) + '\n' + output
        for evidence in expectation.get('contains', []):
            if evidence not in flattened:
                raise ValueError(f'{target}: missing evidence {evidence!r}; see {runtime}')
        if 'frames' in expectation and len(frames) != expectation['frames']:
            raise ValueError(f'{target}: got {len(frames)} frames, expected {expectation["frames"]}')
        failed_frames = sum(bool(frame.get('failed')) for frame in frames)
        if failed_frames != expectation.get('failed_frames', 0):
            raise ValueError(f'{target}: unexpected failed observations: {failed_frames}; see {runtime}')
        outcomes = {outcome['id'] for outcome in lesson.get('outcomes', [])}
        observed = {frame['checkpoint'] for frame in frames if 'checkpoint' in frame}
        if observed != outcomes:
            raise ValueError(f'{target}: expected checkpoints {outcomes}, got {observed}; see {runtime}')
        return dict(name=target, frames=len(frames), evidence=len(expectation.get('contains', [])),
                    mutation=is_mutation)

    results, failures = [], []
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(verify, case) for case in cases]
        for future in futures:
            try:
                results.append(future.result())
            except (ValueError, subprocess.TimeoutExpired) as error:
                failures.append(str(error))
    if failures:
        raise ValueError('\n'.join(failures))
    report = dict(courses=len(seen_courses), lessons=sum(not x['mutation'] for x in results),
                  mutations=sum(x['mutation'] for x in results), results=results)
    (scratch / 'report.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf-8')
    print(f'Passed {report["lessons"]} guided lessons and {report["mutations"]} contrast experiments across {report["courses"]} courses.')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, RuntimeError, subprocess.TimeoutExpired) as error:
        print(error, file=sys.stderr)
        sys.exit(1)
