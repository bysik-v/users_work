# Система управления пользователями

Приложение для ведения пользователей информационной системы с авторизацией по login/пароль.

## Технологии

| Компонент | Технология |
|-----------|-----------|
| Backend | Java 17 + Spring Boot 3.2 |
| Frontend | Vue.js 3 + Vite |
| БД | PostgreSQL |
| Аутентификация | JWT (JSON Web Token) |
| ORM | Spring Data JPA / Hibernate |

## Структура проекта

```
├── backend/                    # Java Spring Boot приложение
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/example/usermanagement/
│       │   ├── config/         # Конфигурация (Security, DataInit)
│       │   ├── controller/     # REST контроллеры
│       │   ├── dto/            # DTO объекты
│       │   ├── exception/      # Обработка ошибок
│       │   ├── model/          # JPA сущности
│       │   ├── repository/     # Репозитории данных
│       │   ├── security/       # JWT утилиты и фильтры
│       │   └── service/        # Бизнес-логика
│       └── resources/
│           └── application.yml # Конфигурация приложения
│
├── frontend/                   # Vue.js приложение
│   ├── package.json
│   ├── vite.config.js
│   ├── index.html
│   └── src/
│       ├── main.js
│       ├── App.vue
│       ├── router/             # Маршрутизация
│       ├── stores/             # Pinia хранилища
│       ├── views/              # Страницы (Login, Users)
│       ├── services/           # API клиент (Axios)
│       └── styles/             # CSS стили
│
├── database/                   # SQL скрипты
│   └── init.sql
└── README.md
```

## Требования для запуска

1. **Java 17+** (JDK)
2. **Maven 3.8+**
3. **Node.js 18+** и npm
4. **PostgreSQL 14+**

## Инструкция по запуску

### 1. Подготовка базы данных PostgreSQL

```bash
# Создайте базу данных
psql -U postgres -c "CREATE DATABASE user_management;"

# Или выполните SQL скрипт
psql -U postgres -f database/init.sql
```

### 2. Настройка подключения к БД

Отредактируйте файл `backend/src/main/resources/application.yml`:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/user_management
    username: postgres        # ваш логин
    password: postgres        # ваш пароль
```

### 3. Запуск Backend

```bash
cd backend

# Сборка проекта
mvn clean package -DskipTests

# Запуск приложения
java -jar target/user-management-1.0.0.jar

# ИЛИ через Maven
mvn spring-boot:run
```

Backend будет доступен на `http://localhost:8080`

### 4. Запуск Frontend

```bash
cd frontend

# Установка зависимостей
npm install

# Запуск dev-сервера
npm run dev
```

Frontend будет доступен на `http://localhost:5173`

### 5. Сборка для продакшена

```bash
cd frontend
npm run build
```

Собранные файлы будут в `frontend/dist/`

## Тестовый аккаунт

При первом запуске автоматически создаётся администратор:

| Поле | Значение |
|------|----------|
| Логин | admin |
| Пароль | admin123 |
| Роль | ADMIN |

## API Endpoints

### Авторизация
| Метод | URL | Описание |
|-------|-----|----------|
| POST | `/api/auth/login` | Авторизация (получение JWT) |

### Пользователи (требуют авторизацию)
| Метод | URL | Описание |
|-------|-----|----------|
| GET | `/api/users` | Получить всех пользователей |
| GET | `/api/users/active` | Получить активных пользователей |
| GET | `/api/users/{id}` | Получить пользователя по ID |
| GET | `/api/users/search?query=...` | Поиск пользователей |
| POST | `/api/users` | Создать пользователя |
| PUT | `/api/users/{id}` | Обновить пользователя |
| DELETE | `/api/users/{id}` | Удалить пользователя |
| PATCH | `/api/users/{id}/toggle-active` | Активировать/деактивировать |

## Функциональность

- ✅ Авторизация по логину/паролю с JWT-токенами
- ✅ CRUD операции над пользователями
- ✅ Поиск пользователей по имени
- ✅ Блокировка/разблокировка пользователей
- ✅ Назначение ролей (ADMIN / USER)
- ✅ Валидация данных на клиенте и сервере
- ✅ Хеширование паролей (BCrypt)
- ✅ Адаптивный интерфейс
