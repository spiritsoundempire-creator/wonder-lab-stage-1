cmake_minimum_required(VERSION 3.22)
project(WonderLab VERSION 0.1.0)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
include(FetchContent)
FetchContent_Declare(JUCE GIT_REPOSITORY https://github.com/juce-framework/JUCE.git GIT_TAG 8.0.14 GIT_SHALLOW TRUE)
FetchContent_MakeAvailable(JUCE)
juce_add_gui_app(WonderLab PRODUCT_NAME "Wonder Lab" COMPANY_NAME "VicWon"
  ICON_BIG "${CMAKE_CURRENT_SOURCE_DIR}/assets/logo.png" NEEDS_WEBVIEW2 TRUE)
juce_add_binary_data(Assets SOURCES ui/index.html)
target_sources(WonderLab PRIVATE Source/Main.cpp)
target_compile_definitions(WonderLab PRIVATE JUCE_WEB_BROWSER=1 JUCE_USE_CURL=0
  JUCE_USE_WIN_WEBVIEW2_WITH_STATIC_LINKING=1
  JUCE_APPLICATION_NAME_STRING="Wonder Lab" JUCE_APPLICATION_VERSION_STRING="0.1.0")
target_link_libraries(WonderLab PRIVATE Assets juce::juce_gui_extra PUBLIC juce::juce_recommended_config_flags)
