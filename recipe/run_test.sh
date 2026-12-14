#!/bin/bash
set -ex

# test for presence of sql plugin
test -f $PREFIX/plugins/sqldrivers/libqsqlite${SHLIB_EXT}

cd test
ln -sf ${GXX} g++
cp ../xcrun .
cp ../xcodebuild .
export PATH=${PWD}:${PATH}

if [[ "${CONDA_BUILD_CROSS_COMPILATION:-}" == "1" ]]; then
    # See build.sh: the target libstdc++.so.6 lives in ${BUILD_PREFIX}/${HOST}/lib
    # since the 2026 sysroot rework; make it visible to qemu-emulated binaries.
    export LD_LIBRARY_PATH="${BUILD_PREFIX}/${HOST}/lib:${CONDA_BUILD_SYSROOT}/usr/lib64:${CONDA_BUILD_SYSROOT}/lib:${PREFIX}/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
fi

# To learn about qmake flags, read
# https://doc.qt.io/qt-5/qmake-variable-reference.html
qmake                         \
    QMAKE_LFLAGS="${LDFLAGS}" \
    hello.pro
make
./hello
# Only test that this builds
make clean

qmake                         \
    QMAKE_LFLAGS="${LDFLAGS}" \
    test_qmimedatabase.pro
make
./test_qmimedatabase
make clean
