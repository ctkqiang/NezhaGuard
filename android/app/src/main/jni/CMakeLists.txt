cmake_minimum_required(VERSION 3.22.1)
project("nezhaguard_jni")

set(NEZHA_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/../../../../..")

add_library(nezhaguard_jni SHARED
    nezhaguard_bridge.cpp
    sqlite3.c
)

set_source_files_properties(sqlite3.c PROPERTIES LANGUAGE C)

target_sources(nezhaguard_jni PRIVATE
    ${NEZHA_ROOT}/src/core/alert.cc
    ${NEZHA_ROOT}/src/core/arena.cc
    ${NEZHA_ROOT}/src/core/decoder.cc
    ${NEZHA_ROOT}/src/core/detector.cc
    ${NEZHA_ROOT}/src/core/event.cc
    ${NEZHA_ROOT}/src/core/geo_ip.cc
    ${NEZHA_ROOT}/src/core/honeypot.cc
    ${NEZHA_ROOT}/src/core/ipaddr.cc
    ${NEZHA_ROOT}/src/core/ipcn.cc
    ${NEZHA_ROOT}/src/core/log_watcher.cc
    ${NEZHA_ROOT}/src/core/rule_loader.cc
    ${NEZHA_ROOT}/src/core/sbom_scanner.cc
    ${NEZHA_ROOT}/src/core/shellcode_detector.cc
    ${NEZHA_ROOT}/src/core/tor_checker.cc
    ${NEZHA_ROOT}/src/core/webshell_scanner.cc
    ${NEZHA_ROOT}/src/utilities/logger.cc
    ${NEZHA_ROOT}/src/service/notifier.cc
    ${NEZHA_ROOT}/src/service/database_helper.cc
)

target_include_directories(nezhaguard_jni PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${NEZHA_ROOT}/src
    ${NEZHA_ROOT}/src/core
    ${NEZHA_ROOT}/src/utilities
    ${NEZHA_ROOT}/src/service
    ${NEZHA_ROOT}/src/tools
)

target_compile_options(nezhaguard_jni PRIVATE $<$<COMPILE_LANGUAGE:CXX>:-std=gnu++26>)

target_compile_definitions(nezhaguard_jni PRIVATE
    NEZHAGUARD_ANDROID=1
    NEZHAGUARD_CLI_ONLY=0
)

find_library(log-lib log)
target_link_libraries(nezhaguard_jni
    ${log-lib}
    android
)
