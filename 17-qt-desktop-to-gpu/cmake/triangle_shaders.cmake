function(course_triangle_shaders target headers vertex fragment)
    get_target_property(qmake Qt6::qmake IMPORTED_LOCATION)
    get_filename_component(qt_bin "${qmake}" DIRECTORY)
    find_program(COURSE_QSB qsb HINTS "${qt_bin}" NO_DEFAULT_PATH REQUIRED)
    target_include_directories(${target} PRIVATE "${headers}")
    set(shader_dir "${CMAKE_CURRENT_BINARY_DIR}/${target}-shaders")
    foreach(stage vert frag)
        if(stage STREQUAL "vert")
            set(input "${vertex}")
        else()
            set(input "${fragment}")
        endif()
        set(output "${shader_dir}/triangle.${stage}.spv")
        add_custom_command(OUTPUT "${output}"
            COMMAND "${CMAKE_COMMAND}" -E make_directory "${shader_dir}"
            COMMAND "${COURSE_QSB}" -o "${shader_dir}/triangle.${stage}.qsb" "${input}"
            COMMAND "${COURSE_QSB}" -x spirv,100 -o "${output}" "${shader_dir}/triangle.${stage}.qsb"
            DEPENDS "${input}" VERBATIM)
        set_source_files_properties("${output}" PROPERTIES QT_RESOURCE_ALIAS "triangle.${stage}.spv")
        list(APPEND outputs "${output}")
    endforeach()
    qt_add_resources(${target} course_shaders PREFIX "/" FILES ${outputs})
endfunction()
