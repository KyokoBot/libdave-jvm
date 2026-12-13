# aarch64 Android (bionic), e.g. a JDK running in Termux.
# Uses the NDK's clang directly instead of the NDK's android.toolchain.cmake, so CMAKE_SYSTEM_NAME
# stays Linux and the library is linked like the other Linux targets (version script, static libc++).
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
# Read by natives/CMakeLists.txt
set(DAVE_JVM_ANDROID ON)

if(DEFINED ENV{ANDROID_NDK_ROOT})
  set(ANDROID_NDK "$ENV{ANDROID_NDK_ROOT}")
elseif(DEFINED ENV{ANDROID_NDK_HOME})
  set(ANDROID_NDK "$ENV{ANDROID_NDK_HOME}")
else()
  message(FATAL_ERROR "ANDROID_NDK_ROOT must point to an Android NDK")
endif()

# Lowest API level Termux supports
set(ANDROID_API 24)
set(NDK_BIN "${ANDROID_NDK}/toolchains/llvm/prebuilt/linux-x86_64/bin")

set(CMAKE_C_COMPILER "${NDK_BIN}/aarch64-linux-android${ANDROID_API}-clang")
set(CMAKE_CXX_COMPILER "${NDK_BIN}/aarch64-linux-android${ANDROID_API}-clang++")
set(CMAKE_STRIP "${NDK_BIN}/llvm-strip")
set(CMAKE_AR "${NDK_BIN}/llvm-ar")
set(CMAKE_NM "${NDK_BIN}/llvm-nm")
set(CMAKE_RANLIB "${NDK_BIN}/llvm-ranlib")

# Android 15+ devices can use 16K pages.
# --no-undefined: fail the build instead of the load on a phone when a symbol is missing
# (the NDK's own toolchain file does the same).
set(CMAKE_EXE_LINKER_FLAGS_INIT "-Wl,-z,max-page-size=16384")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-Wl,-z,max-page-size=16384 -Wl,--no-undefined")
