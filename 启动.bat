@echo off
chcp 65001 >nul
title Circuit TF Lab
cd /d "%~dp0"

rem Dev mode: requires local Python. For the released package, run CircuitTFLab.exe
rem (Chinese comments break cmd parsing under chcp 65001, so keep this file ASCII only)
set "PY=D:\Anaconda3\envs\py311\python.exe"
if not exist "%PY%" set "PY=python"

"%PY%" launcher.py
if errorlevel 1 pause
