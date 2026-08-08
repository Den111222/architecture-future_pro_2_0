# CI/CD с удалённым хранением состояния
## Описание
CI/CD пайплайн для автоматического развёртывания инфраструктуры через Jenkins с использованием удалённого состояния в MinIO (S3-бэкенд).
## Соответствие требованиям
| Требование | Реализация |
|------------|------------|
| Удалённое состояние (S3/MinIO) | `backend "s3"` в каждом окружении, endpoint на MinIO |
| Состояние не хранится локально | Все окружения используют remote state, локальный `.terraform/` не используется |
| `terraform init` | Jenkinsfile stage `OpenTofu Init` |
| `terraform plan` | Jenkinsfile stage `OpenTofu Plan` |
| `terraform apply` | Jenkinsfile stage `OpenTofu Apply` с ручным подтверждением |
| Apply по кнопке/approval | `input message: 'Apply infrastructure?', ok: 'Yes'` |
| Безопасность и изоляция | Отдельные ключи состояния (dev/stage/prod), отдельные SSH-ключи, отдельные порты MiniStack |
| Использование переменных | `PROJECT_PATH`, `TOFU_RC`, `MINIO_*` в `.env` и Jenkinsfile |
## Архитектура
- **Jenkins** — CI/CD сервер в Docker контейнере
- **OpenTofu** — управление инфраструктурой (форк Terraform)
- **MinIO** — S3-совместимое хранилище для tfstate
- **MiniStack** — эмуляция AWS для тестирования
## Структура
## Jenkinsfile Pipeline
| Stage | Действие | Условие |
|-------|----------|---------|
| **Start MiniStack & MinIO** | Запуск контейнеров + копирование файлов в tofu | `branch 'dev'` |
| **Generate SSH Keys** | Генерация ключей для dev | Всегда |
| **OpenTofu Init** | Инициализация бэкенда и модулей | Всегда |
| **OpenTofu Plan** | Создание плана изменений | Всегда |
| **OpenTofu Apply** | Применение изменений с подтверждением | `branch 'main'` + `input` |
### Триггеры
- Автоматический запуск при push в ветку `dev` (Poll SCM: `H/2 * * * *`)
- Ручной запуск через "Build Now"
## Запуск Jenkins
```bash
# 1. Собрать и запустить Jenkins
cd Task2Advanced
docker compose up -d --build
# 2. Получить пароль администратора
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
# 3. Открыть Jenkins в браузере
http://localhost:8080
# 4. Создать Pipeline с именем OpenTofu-CICD и вставить Jenkinsfile
```
## Удалённое состояние (MinIO)
* Бэкенд настройка (envs/dev/backend.tf) - [backend.tf](../Task1Advanced/envs/dev/backend.tf)
* Бэкенд настройка (envs/stage/backend.tf) - [backend.tf](../Task1Advanced/envs/stage/backend.tf)
* Бэкенд настройка (envs/prod/backend.tf) - [backend.tf](../Task1Advanced/envs/prod/backend.tf)
## Ключи состояния:
* dev/terraform.tfstate
* stage/terraform.tfstate
* prod/terraform.tfstate
## Проверка состояния:
```bash
docker exec -it mc mc ls local/tf-state/
```
## Переменные окружения
| Переменная | Описание | Значение |
|------------|----------|----------|
| PROJECT_PATH | Путь к Task1Advanced | /workspace |
| TOFU_RC | Путь к .tofurc | /workspace/.tofurc |
| MINIO_ENDPOINT | MinIO URL | http://minio:9000 |
| MINIO_ACCESS_KEY | MinIO access | minioadmin |
| MINIO_SECRET_KEY | MinIO secret | minioadmin |
## Альтернативные CI/CD
### GitLab CI (.gitlab-ci.yml)
    Этапы: validate → plan → apply → destroy
    Apply только для main ветки с ручным подтверждением
### GitHub Actions (.github/workflows/tofu.yml)
    Триггеры: push в main/develop, pull request, workflow_dispatch
    Ручной выбор окружения (dev/stage/prod) и действия (plan/apply/destroy)
## Проверка работы пайплайна
```bash
# 1. Проверить, что Jenkins работает
docker ps | grep jenkins
# 2. Проверить логи Jenkins
docker logs -f jenkins
# 3. Проверить, что Task1Advanced скопирован
docker exec jenkins ls -la /workspace/
# Должны быть: envs/, modules/, Makefile, docker-compose.yml, .tofurc
# 4. Запустить вручную через Jenkins UI
# http://localhost:8080 → OpenTofu-CICD → Build Now
```
## Особенности
* Jenkins собирается с docker, docker-compose, make и необходимыми плагинами
* Файлы Task1Advanced копируются в образ Jenkins при сборке (монтирование не требуется)
* Используется .tofurc для зеркала провайдеров (Yandex Cloud Mirror)
* Пайплайн поддерживает изоляцию окружений через when { branch 'dev' } и when { branch 'main' }
## Полный цикл CI/CD
* Push в dev → Poll SCM (каждые 2 мин) → Jenkins:
1. Start MiniStack & MinIO
2. Generate SSH Keys
3. tofu init
4. tofu plan
5. Ожидание apply (только для main)
* Push в main → Poll SCM → Jenkins:
1. Start MiniStack & MinIO
2. Generate SSH Keys
3. tofu init
4. tofu plan
5. tofu apply (с ручным подтверждением)
