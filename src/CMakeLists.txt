add_subdirectory(com)
add_subdirectory(ui)

add_executable(plug Main.cpp)
set_target_properties(plug PROPERTIES WIN32_EXECUTABLE ON)
target_link_libraries(plug
                        PRIVATE
                            plug-version
                            plug-ui
                            plug-mustang
                            plug-communication
                            plug-communication-usb
                            plug-libusb
                            plug-updater
                            build-libs
                        )

install(TARGETS plug EXPORT plug-config DESTINATION ${CMAKE_INSTALL_BINDIR})

if( WIN32 )
    # Application icon and version information
    configure_file(${TEMPLATE_DIR}/plug.rc.in ${GENERATED_DIR}/plug.rc @ONLY)
    target_sources(plug PRIVATE ${GENERATED_DIR}/plug.rc)

    # Qt loads its plugins at runtime, thus they have to be placed next to the application
    add_custom_command(TARGET plug POST_BUILD
                        COMMAND ${CMAKE_COMMAND} -E make_directory
                            "$<TARGET_FILE_DIR:plug>/platforms"
                            "$<TARGET_FILE_DIR:plug>/styles"
                        COMMAND ${CMAKE_COMMAND} -E copy_if_different
                            "$<TARGET_FILE:Qt6::QWindowsIntegrationPlugin>"
                            "$<TARGET_FILE_DIR:plug>/platforms"
                        COMMAND ${CMAKE_COMMAND} -E copy_if_different
                            "$<TARGET_FILE:Qt6::QModernWindowsStylePlugin>"
                            "$<TARGET_FILE_DIR:plug>/styles"
                        VERBATIM
                        )

    # Install the libraries and plugins deployed to the build directory
    install(DIRECTORY "$<TARGET_FILE_DIR:plug>/"
            DESTINATION ${CMAKE_INSTALL_BINDIR}
            FILES_MATCHING PATTERN "*.dll"
            PATTERN "CMakeFiles" EXCLUDE
            PATTERN "*_autogen" EXCLUDE
            PATTERN "com" EXCLUDE
            PATTERN "ui" EXCLUDE
            )
endif()
