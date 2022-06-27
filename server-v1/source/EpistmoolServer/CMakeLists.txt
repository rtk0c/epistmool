target_sources(EpistmoolServer PRIVATE
    fwd.hpp
    Connection.hpp Connection.cpp
    Session.hpp Session.cpp
    Server.hpp Server.cpp
    ServerProperties.hpp ServerProperties.cpp
)

add_subdirectory(Protocol)
add_subdirectory(Workspace)
