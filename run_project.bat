@echo off
echo Starting Smart Lab Monitoring System...
echo.

REM Try to find Java in common locations
set JAVA_PATH=""

REM Check Program Files
if exist "C:\Program Files\Java\jdk*\bin\java.exe" (
    for /d %%i in ("C:\Program Files\Java\jdk*") do set JAVA_PATH=%%i\bin\java.exe
)

REM Check Program Files (x86)
if exist "C:\Program Files (x86)\Java\jdk*\bin\java.exe" (
    for /d %%i in ("C:\Program Files (x86)\Java\jdk*") do set JAVA_PATH=%%i\bin\java.exe
)

REM Check for JRE
if exist "C:\Program Files\Java\jre*\bin\java.exe" (
    for /d %%i in ("C:\Program Files\Java\jre*") do set JAVA_PATH=%%i\bin\java.exe
)

REM Check for JRE in x86
if exist "C:\Program Files (x86)\Java\jre*\bin\java.exe" (
    for /d %%i in ("C:\Program Files (x86)\Java\jre*") do set JAVA_PATH=%%i\bin\java.exe
)

REM Try to run with found Java
if not "%JAVA_PATH%"=="" (
    echo Found Java at: %JAVA_PATH%
    echo Starting application...
    "%JAVA_PATH%" -jar Exam_Control.jar
) else (
    echo Java not found in common locations.
    echo Please install Java JDK or JRE and try again.
    echo.
    echo You can download Java from: https://www.oracle.com/java/technologies/downloads/
    echo or from: https://openjdk.org/
    pause
)

