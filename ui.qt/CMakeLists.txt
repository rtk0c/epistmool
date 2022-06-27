cmake_minimum_required(VERSION 3.16)
project(EpistmoolUI VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Widgets Quick REQUIRED)

qt_add_executable(appEpistmoolUI
    source/main.cpp
    source/fwd.hpp
    source/knowledgefragment.hpp source/knowledgefragment.cpp
    source/keyword.hpp source/keyword.cpp
)

qt_add_qml_module(appEpistmoolUI
    URI EpistmoolUI
    VERSION 1.0
    SOURCES
        source/document.hpp source/document.cpp
    QML_FILES
        source/qml/MainWindow.qml
        source/qml/Navigator.qml
        source/qml/Document.qml
        source/qml/GoToKnowledge.qml
)

set_target_properties(appEpistmoolUI PROPERTIES
    MACOSX_BUNDLE_GUI_IDENTIFIER rtk0cium0001.github.io
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_include_directories(appEpistmoolUI PUBLIC source)
target_compile_definitions(appEpistmoolUI
PRIVATE
    $<$<OR:$<CONFIG:Debug>,$<CONFIG:RelWithDebInfo>>:QT_QML_DEBUG>
)
target_link_libraries(appEpistmoolUI
PRIVATE
    Qt6::Widgets
    Qt6::Quick
)
