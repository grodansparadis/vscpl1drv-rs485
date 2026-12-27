# dependencies.cmake
#
# The VSCP sources are fetched at configure time with FetchContent, pinned
# to a commit and checked with SHA256. The driver only needs the CANAL
# headers (canal.h) from src/vscp/common.
#
# To build against a local checkout instead:
#   cmake -B build -DFETCHCONTENT_SOURCE_DIR_VSCP=/path/to/vscp
# FETCHCONTENT_FULLY_DISCONNECTED=ON reuses an earlier download offline.
#
# Update the pin: set the commit below, then
#   curl -sL https://codeload.github.com/grodansparadis/vscp/tar.gz/<commit> | sha256sum
# and put the result in URL_HASH.
#
# Sets VSCP_SOURCE_DIR.
#

include_guard(GLOBAL)
include(FetchContent)

set(_vscp_options)
if(NOT CMAKE_VERSION VERSION_LESS "3.24")
  list(APPEND _vscp_options DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
endif()

# grodansparadis/vscp @ b77097bc44cb4b210497d453f82ad177edae2f62 (master)
FetchContent_Declare(
  vscp
  URL https://codeload.github.com/grodansparadis/vscp/tar.gz/b77097bc44cb4b210497d453f82ad177edae2f62
  URL_HASH SHA256=c01641ab0b1507a8631e4251d1d88369169508de71dc08311d5e6dd86d3d7b02
  ${_vscp_options}
)

# Only the sources are used, VSCP's own CMake project is not added
FetchContent_GetProperties(vscp)
if(NOT vscp_POPULATED)
  if(POLICY CMP0169)
    cmake_policy(PUSH)
    cmake_policy(SET CMP0169 OLD)
    FetchContent_Populate(vscp)
    cmake_policy(POP)
  else()
    FetchContent_Populate(vscp)
  endif()
endif()

set(VSCP_SOURCE_DIR "${vscp_SOURCE_DIR}")
