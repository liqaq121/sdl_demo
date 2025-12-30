
cmake_minimum_required (VERSION 3.10)

# sdl3
set(SDL3_DIR ${CMAKE_SOURCE_DIR}/sdl3)
include_directories(${SDL3_DIR}/include)
link_directories(${SDL3_DIR}/lib)
set(SDL3_LIB SDL3)

#ffmpeg
set(FFMPEG_DIR ${CMAKE_SOURCE_DIR}/ffmpeg)
include_directories(${FFMPEG_DIR}/include)
link_directories(${FFMPEG_DIR}/lib)
set(FFMPEG_LIB avcodec avdevice avfilter avformat avutil swresample)

option(SET_RUNTIME_OUTPUT_DIR_WAY "设置运行时输出目录方式" OFF)
#1.定义宏，子项目调用
if(SET_RUNTIME_OUTPUT_DIR_WAY)
	message(STATUS "方式一：macro 设置运行时输出目录")
	macro(set_runtime_output_dir)
		set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin/${CMAKE_BUILD_TYPE}/${PROJECT_NAME})
	endmacro()
else()
	message(STATUS "方式二：使用CMAKE_PROJECT_INCLUDE 设置运行时输出目录")
	#2.写一个.cmake，并包含，子项目自动在project命令后加载
	set(CMAKE_PROJECT_INCLUDE ${CMAKE_SOURCE_DIR}/cmake/set_runtime_output_dir.cmake)
endif()

include(${CMAKE_SOURCE_DIR}/cmake/utils.cmake)

add_subdirectory ("sdl_demo")
