#!/bin/bash
set -e

# Compiler settings
CXX=g++
AR=ar
# Added -DAVX2 to ensure the preprocessor defines it
CXXFLAGS="-O3 -std=c++17 -I../src -D__STDC_CONSTANT_MACROS -DX64 -D_WINDOWS -mavx2 -mfma -mbmi -mbmi2 -mlzcnt -mpopcnt -DAVX2"

# Output definitions
OUT_DIR="."
LIB_NAME="libvmx.a"

echo "Building libvmx with MinGW..."

# Compile source files
$CXX $CXXFLAGS -c ../src/pch.cpp -o pch.o
$CXX $CXXFLAGS -c ../src/vmxcodec.cpp -o vmxcodec.o
$CXX $CXXFLAGS -c ../src/vmxcodec_x86.cpp -o vmxcodec_x86.o
$CXX $CXXFLAGS -c ../src/vmxcodec_avx2.cpp -o vmxcodec_avx2.o

# Create static library
$AR rcs $LIB_NAME pch.o vmxcodec.o vmxcodec_x86.o vmxcodec_avx2.o

echo "Build complete: $LIB_NAME"
ls -l $LIB_NAME
