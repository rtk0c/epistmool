cmake_minimum_required(VERSION 3.16)
project(Hollet VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Quick Sql REQUIRED)

file(GLOB_RECURSE appHollet_SRC_HPP_FILES src/*.hpp)
file(GLOB_RECURSE appHollet_SRC_CPP_FILES src/*.cpp)
qt_add_executable(appHollet
    ${appHollet_SRC_HPP_FILES}
    ${appHollet_SRC_CPP_FILES}
)

file(GLOB_RECURSE appHollet_QML_FILES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} qml/*.qml)
qt_add_qml_module(appHollet
    URI QCplt
    VERSION 1.0
    QML_FILES ${appHollet_QML_FILES}
)

set_target_properties(appHollet PROPERTIES
    MACOSX_BUNDLE_GUI_IDENTIFIER rtk0cium0001.github.io
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_include_directories(appHollet PUBLIC src)
target_compile_definitions(appHollet
PRIVATE
    $<$<OR:$<CONFIG:Debug>,$<CONFIG:RelWithDebInfo>>:QT_QML_DEBUG>
)
target_link_libraries(appHollet
PRIVATE
    Qt6::Quick
    Qt6::Sql
)
