# Инструкция по развёртыванию на Windows

Пошаговая инструкция по установке и запуску системы управления пользователями на Windows.

---

## 📋 Содержание

1. [Требования](#требования)
2. [Установка Java](#1-установка-java-jdk-17)
3. [Установка Node.js](#2-установка-nodejs)
4. [Установка PostgreSQL](#3-установка-postgresql)
5. [Установка Maven](#4-установка-maven-опционально)
6. [Настройка базы данных](#5-настройка-базы-данных)
7. [Сборка и запуск Backend](#6-сборка-и-запуск-backend)
8. [Сборка и запуск Frontend](#7-сборка-и-запуск-frontend)
9. [Проверка работы](#8-проверка-работы)
10. [Альтернатива: Docker](#альтернатива-docker-desktop)
11. [Troubleshooting](#troubleshooting)

---

## Требования

| Компонент | Версия | Размер |
|-----------|--------|--------|
| Windows | 10/11 | - |
| Java JDK | 17+ | ~300 MB |
| Node.js | 18+ LTS | ~100 MB |
| PostgreSQL | 14+ | ~200 MB |
| Maven | 3.8+ (опционально) | ~50 MB |
| Свободное место | - | ~1 GB |

---

## 1. Установка Java JDK 17

### Скачать
Перейдите на официальный сайт:
- **Oracle JDK**: https://www.oracle.com/java/technologies/downloads/#java17
- **Eclipse Temurin (рекомендуется)**: https://adoptium.net/temurin/releases/?version=17

Выберите:
- **Operating System**: Windows
- **Architecture**: x64
- **Package Type**: JDK
- **Format**: MSI

### Установить
1. Запустите скачанный `.msi` файл
2. Следуйте инструкциям установщика
3. Выберите путь установки (по умолчанию: `C:\Program Files\Eclipse Adoptium\jdk-17...`)
4. Убедитесь, что отмечена опция **"Set JAVA_HOME variable"**
5. Завершите установку

### Проверить
Откройте **Command Prompt** (cmd) или **PowerShell** и выполните:

```cmd
java -version
```

Должно вывести что-то вроде:
```
openjdk version "17.0.9" 2023-10-17
OpenJDK Runtime Environment Temurin-17.0.9+9 (build 17.0.9+9)
OpenJDK 64-Bit Server Temurin-17.0.9+9 (build 17.0.9+9, mixed mode, sharing)
```

### Если команда не найдена
Добавьте Java в PATH вручную:

1. Нажмите `Win + R`, введите `sysdm.cpl`, нажмите Enter
2. Перейдите на вкладку **"Дополнительно"** → **"Переменные среды"**
3. В разделе **"Системные переменные"** найдите `Path` → **"Изменить"**
4. Нажмите **"Создать"** и добавьте путь к bin:
   ```
   C:\Program Files\Eclipse Adoptium\jdk-17.0.9.8-hotspot\bin
   ```
5. Нажмите **OK** во всех окнах
6. **Перезапустите** Command Prompt

---

## 2. Установка Node.js

### Скачать
Перейдите на официальный сайт:
- https://nodejs.org/

Скачайте **LTS версию** (например, 20.x LTS) — файл `.msi`

### Установить
1. Запустите скачанный `.msi` файл
2. Примите лицензионное соглашение
3. Выберите путь установки (по умолчанию: `C:\Program Files\nodejs\`)
4. Убедитесь, что отмечены все компоненты:
   - ✅ Node.js runtime
   - ✅ npm package manager
   - ✅ Add to PATH
5. **Опционально**: Можно установить "Tools for Native Modules" (Chocolatey)
6. Завершите установку

### Проверить
Откройте **новый** Command Prompt и выполните:

```cmd
node -v
npm -v
```

Должно вывести:
```
v20.11.0
10.2.4
```

---

## 3. Установка PostgreSQL

### Скачать
Перейдите на официальный сайт:
- https://www.postgresql.org/download/windows/

Нажмите **"Download the installer"** и выберите последнюю версию (16.x)

### Установить
1. Запустите скачанный `.exe` файл
2. Выберите компоненты для установки:
   - ✅ PostgreSQL Server
   - ✅ pgAdmin 4 (графический интерфейс)
   - ✅ Command Line Tools
3. Укажите путь установки (по умолчанию: `C:\Program Files\PostgreSQL\16\`)
4. **Важно**: Запомните пароль для пользователя `postgres`!
   - Рекомендуется: `postgres` (или свой надёжный пароль)
5. Порт: `5432` (оставьте по умолчанию)
6. Locale: **[Russian_Russia.1251]** или **[Default locale]**
7. Завершите установку

### Проверить
Откройте Command Prompt и выполните:

```cmd
"C:\Program Files\PostgreSQL\16\bin\psql.exe" -U postgres
```

Введите пароль, который вы задали при установке.

Если видите приглашение `postgres=#` — всё работает! Введите `\q` для выхода.

### Добавить PostgreSQL в PATH (опционально)
Чтобы не указывать полный путь к psql:

1. Откройте **Переменные среды** (см. инструкцию для Java)
2. В `Path` добавьте:
   ```
   C:\Program Files\PostgreSQL\16\bin
   ```
3. Перезапустите Command Prompt

Теперь можно просто:
```cmd
psql -U postgres
```

---

## 4. Установка Maven (опционально)

Maven нужен для сборки backend. Если не хотите устанавливать, используйте Maven Wrapper (`mvnw.cmd`), который уже включён в проект.

### Скачать
Перейдите на:
- https://maven.apache.org/download.cgi

Скачайте **Binary zip archive** (например, `apache-maven-3.9.6-bin.zip`)

### Установить
1. Распакуйте архив в `C:\Program Files\` (или другое место)
2. Должна получиться папка: `C:\Program Files\apache-maven-3.9.6\`

### Добавить в PATH
1. Откройте **Переменные среды**
2. Создайте новую **системную переменную**:
   - **Имя**: `MAVEN_HOME`
   - **Значение**: `C:\Program Files\apache-maven-3.9.6`
3. В переменную `Path` добавьте:
   ```
   %MAVEN_HOME%\bin
   ```
4. Перезапустите Command Prompt

### Проверить
```cmd
mvn -version
```

---

## 5. Настройка базы данных

### Создать базу данных

Откройте Command Prompt и выполните:

```cmd
psql -U postgres
```

Введите пароль. В консоли PostgreSQL выполните:

```sql
CREATE DATABASE user_management;
\c user_management
\q
```

Или одной командой:
```cmd
psql -U postgres -c "CREATE DATABASE user_management;"
```

### Альтернатива: pgAdmin
1. Запустите **pgAdmin 4** (установился вместе с PostgreSQL)
2. Подключитесь к серверу (введите пароль postgres)
3. Правой кнопкой на **Databases** → **Create** → **Database**
4. Имя: `user_management`
5. Нажмите **Save**

### Настроить подключение в backend

Откройте файл `backend/src/main/resources/application.yml` и убедитесь, что настройки соответствуют вашей системе:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/user_management
    username: postgres          # ваш логин
    password: postgres          # ваш пароль (который задали при установке)
```

**Замените `password: postgres` на ваш реальный пароль PostgreSQL!**

---

## 6. Сборка и запуск Backend

### Перейти в папку backend

Откройте Command Prompt и перейдите в папку проекта:

```cmd
cd C:\path\to\your\project\backend
```

### Собрать проект

**Вариант 1: С Maven Wrapper (без установки Maven)**
```cmd
mvnw.cmd clean package -DskipTests
```

**Вариант 2: С установленным Maven**
```cmd
mvn clean package -DskipTests
```

Дождитесь сообщения `BUILD SUCCESS`. Это может занять 2-5 минут при первом запуске (скачивание зависимостей).

### Запустить приложение

```cmd
java -jar target\user-management-1.0.0.jar
```

Вы должны увидеть логи Spring Boot:
```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.2.0)

...
Tomcat started on port(s): 8080 (http)
Started UserManagementApplication in X.XXX seconds
```

**Не закрывайте это окно!** Backend работает.

### Проверить backend

Откройте браузер и перейдите:
```
http://localhost:8080/api/auth/login
```

Должна появиться ошибка (это нормально — GET не поддерживается, нужен POST).

---

## 7. Сборка и запуск Frontend

### Открыть НОВОЕ окно Command Prompt

**Важно**: Не закрывайте окно с backend! Откройте второе окно.

### Перейти в папку frontend

```cmd
cd C:\path\to\your\project
```

### Установить зависимости

```cmd
npm install
```

Дождитесь завершения установки (1-2 минуты).

### Запустить в режиме разработки

```cmd
npm run dev
```

Вы должны увидеть:
```
  VITE v5.0.8  ready in 500 ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
  ➜  press h + enter to show help
```

### Открыть приложение

Перейдите в браузере:
```
http://localhost:5173
```

---

## 8. Проверка работы

### Вход в систему

1. Откройте http://localhost:5173
2. Вы должны увидеть страницу входа
3. Введите:
   - **Логин**: `admin`
   - **Пароль**: `admin123`
4. Нажмите **"Войти"**

### Тестирование функциональности

После входа вы попадёте на страницу управления пользователями:

✅ **Добавить пользователя**
- Нажмите кнопку "+ Добавить пользователя"
- Заполните форму
- Нажмите "Сохранить"

✅ **Редактировать пользователя**
- Нажмите ✏️ на любом пользователе
- Измените данные
- Нажмите "Сохранить"

✅ **Заблокировать/разблокировать**
- Нажмите 🔒 чтобы заблокировать
- Нажмите 🔓 чтобы разблокировать

✅ **Удалить пользователя**
- Нажмите 🗑️
- Подтвердите удаление

✅ **Поиск**
- Введите имя в поле поиска
- Результаты отфильтруются

---

## Альтернатива: Docker Desktop

Если не хотите устанавливать все компоненты вручную, используйте Docker.

### Установить Docker Desktop

1. Скачайте: https://www.docker.com/products/docker-desktop/
2. Установите (потребуется WSL 2 или Hyper-V)
3. Перезагрузите компьютер
4. Запустите Docker Desktop

### Запустить приложение

Откройте Command Prompt в папке проекта:

```cmd
cd C:\path\to\your\project
docker-compose up -d
```

Приложение будет доступно:
- **Frontend**: http://localhost
- **Backend**: http://localhost:8080
- **PostgreSQL**: localhost:5432

### Остановить

```cmd
docker-compose down
```

---

## Troubleshooting

### Проблема: `java не является внутренней или внешней командой`

**Решение**: Java не добавлена в PATH.
1. Проверьте установку: `C:\Program Files\Eclipse Adoptium\jdk-17...\bin\java.exe`
2. Добавьте путь в переменную `Path` (см. раздел "Установка Java")
3. Перезапустите Command Prompt

---

### Проблема: `psql не является внутренней или внешней командой`

**Решение**: PostgreSQL не добавлена в PATH.
1. Используйте полный путь:
   ```cmd
   "C:\Program Files\PostgreSQL\16\bin\psql.exe" -U postgres
   ```
2. Или добавьте в PATH (см. раздел "Установка PostgreSQL")

---

### Проблема: `Connection refused: localhost:5432`

**Решение**: PostgreSQL не запущен.
1. Нажмите `Win + R`, введите `services.msc`
2. Найдите службу **postgresql-x64-16**
3. Правой кнопкой → **Запустить**
4. Или через командную строку (от администратора):
   ```cmd
   net start postgresql-x64-16
   ```

---

### Проблема: `FATAL: password authentication failed for user "postgres"`

**Решение**: Неверный пароль в `application.yml`.
1. Откройте `backend/src/main/resources/application.yml`
2. Измените `password: postgres` на ваш реальный пароль PostgreSQL
3. Перезапустите backend

---

### Проблема: `Port 8080 already in use`

**Решение**: Порт 8080 занят другим приложением.

**Вариант 1**: Измените порт в `backend/src/main/resources/application.yml`:
```yaml
server:
  port: 8081
```

**Вариант 2**: Найдите и остановите процесс:
```cmd
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

---

### Проблема: `Port 5173 already in use`

**Решение**: Порт 5173 занят.

Измените порт в `vite.config.js`:
```javascript
server: {
  port: 5174,  // измените на другой порт
  ...
}
```

---

### Проблема: `npm ERR! code EACCES` или ошибки прав доступа

**Решение**: Запустите Command Prompt от имени администратора:
1. Нажмите `Win + X`
2. Выберите **"Командная строка (администратор)"** или **"Windows PowerShell (администратор)"**

---

### Проблема: `Cannot find module` или ошибки npm

**Решение**: Очистите кэш npm и переустановите:
```cmd
cd frontend
rmdir /s /q node_modules
del package-lock.json
npm cache clean --force
npm install
```

---

### Проблема: Backend не видит базу данных

**Решение**: Проверьте настройки подключения:
1. Убедитесь, что БД создана:
   ```cmd
   psql -U postgres -l
   ```
2. Должна быть база `user_management`
3. Если нет — создайте:
   ```cmd
   psql -U postgres -c "CREATE DATABASE user_management;"
   ```

---

### Проблема: Ошибка CORS в браузере

**Решение**: Проверьте `SecurityConfig.java`:
```java
config.setAllowedOrigins(List.of("http://localhost:5173", "http://localhost:3000"));
```

Убедитесь, что ваш порт frontend указан в списке.

---

### Проблема: `BUILD FAILURE` при сборке backend

**Решение**:
1. Проверьте версию Java:
   ```cmd
   java -version
   ```
   Должна быть 17+

2. Очистите Maven кэш:
   ```cmd
   mvn clean
   ```

3. Попробуйте собрать заново:
   ```cmd
   mvnw.cmd clean package -DskipTests
   ```

---

## Полезные команды Windows

### Управление службами

```cmd
# Запустить PostgreSQL
net start postgresql-x64-16

# Остановить PostgreSQL
net stop postgresql-x64-16

# Проверить статус
sc query postgresql-x64-16
```

### Управление процессами

```cmd
# Найти процесс на порту
netstat -ano | findstr :8080

# Убить процесс по PID
taskkill /PID 1234 /F

# Найти Java процесс
tasklist | findstr java
```

### Переменные окружения

```cmd
# Показать все переменные
set

# Показать конкретную переменную
echo %JAVA_HOME%
echo %PATH%

# Установить переменную (временно, до закрытия окна)
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.9.8-hotspot
```

---

## Автозапуск приложения

### Создать BAT-файл для быстрого запуска

Создайте файл `start-app.bat` в корне проекта:

```batch
@echo off
echo Запуск системы управления пользователями...
echo.

REM Запуск PostgreSQL (если не запущен)
net start postgresql-x64-16 2>nul

REM Запуск backend в новом окне
start "Backend" cmd /k "cd backend && java -jar target\user-management-1.0.0.jar"

REM Ждём 10 секунд пока backend запустится
echo Ожидание запуска backend...
timeout /t 10 /nobreak >nul

REM Запуск frontend в новом окне
start "Frontend" cmd /k "npm run dev"

echo.
echo Приложение запущено!
echo Frontend: http://localhost:5173
echo Backend: http://localhost:8080
echo.
pause
```

Двойной клик на `start-app.bat` запустит всё приложение.

---

## Создание ярлыка на рабочем столе

1. Правой кнопкой на `start-app.bat` → **Отправить** → **Рабочий стол (создать ярлык)**
2. Переименуйте ярлык в "Система управления пользователями"
3. Правой кнопкой → **Свойства** → **Сменить значок** (опционально)

---

## Удаление приложения

### Удалить базу данных
```cmd
psql -U postgres -c "DROP DATABASE user_management;"
```

### Удалить зависимости
```cmd
cd backend
rmdir /s /q target
rmdir /s /q .mvn

cd ..\frontend
rmdir /s /q node_modules
del package-lock.json
```

### Удалить программы
Панель управления → Программы и компоненты → Удалите:
- Eclipse Adoptium JDK
- Node.js
- PostgreSQL

---

## Поддержка

Если возникли проблемы, которых нет в этом руководстве:

1. Проверьте логи backend в окне Command Prompt
2. Откройте консоль браузера (F12) и проверьте ошибки
3. Проверьте, что все сервисы запущены (PostgreSQL, backend, frontend)

---

**Готово!** Теперь у вас есть полностью рабочая система управления пользователями на Windows.
