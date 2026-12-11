@echo off
REM Скрипт для запуска всего приложения (Windows)

echo =========================================
echo   Система управления пользователями
echo =========================================
echo.

REM Проверка Java
echo Проверка Java...
java -version >nul 2>&1
if errorlevel 1 (
    echo Java не найдена! Установите Java 17+
    exit /b 1
)

REM Проверка PostgreSQL
echo Проверка PostgreSQL...
psql -U postgres -c "SELECT 1" >nul 2>&1
if errorlevel 1 (
    echo PostgreSQL не отвечает. Проверьте, запущен ли сервер.
)

REM Создание БД
echo Создание базы данных...
psql -U postgres -c "CREATE DATABASE user_management;" 2>nul

REM Сборка backend
echo.
echo Сборка backend...
cd backend
call mvnw.cmd clean package -DskipTests
if errorlevel 1 (
    echo Ошибка сборки backend
    exit /b 1
)
echo Backend собран

REM Установка frontend
echo.
echo Установка зависимостей frontend...
cd ..\frontend
call npm install

REM Сборка frontend
echo.
echo Сборка frontend...
call npm run build
if errorlevel 1 (
    echo Ошибка сборки frontend
    exit /b 1
)
echo Frontend собран

REM Запуск
echo.
echo Запуск backend...
cd ..\backend
start "Backend" java -jar target\user-management-1.0.0.jar

echo Запуск frontend...
cd ..\frontend
start "Frontend" cmd /c npm run dev

echo.
echo =========================================
echo   Приложение запущено!
echo   Frontend: http://localhost:5173
echo   Backend:  http://localhost:8080
echo   Логин: admin / admin123
echo =========================================
