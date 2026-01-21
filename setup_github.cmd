@echo off
chcp 65001 > nul
set REPO_NAME=HotKey-AllTools
set AUTHOR_NAME=Add-Calculator
set YEAR=2026

echo ===============================
echo  Initializing GitHub Repository
echo ===============================

git init

:: README.md
echo # %REPO_NAME% > README.md
echo.>> README.md
echo เครื่องคิดเลข Python ที่ปลอดภัย ใช้ AST แทน eval >> README.md
echo.>> README.md
echo ## Features >> README.md
echo - รองรับ + - * / // ** >> README.md
echo - พิมพ์ตัวเลขแบบมี comma ได้ >> README.md
echo - ปลอดภัย ไม่ใช้ eval >> README.md
echo.>> README.md
echo ## Usage >> README.md
echo ``` >> README.md
echo python calculator.py >> README.md
echo ``` >> README.md
echo.>> README.md
echo ## License >> README.md
echo MIT >> README.md

:: .gitignore
echo __pycache__/ > .gitignore
echo *.pyc >> .gitignore
echo .venv/ >> .gitignore
echo venv/ >> .gitignore
echo .vscode/ >> .gitignore
echo .idea/ >> .gitignore

:: requirements.txt
echo # No external dependencies > requirements.txt

:: LICENSE (MIT)
echo MIT License > LICENSE
echo.>> LICENSE
echo Copyright (c) %YEAR% %AUTHOR_NAME% >> LICENSE
echo.>> LICENSE
echo Permission is hereby granted, free of charge, to any person obtaining a copy >> LICENSE
echo of this software and associated documentation files (the "Software"), to deal >> LICENSE
echo in the Software without restriction, including without limitation the rights >> LICENSE
echo to use, copy, modify, merge, publish, distribute, sublicense, and/or sell >> LICENSE
echo copies of the Software, and to permit persons to whom the Software is >> LICENSE
echo furnished to do so, subject to the following conditions: >> LICENSE

git add .
git commit -m "Initial commit: safe AST-based calculator"

echo.
echo ✅ Done! Repository is ready.
pause
