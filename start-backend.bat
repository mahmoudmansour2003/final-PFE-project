@echo off
echo Starting Backend Server...
cd backend
mvn spring-boot:run -Dspring-boot.run.profiles=local
pause
