# Система управления пользователями

Полноценное веб-приложение для ведения пользователей информационной системы с авторизацией по логину/паролю.

## 🏗 Архитектура

```
┌─────────────────┐     ┌─────────────────────┐     ┌──────────────┐
│   Vue.js 3      │────▶│  Spring Boot 3.2    │────▶│  PostgreSQL  │
│   (Frontend)    │ REST│  (Backend)          │ JPA │              │
│   Port: 5173    │ API │  Port: 8080         │     │  Port: 5432  │
└─────────────────┘     └─────────────────────┘     └──────────────┘
        JWT                     BCrypt
     Auth Flow              Password Hash
```

## 🛠 Технологический стек

| Слой | Технология | Версия |
|------|-----------|--------|
| **Frontend** | Vue.js 3 + Vite | 3.4+ / 5.0+ |
| **State Management** | Pinia | 2.1+ |
| **Routing** | Vue Router | 4.2+ |
| **HTTP Client** | Axios | 1.6+ |
| **Backend** | Java + Spring Boot | 17 / 3.2 |
| **Security** | Spring Security + JWT | - |
| **ORM** | Spring Data JPA / Hibernate | - |
| **Database** | PostgreSQL | 14+ |
| **Build (Front)** | Vite | 5.0+ |
| **Build (Back)** | Maven | 3.8+ |

## 📁 Структура проекта

```
user-management/
├── backend/                          # Java Spring Boot
│   ├── pom.xml                       # Maven зависимости
│   ├── mvnw                          # Maven Wrapper
│   ├── Dockerfile                    # Docker образ backend
│   ├── .env.example                  # Пример переменных окружения
│   └── src/main/
│       ├── java/com/example/usermanagement/
│       │   ├── UserManagementApplication.java   # Точка входа
│       │   ├── config/
│       │   │   ├── SecurityConfig.java          # Spring Security + CORS
│       │   │   └── DataInitializer.java         # Создание admin при старте
│       │   ├── controller/
│       │   │   ├── AuthController.java          # POST /api/auth/login
│       │   │   └── UserController.java          # CRUD /api/users
│       │   ├── dto/
│       │   │   ├── LoginRequest.java            # DTO входа
│       │   │   ├── AuthResponse.java            # DTO ответа с JWT
│       │   │   └── UserDTO.java                 # DTO пользователя
│       │   ├── model/
│       │   │   └── User.java                    # JPA Entity
│       │   ├── repository/
│       │   │   └── UserRepository.java          # Spring Data JPA
│       │   ├── security/
│       │   │   ├── JwtUtil.java                 # Генерация/валидация JWT
│       │   │   └── JwtAuthFilter.java           # Фильтр авторизации
│       │   ├── service/
│       │   │   ├── AuthService.java             # Логика авторизации
│       │   │   └── UserService.java             # Бизнес-логика пользователей
│       │   └── exception/
│       │       └── GlobalExceptionHandler.java  # Обработка ошибок
│       └── resources/
│           └── application.yml                  # Конфигурация
│
├── frontend/                         # Vue.js SPA
│   └── src/
│       ├── main.js                   # Точка входа Vue
│       ├── App.vue                   # Корневой компонент
│       ├── router/index.js           # Маршруты + навигационные guard'ы
│       ├── stores/auth.js            # Pinia store (авторизация)
│       ├── services/api.js           # Axios клиент + интерсепторы
│       ├── views/
│       │   ├── LoginView.vue         # Страница входа
│       │   └── UsersView.vue         # Управление пользователями
│       └── styles/main.css           # Глобальные стили
│
├── database/
│   └── init.sql                      # SQL скрипт инициализации БД
│
├── dist/                             # Собранный frontend (после build)
├── docker-compose.yml                # Docker Compose для всего стека
├── Dockerfile.frontend               # Docker образ frontend
├── nginx.conf                        # Nginx конфигурация
├── start.sh                          # Скрипт запуска (Linux/Mac)
├── start.bat                         # Скрипт запуска (Windows)
└── README.md                         # Документация
```

## 📋 Требования для запуска

