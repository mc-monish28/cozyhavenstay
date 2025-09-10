@echo off
echo Building CozyHaven Stay Docker Image...

REM Build the Docker image
docker build -t cozyhaven-stay:latest .

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Docker image built successfully!
    echo.
    echo To run the application with Docker Compose:
    echo   docker-compose up -d
    echo.
    echo To run just the application (requires external MySQL):
    echo   docker run -p 8080:8080 cozyhaven-stay:latest
    echo.
    echo To view running containers:
    echo   docker ps
    echo.
    echo To stop the application:
    echo   docker-compose down
) else (
    echo.
    echo ❌ Docker build failed!
    echo Please check the error messages above.
)

pause
