
@echo off
title Online Retail ELT Pipeline

echo =====================================
echo       ONLINE RETAIL ELT PIPELINE
echo =====================================

cd /d "%~dp0"

echo.
echo [1/3] Extract and Load with Python...
py -3.12 load_data.py

if errorlevel 1 (
    echo ERROR: Python loading failed!
    pause
    exit /b 1
)

echo.
echo [2/3] Transform data with dbt...
cd online_retail_dbt

"C:\Users\user\AppData\Local\Programs\Python\Python312\Scripts\dbt.exe" run

if errorlevel 1 (
    echo ERROR: dbt run failed!
    pause
    exit /b 1
)

echo.
echo [3/3] Testing data quality...
"C:\Users\user\AppData\Local\Programs\Python\Python312\Scripts\dbt.exe" test

if errorlevel 1 (
    echo ERROR: dbt tests failed!
    pause
    exit /b 1
)

echo.
echo =====================================
echo       PIPELINE COMPLETED!
echo =====================================

pause