### Обязательные:
| Компонент | Минимальная версия | Проверка |
|-----------|-------------------|----------|
| **Java JDK** | 17+ | `java -version` |
| **Maven** | 3.8+ (или используйте mvnw) | `mvn -version` |
| **Node.js** | 18+ | `node -v` |
| **npm** | 9+ | `npm -v` |
| **PostgreSQL** | 14+ | `psql --version` |

### Опциональные:
| Компонент | Назначение |
|-----------|-----------|
| Docker + Docker Compose | Запуск всего стека в контейнерах |

---

## 🚀 Запуск приложения

### Вариант 1: Автоматический запуск (рекомендуется)

**Linux / macOS:**
```bash
chmod +x start.sh
./start.sh
```

**Windows:**
```cmd
start.bat
```

### Вариант 2: Пошаговый запуск

#### Шаг 1: Подготовка PostgreSQL

```bash
# Запустите PostgreSQL
sudo systemctl start postgresql    # Linux
# или через pgAdmin / PostgreSQL installer

# Создайте базу данных
psql -U postgres -c "CREATE DATABASE user_management;"

# Или используйте готовый скрипт
psql -U postgres -f database/init.sql
```

#### Шаг 2: Настройка подключения к БД

Отредактируйте `backend/src/main/resources/application.yml`:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/user_management
    username: postgres          # ← ваш логин
    password: postgres          # ← ваш пароль
```

#### Шаг 3: Сборка и запуск Backend

```bash
cd backend

# Сборка (пропустит тесты для ускорения)
mvn clean package -DskipTests
# или с Maven Wrapper:
./mvnw clean package -DskipTests

# Запуск
java -jar target/user-management-1.0.0.jar
```

Backend запустится на **http://localhost:8080**

#### Шаг 4: Сборка и запуск Frontend

```bash
cd frontend

# Установка зависимостей
npm install

# Режим разработки (с hot-reload)
npm run dev

# ИЛИ сборка для продакшена
npm run build
npm run preview
```

Frontend запустится на **http://localhost:5173**

### Вариант 3: Docker Compose (всё в контейнерах)

```bash
# Запуск всего стека
docker-compose up -d

# Просмотр логов
docker-compose logs -f

