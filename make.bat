@echo off
rem Windows counterpart of the Makefile. Usage: make.bat <target> [book]
setlocal
cd /d "%~dp0"

set "TARGET=%~1"
set "BOOK=%~2"
if "%TARGET%"=="" set "TARGET=help"

if /i "%TARGET%"=="help"         goto :help
if /i "%TARGET%"=="install"      goto :install
if /i "%TARGET%"=="build"        goto :build
if /i "%TARGET%"=="watch"        goto :watch
if /i "%TARGET%"=="placeholders" goto :placeholders
if /i "%TARGET%"=="pages"        goto :pages
if /i "%TARGET%"=="clean"        goto :clean

echo Unknown target: %TARGET%
echo.
call :help
exit /b 1

:help
echo make.bat install            install Typst (winget) and the Python packages (pyyaml, pillow)
echo make.bat build [book]       build every book, or one (e.g. players), into output\
echo make.bat watch ^<book^>       rebuild one book on every change
echo make.bat placeholders       regenerate all placeholder art and page textures
echo make.bat pages [book]       render the pages of a book (default players) to PNG in build\pages\
echo make.bat clean              delete build\ and output\
exit /b 0

:install
winget install --id Typst.Typst -e
python -m pip install pyyaml pillow
exit /b %errorlevel%

:build
python tools\build.py %BOOK%
exit /b %errorlevel%

:watch
if "%BOOK%"=="" set "BOOK=players"
python tools\build.py --watch %BOOK%
exit /b %errorlevel%

:placeholders
python tools\make_assets.py --force
exit /b %errorlevel%

:pages
if "%BOOK%"=="" set "BOOK=players"
python tools\build.py --pages %BOOK%
exit /b %errorlevel%

:clean
if exist build rmdir /s /q build
if exist output rmdir /s /q output
exit /b 0
