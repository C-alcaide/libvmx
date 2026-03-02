@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

echo Compiling test...
cl test_vmx.c /MD /Isrc build\libvmx.lib /Fe:test_vmx.exe



if %ERRORLEVEL% neq 0 (
    echo Test compilation failed!
    exit /b %ERRORLEVEL%
)

echo Test compiled. Running...
test_vmx.exe

if %ERRORLEVEL% neq 0 (
    echo Test failed!
    exit /b %ERRORLEVEL%
)

echo Test verified successfully!
