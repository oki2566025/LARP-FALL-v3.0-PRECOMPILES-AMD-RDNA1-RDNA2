@echo off
setlocal
cd /d "%~dp0"

where cargo.exe >nul 2>&1
if errorlevel 1 (
    echo Rust n'est pas installe.
    pause
    exit /b 1
)

set "RUSTFLAGS="
set "CARGO_ENCODED_RUSTFLAGS="
set "CL="
set "_CL_="
set "CFLAGS="
set "CXXFLAGS="

rem Recherche automatique de Visual Studio
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"

if exist "%VSWHERE%" (
    for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do (
        set "VS_PATH=%%i"
    )
)

if defined VS_PATH (
    call "%VS_PATH%\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
)

where cl.exe >nul 2>&1
if errorlevel 1 (
    echo Compilation impossible : compilateur MSVC introuvable.
    pause
    exit /b 1
)

cargo build --locked --release --target x86_64-pc-windows-msvc --bin larp

if errorlevel 1 (
    echo.
    echo Echec de la compilation.
    pause
    exit /b 1
)

echo.
echo Compilation terminee avec succes.
pause
