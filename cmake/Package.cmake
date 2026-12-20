
if( WIN32 )
    # Include the Visual C++ runtime, so it doesn't have to be installed by the user
    set(CMAKE_INSTALL_SYSTEM_RUNTIME_DESTINATION ${CMAKE_INSTALL_BINDIR})
    include(InstallRequiredSystemLibraries)

    install(FILES ${CMAKE_SOURCE_DIR}/LICENSE DESTINATION . RENAME LICENSE.txt)

    if( VCPKG_INSTALLED_DIR )
        foreach( lib IN ITEMS double-conversion libpng libusb md4c pcre2 qtbase zlib )
            install(FILES ${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET}/share/${lib}/copyright
                    DESTINATION licenses
                    RENAME ${lib}.txt
                    )
        endforeach()
    endif()

    set(CPACK_GENERATOR ZIP)
    set(CPACK_PACKAGE_VENDOR "offa")
    include(CPack)
endif()
