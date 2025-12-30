
function(copy_src_dir_to_dest_dir srcDir destDir overwrite)
    # 1. 将传入的路径转换为绝对路径
    get_filename_component(ABS_SRC "${srcDir}" ABSOLUTE)
    get_filename_component(ABS_DEST "${destDir}" ABSOLUTE)

    # 2. 检查源目录是否存在
    if(NOT EXISTS "${ABS_SRC}")
        message(FATAL_ERROR "源目录不存在: ${ABS_SRC}")
    endif()

    # 3. 创建目标目录
    file(MAKE_DIRECTORY "${ABS_DEST}")
    message(STATUS "确保目标目录存在: ${ABS_DEST}")

    # 4. 获取源目录下所有文件（递归）
    file(GLOB_RECURSE ALL_FILES
        RELATIVE "${ABS_SRC}"
        "${ABS_SRC}/*"
    )

    foreach(f IN LISTS ALL_FILES)
        set(src_file "${ABS_SRC}/${f}")
        set(dst_file "${ABS_DEST}/${f}")

        # 排除目录
        if(IS_DIRECTORY "${src_file}")
            # 创建对应目标目录
            file(MAKE_DIRECTORY "${dst_file}")
            continue()
        endif()

        # 确保目标目录存在
        get_filename_component(dst_dir "${dst_file}" DIRECTORY)
        file(MAKE_DIRECTORY "${dst_dir}")

        # 根据 overwrite 决定是否拷贝
        if(overwrite OR NOT EXISTS "${dst_file}")
            file(COPY "${src_file}" DESTINATION "${dst_dir}")
            message(STATUS "Copied: ${src_file} -> ${dst_file}")
        else()
            message(STATUS "Skip existing file: ${dst_file}")
        endif()
    endforeach()
endfunction()


function(copy_src_file_to_dest_dir srcFile destDir overwrite)
    # 1. 转成绝对路径
    get_filename_component(ABS_SRC "${srcFile}" ABSOLUTE)
    get_filename_component(ABS_DST_DIR "${destDir}" ABSOLUTE)
    get_filename_component(FILE_NAME "${srcFile}" NAME)  # 获取文件名

    # 2. 检查源文件是否存在
    if(NOT EXISTS "${ABS_SRC}")
        message(FATAL_ERROR "源文件不存在: ${ABS_SRC}")
    endif()

    # 3. 创建目标目录（已存在不会报错）
    file(MAKE_DIRECTORY "${ABS_DST_DIR}")

    # 4. 判断是否覆盖
    set(DEST_FILE "${ABS_DST_DIR}/${FILE_NAME}")
    if(overwrite OR NOT EXISTS "${DEST_FILE}")
        file(COPY "${ABS_SRC}" DESTINATION "${ABS_DST_DIR}")
        message(STATUS "Copied: ${ABS_SRC} -> ${DEST_FILE}")
    else()
        message(STATUS "Skip existing file: ${DEST_FILE}")
    endif()
endfunction()


function(copy_srcDirFiles_to_dest_dir srcDir destDir pattern overwrite)
    # 1. 绝对路径
    get_filename_component(ABS_SRC_DIR "${srcDir}" ABSOLUTE)
    get_filename_component(ABS_DST_DIR "${destDir}" ABSOLUTE)

    # 2. 检查源目录
    if(NOT IS_DIRECTORY "${ABS_SRC_DIR}")
        message(FATAL_ERROR "源目录不存在: ${ABS_SRC_DIR}")
    endif()

    # 3. 创建目标目录
    file(MAKE_DIRECTORY "${ABS_DST_DIR}")

    # 4. 获取匹配的文件（仅当前目录，不递归）
    file(GLOB MATCHED_FILES
        RELATIVE "${ABS_SRC_DIR}"
        "${ABS_SRC_DIR}/${pattern}"
    )

    foreach(f IN LISTS MATCHED_FILES)
        # 排除目录（GLOB 可能会匹配到目录）
        if(IS_DIRECTORY "${ABS_SRC_DIR}/${f}")
            continue()
        endif()

        set(src_file "${ABS_SRC_DIR}/${f}")
        set(dst_file "${ABS_DST_DIR}/${f}")

        # 5. 根据 overwrite 决定是否拷贝
        if(overwrite OR NOT EXISTS "${dst_file}")
            file(COPY_FILE "${src_file}" "${dst_file}")
            message(STATUS "Copied: ${src_file} -> ${dst_file}")
        else()
            message(STATUS "Skip existing file: ${dst_file}")
        endif()
    endforeach()
endfunction()
