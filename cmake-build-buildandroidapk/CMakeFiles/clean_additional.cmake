# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/NezhaGuardAndroid_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/NezhaGuardAndroid_autogen.dir/ParseCache.txt"
  "CMakeFiles/appNezhaGuard_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appNezhaGuard_autogen.dir/ParseCache.txt"
  "CMakeFiles/appNezhaGuardplugin_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appNezhaGuardplugin_autogen.dir/ParseCache.txt"
  "NezhaGuardAndroid_autogen"
  "appNezhaGuard_autogen"
  "appNezhaGuardplugin_autogen"
  )
endif()
