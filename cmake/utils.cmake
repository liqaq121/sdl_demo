
function(copy_src_dir_to_dest_dir srcDir destDir)
    # 1. 将传入的路径转换为绝对路径，防止相对路径产生歧义
    get_filename_component(ABS_SRC "${srcDir}" ABSOLUTE)
    get_filename_component(ABS_DEST "${destDir}" ABSOLUTE)

    # 2. 检查源目录是否存在
    if(NOT EXISTS "${ABS_SRC}")
        message(FATAL_ERROR "源目录不存在: ${ABS_SRC}")
    endif()

    # 3. 检查目标目录是否存在，如果不存在则创建
    if(NOT EXISTS "${ABS_DEST}")
        file(MAKE_DIRECTORY "${ABS_DEST}")
        message(STATUS "创建目标目录: ${ABS_DEST}")
    endif()

    # 4. 执行复制
    # file(COPY ...) 的行为是将源项目（文件或文件夹）复制到 DESTINATION 指定的文件夹之下
    # 如果 srcDir 是 /a/b/foo，destDir 是 /x/y/bar
    # 结果将会是 /x/y/bar/foo
    # 它会自动递归，并且覆盖已存在的文件
    file(COPY "${ABS_SRC}" DESTINATION "${ABS_DEST}")

    message(STATUS "已递归复制: ${ABS_SRC} -> ${ABS_DEST}")
endfunction()

function(copy_src_file_to_dest_dir srcFile destDir)
    # 1. 转成绝对路径
    get_filename_component(ABS_SRC "${srcFile}" ABSOLUTE)
    get_filename_component(ABS_DST_DIR "${destDir}" ABSOLUTE)

    # 2. 检查源文件是否存在
    if(NOT EXISTS "${ABS_SRC}")
        message(FATAL_ERROR "源文件不存在: ${ABS_SRC}")
    endif()

    # 3. 创建目标目录（已存在不会报错）
    file(MAKE_DIRECTORY "${ABS_DST_DIR}")

    # 4. 拷贝文件（覆盖）
    file(COPY "${ABS_SRC}"
         DESTINATION "${ABS_DST_DIR}")

endfunction()

function(copy_srcDirFiles_to_dest_dir srcDir destDir pattern)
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

        # 5. 拷贝文件（覆盖）
        file(COPY_FILE
            "${ABS_SRC_DIR}/${f}"
            "${ABS_DST_DIR}/${f}"
        )
    endforeach()
endfunction()
