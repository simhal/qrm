@echo off
rem Wrapper so the build runs regardless of the PowerShell execution policy.
rem Usage: build            (HTML + PDF)
rem        build -NoPdf     (HTML only)
rem        build -Case      (re-run case\case.R first)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
