@echo off
cl.exe /O2 /std:c++17 /D_USRDLL /D_WINDLL /MD /Fe:libvmx.dll ../src/vmxcodec.cpp ../src/vmxcodec_x86.cpp ../src/vmxcodec_avx2.cpp /link /DLL /DEF:../exports.def
