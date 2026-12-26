@echo off
setlocal

cd /d "%~dp0"

where uv >nul 2>&1
if errorlevel 1 goto missing_uv

if not exist "mods\" goto missing_mods
dir /b "mods\*.jar" >nul 2>&1
if errorlevel 1 goto missing_jars

echo Extracting mod strings...
uv run --locked mods-string-extractor extract --mods "%~dp0mods" --output "%~dp0extracted"
set "EXIT_CODE=%ERRORLEVEL%"
if not "%EXIT_CODE%"=="0" goto failed

echo.
echo Extraction complete. Results are in the extracted folder.
goto finish

:missing_uv
echo Error: uv is not installed or is not on PATH.
echo Install uv from https://docs.astral.sh/uv/getting-started/installation/ and try again.
set "EXIT_CODE=1"
goto failed

:missing_mods
echo Error: The mods folder does not exist.
echo Create a mods folder beside this script and put the mod .jar files in it.
set "EXIT_CODE=1"
goto failed

:missing_jars
echo Error: No mod .jar files were found in the mods folder.
echo Put the mod .jar files directly inside the mods folder and try again.
set "EXIT_CODE=1"
goto failed

:failed
echo.
echo Extraction failed with exit code %EXIT_CODE%.
:finish
echo.
pause
exit /b %EXIT_CODE%
