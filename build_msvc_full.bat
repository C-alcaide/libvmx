@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

if not exist build mkdir build

echo Compiling...
cl /c /O2 /MD /EHsc /std:c++17 /Id:\Github\libvmx\src src\vmxcodec.cpp src\vmxcodec_avx2.cpp src\vmxcodec_x86.cpp /Fo"build\\"

if %ERRORLEVEL% neq 0 (
    echo Compilation failed!
    exit /b %ERRORLEVEL%
)

echo Linking...
lib /OUT:build\libvmx.lib build\vmxcodec.obj build\vmxcodec_avx2.obj build\vmxcodec_x86.obj

if %ERRORLEVEL% neq 0 (
    echo Linking failed!
    exit /b %ERRORLEVEL%
)

echo Success!
