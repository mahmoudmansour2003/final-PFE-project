@echo off
echo Starting Backend Server with debug output...
cd /d "D:\28-09-2025-master\backend"
echo Current directory: %CD%
echo Checking if pom.xml exists...
if exist pom.xml (
    echo pom.xml found!
) else (
    echo ERROR: pom.xml not found!
    pause
    exit /b 1
)
echo Starting Maven Spring Boot...
mvn spring-boot:run -Dspring-boot.run.profiles=local
echo Backend stopped.
pause
