#!/bin/zsh
# configure + build only the two engine executables; Blossom off, no Homebrew libraries, no Gurobi
set -e
P=${0:A:h:h}
SRC=$P/src/quadwild-bimdf
B=$P/work/build-x64
cmake -S $SRC -B $B -DCMAKE_BUILD_TYPE=Release -DSATSUMA_ENABLE_BLOSSOM5=0 \
  -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 -DCMAKE_C_FLAGS=-ffile-prefix-map=$P=. \
  -DCMAKE_CXX_FLAGS="-Wno-missing-template-arg-list-after-template-kw -fdelayed-template-parsing -ffile-prefix-map=$P=." \
  -DCMAKE_IGNORE_PREFIX_PATH=/opt/homebrew -DCMAKE_DISABLE_FIND_PACKAGE_Gurobi=ON ${=EXTRA}
cmake --build $B -j4 --target quadwild quad_from_patches -- -k
