@echo off
title Install to Desktop
color 0B
echo ========================================
echo    Install AI Resume Screening
echo         to Desktop
echo ========================================
echo.

REM Get desktop path
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders" /v "Desktop" ^| find "REG_SZ"') do set "desktop_path=%%B"

REM Copy files to desktop
echo Installing to desktop...
copy "AI Resume Screening System.exe" "%desktop_path%\" >nul 2>&1
xcopy "demo_resumes" "%desktop_path%\demo_resumes\" /E /I /Q >nul 2>&1
copy "resume_data.json" "%desktop_path%\" >nul 2>&1
copy "Start_AI_Resume_Screening.bat" "%desktop_path%\" >nul 2>&1
copy "README_Executable_Version.md" "%desktop_path%\" >nul 2>&1

REM Create desktop shortcut (already there from exe copy)
echo.
echo ========================================
echo    Installation Complete!
echo ========================================
echo.
echo Installed to: %desktop_path%
echo.
echo Files installed:
echo - AI Resume Screening System.exe
echo - Start_AI_Resume_Screening.bat
echo - demo_resumes\ folder (8 sample resumes)
echo - resume_data.json (your data)
echo - README_Executable_Version.md (user guide)
echo.
echo You can now:
echo 1. Double-click "AI Resume Screening System.exe" on desktop
echo 2. Search for "AI Resume Screening" in taskbar
echo 3. Use Start_AI_Resume_Screening.bat launcher
echo.
echo Ready to use! Press any key to exit...
pause >nul
