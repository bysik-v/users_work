@echo off
chcp 65001 >nul 2>&1
title Система управления пользователями - Запуск...

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║     Система управления пользователями - Запуск...       ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.

REM Проверка Java
echo [1/6] Проверка Java...
java -version >nul 2>&1
if errorlevel 1 (
    echo [ОШИБКА] Java не найдена! Установите Java 17+
    echo Скачайте с: https://adoptium.net/
    pause
    exit /b 1
)
for /f "tokens=3" %%g in ('java -version 2^>^&1 ^| findstr /i "version"') do (
    set JAVA_VERSION=%%g
)
set JAVA_VERSION=%JAVA_VERSION:"=%
echo    Java версия: %JAVA_VERSION% ✓

REM Проверка Node.js
echo [2/6] Проверка Node.js...
node -v >nul 2>&1
if errorlevel 1 (
    echo [ОШИБКА] Node.js не найден! Установите Node.js 18+
    echo Скачайте с: https://nodejs.org/
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo    Node.js версия: %NODE_VERSION% ✓

REM Запуск PostgreSQL
echo [3/6] Проверка PostgreSQL...
net start postgresql-x64-16 >nul 2>&1
net start postgresql-x64-15 >nul 2>&1
net start postgresql-x64-14 >nul 2>&1

psql -U postgres -c "SELECT 1" >nul 2>&1
if errorlevel 1 (
    echo [ПРЕДУПРЕЖДЕНИЕ] PostgreSQL не отвечает.
    echo Запустите PostgreSQL вручную через services.msc
    echo.
    choice /C YN /M "Продолжить без проверки PostgreSQL?"
    if errorlevel 2 exit /b 1
) else (
    echo    PostgreSQL запущен ✓
)

REM Создание БД
echo [4/6] Создание базы данных...
psql -U postgres -c "CREATE DATABASE user_management;" >nul 2>&1
if errorlevel 1 (
    echo    База данных уже существует ✓
) else (
    echo    База данных создана ✓
)

REM Сборка backend
echo [5/6] Сборка backend...
cd backend
if not exist "target\user-management-1.0.0.jar" (
    echo    Сборка JAR (это займёт несколько минут при первом запуске)...
    if exist "mvnw.cmd" (
        call mvnw.cmd clean package -DskipTests >nul 2>&1
    ) else (
        call mvn clean package -DskipTests >nul 2>&1
    )
    if errorlevel 1 (
        echo [ОШИБКА] Ошибка сборки backend!
        pause
        exit /b 1
    )
)
echo    Backend собран ✓

REM Установка frontend зависимостей
echo [6/6] Проверка frontend зависимостей...
cd ..\frontend
if not exist "node_modules" (
    echo    Установка зависимостей npm...
    call npm install >nul 2>&1
)
echo    Frontend готов ✓

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║                    Запуск приложения                     ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.

REM Запуск backend в новом окне
start "Backend - User Management" cmd /k "cd /d %~dp0backend && echo Backend запущен на http://localhost:8080 && echo. && java -jar target\user-management-1.0.0.jar"

REM Ждём запуска backend
echo.
echo    Ожидание запуска backend...
timeout /t 12 /nobreak >nul

REM Запуск frontend в новом окне
start "Frontend - User Management" cmd /k "cd /d %~dp0frontend && echo Frontend запущен на http://localhost:5173 && echo. && npm run dev"

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║              Приложение запущено!                        ║
echo ╠═══════════════════════════════════════════════════════════╣
echo ║                                                          ║
echo ║  Frontend:  http://localhost:5173                         ║
echo ║  Backend:   http://localhost:8080                         ║
echo ║                                                          ║
echo ║  Логин:  admin                                           ║
echo ║  Пароль: admin123                                        ║
echo ║                                                          ║
echo ║  Не закрывайте окна Backend и Frontend!                  ║
echo ║                                                          ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.

REM Открыть браузер через 5 секунд
timeout /t 5 /nobreak >nul
start http://localhost:5173

echo Нажмите любую клавишу для остановки приложения...
pause >nul

REM Остановка всех процессов
echo.
echo Остановка приложения...
taskkill /FI "WINDOWTITLE eq Backend - User Management*" /T /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Frontend - User Management*" /T /F >nul 2>&1
echo Приложение остановлено.
pause
