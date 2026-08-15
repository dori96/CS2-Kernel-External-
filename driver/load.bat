@echo off
echo [*] Mapping driver...
echo.

:: Auto-find any .exe in the same folder (excluding this bat)
set "MAPPER="
for %%f in ("%~dp0*.exe") do (
    set "MAPPER=%%f"
)

if not defined MAPPER (
    echo [!] No .exe found in this folder.
    pause
    exit /b 1
)

echo [*] Using: %MAPPER%

:: Auto-find any .sys file in the same folder
set "DRIVER="
for %%f in ("%~dp0*.sys") do (
    set "DRIVER=%%f"
)

if not defined DRIVER (
    echo [!] No .sys driver found in this folder.
    pause
    exit /b 1
)

echo [*] Driver: %DRIVER%
"%MAPPER%" "%DRIVER%"

echo.
echo [*] Done. Check results above.
pause
