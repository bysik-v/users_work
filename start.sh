#!/bin/bash
# Скрипт для запуска всего приложения

echo "========================================="
echo "  Система управления пользователями"
echo "========================================="
echo ""

# Проверка PostgreSQL
echo "📋 Проверка PostgreSQL..."
if command -v psql &> /dev/null; then
    if psql -U postgres -c "SELECT 1" &> /dev/null; then
        echo "✅ PostgreSQL подключен"
    else
        echo "⚠️  PostgreSQL не отвечает. Проверьте, запущен ли сервер."
        echo "   Запустите: sudo systemctl start postgresql"
        exit 1
    fi
else
    echo "⚠️  psql не найден. Убедитесь, что PostgreSQL установлен и запущен."
fi

# Создание БД
echo ""
echo "📦 Создание базы данных..."
psql -U postgres -c "CREATE DATABASE user_management;" 2>/dev/null || echo "   БД уже существует"

# Сборка backend
echo ""
echo "🔨 Сборка backend..."
cd backend
if [ -f "./mvnw" ]; then
    ./mvnw clean package -DskipTests
else
    mvn clean package -DskipTests
fi

if [ $? -ne 0 ]; then
    echo "❌ Ошибка сборки backend"
    exit 1
fi
echo "✅ Backend собран"

# Установка frontend
echo ""
echo "📦 Установка зависимостей frontend..."
cd ../frontend
npm install

# Сборка frontend
echo ""
echo "🔨 Сборка frontend..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Ошибка сборки frontend"
    exit 1
fi
echo "✅ Frontend собран"

# Запуск backend
echo ""
echo "🚀 Запуск backend на порту 8080..."
cd ../backend
java -jar target/user-management-1.0.0.jar &
BACKEND_PID=$!

# Запуск frontend dev server
echo "🚀 Запуск frontend на порту 5173..."
cd ../frontend
npm run dev &
FRONTEND_PID=$!

echo ""
echo "========================================="
echo "  Приложение запущено!"
echo "  Frontend: http://localhost:5173"
echo "  Backend:  http://localhost:8080"
echo "  Логин: admin / admin123"
echo "========================================="
echo ""
echo "Нажмите Ctrl+C для остановки"

# Ожидание
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" SIGINT SIGTERM
wait
