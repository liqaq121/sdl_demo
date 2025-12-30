
cmake_minimum_required (VERSION 3.10)

project(sdl_demo)

if(SET_RUNTIME_OUTPUT_DIR_WAY)
	set_runtime_output_dir()
endif()

# copy_src_dir_to_dest_dir(../bin ../testdir)
# copy_src_file_to_dest_dir(main.cpp ..)
# copy_srcDirFiles_to_dest_dir(../sdl_demo ../bin *.txt)

copy_srcDirFiles_to_dest_dir(${CMAKE_SOURCE_DIR}/ffmpeg/bin ${CMAKE_RUNTIME_OUTPUT_DIRECTORY} *.dll FALSE)
copy_srcDirFiles_to_dest_dir(${CMAKE_SOURCE_DIR}/sdl3/lib ${CMAKE_RUNTIME_OUTPUT_DIRECTORY} *.dll FALSE)

add_executable (sdl_demo "main.cpp" )

target_link_libraries(${PROJECT_NAME} PRIVATE 
${SDL3_LIB}
${FFMPEG_LIB}
)