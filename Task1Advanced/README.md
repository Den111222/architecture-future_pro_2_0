# Terraform VM Module - Универсальный модуль виртуальных машин
## Описание модуля
Модуль `vm_module` предназначен для создания виртуальных машин с настраиваемыми параметрами: CPU, RAM, дисковое пространство, сетевые настройки и SSH-ключи. Модуль поддерживает создание дополнительных дисков для хранения данных.
## Параметры модуля
| Параметр                                 | Описание | Тип | Обязательный | Значение по умолчанию |
|------------------------------------------|----------|-----|--------------|----------------------|
| vm_name                                  | Имя виртуальной машины | string | Да | - |
| instance_type(эквивалентно cores+memory) | Тип EC2 инстанса | string | Нет | t2.micro |
| image_id                                 | ID AMI образа | string | Да | - |
| subnet_id                                | ID подсети | string | Да | - |
| public_ssh_key_path                      | Путь к публичному SSH-ключу | string | Нет | /root/.ssh/id_rsa.pub |
| zone                                     | Зона доступности | string | Нет | us-east-1a |
| http_port                                | HTTP порт для security group | number | Нет | 80 |
| additional_disk_size                     | Размер дополнительного диска в ГБ (0 = без диска) | number | Нет | 0 |
| environment                              | Имя окружения (dev/stage/prod) | string | Нет | dev |
| user_data                                | Скрипт для инициализации EC2 | string | Нет | "" |
| tags                                     | Дополнительные теги | map(string) | Нет | {} |
## Выходные данные
| Выходной параметр | Описание |
|-------------------|----------|
| vm_id | ID созданной VM |
| vm_name | Имя созданной VM |
| vm_ip_address | Публичный IP-адрес |
| vm_private_ip | Внутренний IP-адрес |
| vm_public_dns | Публичный DNS |
| additional_disk_id | ID дополнительного диска (если создан) |
| security_group_id | ID Security Group |
## Конфигурация окружений

**Все окружения используют **AWS (MiniStack)** с разными портами и параметрами.**

### Dev окружение (Разработка) - [dev](envs/dev)
| Параметр | Значение |
|----------|----------|
| Instance Type | t2.micro |
| Additional Disk | 10 ГБ |
| Zone | us-east-1a |
| MiniStack Port | 4566 |
| Цель | Тестирование новых функций, разработка |
### Stage окружение (Тестирование) - [stage](envs/stage)
| Параметр | Значение |
|----------|----------|
| Instance Type | t3.medium |
| Additional Disk | 50 ГБ |
| Zone | us-east-1b |
| MiniStack Port | 4567 |
| Цель | Интеграционное тестирование, UAT |
### Prod окружение (Продакшен) - [prod](envs/prod)
| Параметр | Значение |
|----------|----------|
| Instance Type | t3.large |
| Additional Disk | 100 ГБ |
| Zone | us-east-1c |
| MiniStack Port | 4568 |
| Цель | Боевая среда, высокая производительность |
## Запуск для разных окружений
### Предварительные требования
1. Установленный **Docker** и **Docker Compose**
2. Сгенерированные SSH-ключи для каждого окружения
```bash
make ssh &&
make ssh-check &&
make ssh-stage &&
make ssh-stage-check &&
make ssh-prod &&
make ssh-prod-check
```
### Инструкция по запуску
#### Запуск контейнеров
```bash
cd Task1Advanced
make up
```
#### Приведение файлов к единому стандарту 
```bash
make fmt
```
#### 1. Dev окружение
* Инициализация
```bash
make init
```
* План
```bash
make plan
```
* Применить
```bash
make apply
```
* Проверить состояние
```bash
make state-list
```
* Получить детальную информацию
```bash
make detail
```
* Удалить
```bash
make destroy
```
#### 2. Stage окружение
```bash
make stage-init &&
make stage-plan &&
make stage-apply &&
make stage-state-list &&
make stage-detail &&
make stage-destroy
```
#### 3. Prod окружение
```bash
make prod-init &&
make prod-plan &&
make prod-apply &&
make prod-state-list &&
make prod-detail &&
make prod-destroy
```
### Удалить контейнеры
```bash
make down
```
## Безопасность
* **SSH-ключи**: Используются отдельные ключи для каждого окружения
* **VPC и подсети**: Создаются через модуль network с параметрами vpc_cidr и subnet_cidr. Для каждого окружения используется своя подсеть
* **NAT**: не используется — доступ в интернет обеспечивается через MiniStack
* **Security Group**: Правила доступа (SSH, HTTP) настраиваются в модуле через `aws_security_group`.
* **MiniStack изоляция**: Каждое окружение использует свой экземпляр MiniStack на отдельном порту, что обеспечивает полную изоляцию ресурсов.
## Устранение неполадок
### Ошибка доступа по SSH
* Создайте SSH-ключ: `make ssh` (для dev)
* Проверьте путь к ключу в `terraform.tfvars`: `public_ssh_key_path = "/root/.ssh/id_rsa.pub"`
* Убедитесь, что файл ключа существует внутри контейнера:
```bash
docker exec -it tofu cat /root/.ssh/id_rsa.pub
```
### Ошибка "disk size too small"
* Увеличьте additional_disk_size в envs/*/main.tf
* Для dev: additional_disk_size = 10
* Для stage: additional_disk_size = 50
* Для prod: additional_disk_size = 100
### MiniStack не запускается
* Проверьте, что порты 4566, 4567, 4568, 9000, 9001 свободны:
```bash
sudo lsof -i :4566
```
### Перезапустите стенд:
```bash
make down && make up
```
### Посмотрите логи:
### Ошибка "Provider registry host"
* Проверьте, что файл .tofurc существует и настроен правильно
* Проверьте, что он смонтирован в контейнер:
```bash
docker exec -it tofu cat /root/.tofurc
```
### Ошибка "connection refused" при подключении к MiniStack
* Убедитесь, что MiniStack полностью загрузился (подождите 10-15 секунд)
* Проверьте логи: docker logs ministack-dev
* Перезапустите конкретный MiniStack:
```bash
docker restart ministack-dev
```