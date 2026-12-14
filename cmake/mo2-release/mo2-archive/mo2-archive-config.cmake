# mo2::archive for a released MO2: the archive.h of that time and an import library made from the archive.dll
# that the release ships. CI copies this file to <root>/lib/cmake/mo2-archive/ (see BUILDING.md).
get_filename_component(_mo2_release_root "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)

if (NOT TARGET mo2::archive)
    add_library(mo2::archive SHARED IMPORTED)
    set_target_properties(mo2::archive PROPERTIES
            IMPORTED_IMPLIB "${_mo2_release_root}/lib/archive.lib"
            IMPORTED_LOCATION "${_mo2_release_root}/bin/archive.dll"
            INTERFACE_INCLUDE_DIRECTORIES "${_mo2_release_root}/include")
endif ()
unset(_mo2_release_root)
