@echo off
chcp 65001 > nul

:: ====== แก้แค่บรรทัดเดียว (หรือไม่แก้ก็ได้) ======
set GITHUB_URL=https://github.com/USERNAME/REPO_NAME.git
:: ================================================

echo ===============================
echo   Uploading project to GitHub
echo ===============================

:: เช็กว่ามี git repo ไหม
if not exist .git (
    echo ❌ ยังไม่ได้ git init
    pause
    exit /b
)

:: ตั้ง branch เป็น main
git branch -M main

:: เพิ่ม remote (ถ้ายังไม่มี)
git remote | findstr origin > nul
if errorlevel 1 (
    git remote add origin %GITHUB_URL%
)

:: push
git push -u origin main

echo.
echo ✅ Upload เสร็จแล้ว!
pause