# Остановка
docker-compose down
```

Приложение будет доступно на **http://localhost**

---

## 🔐 Тестовый аккаунт

При первом запуске автоматически создаётся администратор:

| Поле | Значение |
|------|----------|
| **Логин** | `admin` |
| **Пароль** | `admin123` |
| **Роль** | ADMIN |

> ⚠️ **Важно:** Смените пароль после первого входа!

---

## 📡 REST API

### Авторизация

| Метод | Endpoint | Описание | Auth |
|-------|----------|----------|------|
| `POST` | `/api/auth/login` | Получить JWT токен | ❌ Нет |

**Пример запроса:**
```json
POST /api/auth/login
{
  "login": "admin",
  "password": "admin123"
}
```

**Пример ответа:**
```json
{
  "token": "eyJhbGciOiJIUzM4NCJ9...",
  "login": "admin",
  "role": "ADMIN",
  "firstName": "Admin",
  "lastName": "System"
}
```

### Управление пользователями

| Метод | Endpoint | Описание | Auth |
|-------|----------|----------|------|
| `GET` | `/api/users` | Список всех пользователей | ✅ JWT |
| `GET` | `/api/users/active` | Только активные | ✅ JWT |
| `GET` | `/api/users/{id}` | Пользователь по ID | ✅ JWT |
| `GET` | `/api/users/search?query=...` | Поиск по имени | ✅ JWT |
| `POST` | `/api/users` | Создать пользователя | ✅ JWT |
| `PUT` | `/api/users/{id}` | Обновить пользователя | ✅ JWT |
| `DELETE` | `/api/users/{id}` | Удалить пользователя | ✅ JWT |
| `PATCH` | `/api/users/{id}/toggle-active` | Активировать/блокировать | ✅ JWT |

**Пример создания пользователя:**
```json
POST /api/users
Authorization: Bearer <token>
{
  "login": "ivanov",
  "password": "pass123",
  "firstName": "Иван",
  "lastName": "Иванов",
  "email": "ivanov@example.com",
  "phone": "+79991234567",
  "role": "USER",
  "active": true
}
```

---

## 🖥 Функциональность UI

### Страница авторизации
- Форма ввода логина/пароля
- Валидация на клиенте
- Отображение ошибок
- Подсказка с тестовым аккаунтом

### Страница управления пользователями
- 📋 Таблица всех пользователей с колонками: ID, логин, имя, фамилия, email, телефон, роль, статус
- 🔍 Поиск по имени/фамилии в реальном времени
- ➕ Добавление нового пользователя (модальное окно)
- ✏️ Редактирование существующего пользователя
- 🗑️ Удаление пользователя (с подтверждением)
- 🔒/🔓 Блокировка/разблокировка аккаунта
- 🏷️ Визуальные бейджи для ролей и статусов
- 📱 Адаптивный дизайн (мобильные устройства)

---

## 🔒 Безопасность

| Механизм | Описание |
|----------|----------|
| **BCrypt** | Хеширование паролей (стоимость 10) |
| **JWT** | Stateless аутентификация, токен в заголовке `Authorization: Bearer` |
| **Spring Security** | Фильтр цепочки, защита endpoints |
| **CORS** | Настроен для localhost:5173 |
| **Валидация** | Jakarta Validation на DTO (backend + frontend) |
| **Токен** | Срок действия 24 часа (настраивается) |

---

## 🗄 База данных

### Таблица `users`

| Колонка | Тип | Описание |
|---------|-----|----------|
| `id` | BIGSERIAL PK | Автоинкремент |
| `login` | VARCHAR(50) UNIQUE | Логин для входа |
| `password` | VARCHAR(255) | BCrypt хэш пароля |
| `first_name` | VARCHAR(100) | Имя |
| `last_name` | VARCHAR(100) | Фамилия |
| `email` | VARCHAR(150) UNIQUE | Email |
| `phone` | VARCHAR(20) | Телефон |
| `active` | BOOLEAN DEFAULT TRUE | Активен/заблокирован |
| `role` | VARCHAR(20) DEFAULT 'USER' | Роль (ADMIN/USER) |
| `created_at` | TIMESTAMP | Дата создания |
| `updated_at` | TIMESTAMP | Дата обновления |

> Таблица создаётся автоматически через Hibernate (`ddl-auto: update`).

---

## ⚙️ Конфигурация

### Backend (application.yml)

```yaml
server:
  port: 8080

spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/user_management
    username: postgres
    password: postgres

jwt:
  secret: mySecretKeyForJWTTokenGenerationThatIsLongEnoughToBeSecure2024
  expiration: 86400000  # 24 часа в миллисекундах
```

### Frontend (vite.config.js)

```javascript
// Проксирование API запросов на backend
proxy: {
  '/api': {
    target: 'http://localhost:8080',
    changeOrigin: true
  }
}
```

---

## 🐛 Troubleshooting

| Проблема | Решение |
|----------|---------|
| `Connection refused: 5432` | Запустите PostgreSQL |
| `Database "user_management" does not exist` | Выполните `CREATE DATABASE user_management;` |
| `Port 8080 already in use` | Измените порт в application.yml |
| `Port 5173 already in use` | Измените порт в vite.config.js |
| `Invalid login or password` | Проверьте, что admin создан (см. DataInitializer) |
| `CORS error` | Проверьте SecurityConfig.java — allowed origins |
| `401 Unauthorized` | Проверьте JWT токен в заголовке запроса |

---

## 📦 Сборка для продакшена

```bash
# 1. Собрать frontend
cd frontend && npm run build
# Файлы в dist/

# 2. Собрать backend
cd backend && mvn clean package -DskipTests
# JAR в target/user-management-1.0.0.jar

# 3. Запустить
java -jar backend/target/user-management-1.0.0.jar

# 4. Разместить dist/ на Nginx или другом веб-сервере
```

---

## 📝 Лицензия

MIT
