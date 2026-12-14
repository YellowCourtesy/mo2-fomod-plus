# mo2::archive for a released MO2: the archive.h of that time and an import library made from the archive.dll
# that the release ships. CI copies this file to <root>/lib/cmake/mo2-archive/ (see BUILDING.md).
get_filename_component(_mo2_release_root "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)

if (NOT TARGET mo2::archive)
    add_library(mo2::archive SHARED IMPORTED)
    set_target_properties(mo2::archive PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${_mo2_release_root}/include")
    # The same files for each configuration: mo2.cmake maps RelWithDebInfo to RelWithDebInfo, Release, MinSizeRel and
    # None, so the properties without a configuration are not used.
    set_property(TARGET mo2::archive PROPERTY IMPORTED_CONFIGURATIONS NONE DEBUG RELEASE RELWITHDEBINFO MINSIZEREL)
    foreach (_mo2_config "" _NONE _DEBUG _RELEASE _RELWITHDEBINFO _MINSIZEREL)
        set_target_properties(mo2::archive PROPERTIES
                IMPORTED_IMPLIB${_mo2_config} "${_mo2_release_root}/lib/archive.lib"
                IMPORTED_LOCATION${_mo2_config} "${_mo2_release_root}/bin/archive.dll")
    endforeach ()
    unset(_mo2_config)
endif ()
unset(_mo2_release_root)
