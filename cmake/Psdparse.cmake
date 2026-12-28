# The embedding build needs the parser sources for its compatibility overlays.
set(PSDPARSE_SOURCE_DIR "${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET}/share/psdparse-source")
if(EXISTS "${PSDPARSE_SOURCE_DIR}/psdparse/psdparse.h")
    add_subdirectory("${PSDPARSE_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/psdparse")
elseif(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    # The standalone plugin can also build with the stock vcpkg registry.
    include(FetchContent)
    if(POLICY CMP0135)
        cmake_policy(SET CMP0135 NEW)
    endif()
    FetchContent_Declare(psdparse
        URL https://codeload.github.com/wamsoft/psdparse/tar.gz/f521d2fcf23ca77260d8bbdf97dcd24447e5a97e
        URL_HASH SHA256=83a5884db160c9064c19e77a95ecb28ec9f9c6eb6ebdbef1160877926eeeb857)
    FetchContent_MakeAvailable(psdparse)
    set(PSDPARSE_SOURCE_DIR "${psdparse_SOURCE_DIR}")
else()
    message(FATAL_ERROR "Install the psdparse-source overlay port for ${VCPKG_TARGET_TRIPLET}.")
endif()
