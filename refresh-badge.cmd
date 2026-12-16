@echo off
setlocal
cd /d D:\Me\work\oOtudesOo

set THM_USERNAME=oOtudesOo
set THEME=rotate
set OUTPUT_PATH=assets/thm_badge.svg
set PYTHON_BIN=python

node "%USERPROFILE%\.thm-badge\src\generate.js"
if errorlevel 1 exit /b 1

git add -A
git diff --cached --quiet
if errorlevel 1 git commit -m "chore: refresh TryHackMe badge"
git push

endlocal
