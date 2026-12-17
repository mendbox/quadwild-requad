#!/bin/zsh
# Windows x86-64 engine, cross-compiled with MinGW-w64 (static, no DLLs needed)
P=${0:A:h:h}
mkdir -p $P/work/build-win
docker run --rm -v $P/src/quadwild-bimdf:/src:ro -v $P/work/build-win:/b ubuntu:24.04 bash -c '
  set -e
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq >/dev/null && apt-get install -y -qq g++-mingw-w64-x86-64-posix cmake make >/dev/null
  cp -r /src /tmp/src
  sed -i "s/^#ifndef _MSC_VER$/#if !defined(_MSC_VER) \&\& !defined(__MINGW32__)/" /tmp/src/libs/CoMISo/Base/Config/BaseDefines.hh
  ln -s windows.h /usr/x86_64-w64-mingw32/include/Windows.h
  cmake -S /tmp/src -B /b -DCMAKE_SYSTEM_NAME=Windows -DCMAKE_C_COMPILER=x86_64-w64-mingw32-gcc-posix \
    -DCMAKE_CXX_COMPILER=x86_64-w64-mingw32-g++-posix -DCMAKE_BUILD_TYPE=Release -DSATSUMA_ENABLE_BLOSSOM5=0 \
    -DCMAKE_DISABLE_FIND_PACKAGE_Gurobi=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
    -DCMAKE_CXX_FLAGS="-DWIN32 -D_USE_MATH_DEFINES -Wa,-mbig-obj" -DCMAKE_C_FLAGS="-DWIN32" -DCMAKE_EXE_LINKER_FLAGS="-static"
  cmake --build /b -j4 --target quadwild quad_from_patches -- -k'
