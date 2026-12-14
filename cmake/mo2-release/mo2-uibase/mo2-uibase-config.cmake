# mo2::uibase for a released MO2: the headers of its uibase tag and an import library made from the uibase.dll
# that the release ships. CI copies this file to <root>/lib/cmake/mo2-uibase/ (see BUILDING.md).
get_filename_component(_mo2_release_root "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)

include(CMakeFindDependencyMacro)
find_dependency(Qt6 COMPONENTS Widgets Network)

if (NOT TARGET mo2::uibase)
    add_library(mo2::uibase SHARED IMPORTED)
    set_target_properties(mo2::uibase PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${_mo2_release_root}/include"
            INTERFACE_LINK_LIBRARIES "Qt6::Widgets;Qt6::Network")
    # The same files for each configuration: mo2.cmake maps RelWithDebInfo to RelWithDebInfo, Release, MinSizeRel and
    # None, so the properties without a configuration are not used.
    set_property(TARGET mo2::uibase PROPERTY IMPORTED_CONFIGURATIONS NONE DEBUG RELEASE RELWITHDEBINFO MINSIZEREL)
    foreach (_mo2_config "" _NONE _DEBUG _RELEASE _RELWITHDEBINFO _MINSIZEREL)
        set_target_properties(mo2::uibase PROPERTIES
                IMPORTED_IMPLIB${_mo2_config} "${_mo2_release_root}/lib/uibase.lib"
                IMPORTED_LOCATION${_mo2_config} "${_mo2_release_root}/bin/uibase.dll")
    endforeach ()
    unset(_mo2_config)
endif ()
unset(_mo2_release_root)
