#!/bin/zsh
# Linux x86-64 engine in an old-glibc container (runs on any distribution with glibc 2.28+)
set -e
P=${0:A:h:h}
mkdir -p $P/work/build-linux
docker run --rm --platform linux/amd64 -v $P/src/quadwild-bimdf:/src:ro -v $P/work/build-linux:/b \
  quay.io/pypa/manylinux_2_28_x86_64 bash -c '
  pip install -q cmake==3.31.* 2>/dev/null || /opt/python/cp312-cp312/bin/pip install -q cmake==3.31.*
  export PATH=/opt/python/cp312-cp312/bin:$PATH
  cp -r /src /tmp/src
  cmake -S /tmp/src -B /b -DCMAKE_BUILD_TYPE=Release -DSATSUMA_ENABLE_BLOSSOM5=0 -DCMAKE_DISABLE_FIND_PACKAGE_Gurobi=ON \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DCMAKE_EXE_LINKER_FLAGS="-static-libstdc++ -static-libgcc"
  cmake --build /b -j4 --target quadwild quad_from_patches'
