# Task3Advanced: Целевая архитектура и оценка рисков
## Описание
Архитектурное решение по трансформации IT-ландшафта «Будущее 2.0» на 3-летний горизонт с использованием C4-модели и оценкой рисков.
## Целевая архитектура «Будущее 2.0» (3-летний горизонт) - [c4-model.md](c4-model.md)
## Ключевые архитектурные решения - [aggreagates.md](aggreagates.md)
1. **Событийная архитектура** (Event-Driven)
   * Apache Kafka как центральная шина событий
   * 4 основных топика: Patient, Diagnosis, Finance, Device
2. **Data Mesh**
   * Децентрализованные витрины данных
   * Self-Service BI для бизнес-пользователей
   * 4 Data Products: Clinical, Finance, Analytics, Operational
3. **Микросервисы**
   * 5 доменов: Clinical (включая AI), Fintech, Data Platform, Integration, IoT
   * Каждый домен владеет своими данными
4. **Отказ от легаси**
   * SQL Server 2008 → Data Mesh (PostgreSQL + dbt)
   * PowerBuilder → React/TypeScript
   * Apache Camel → Kafka
## Карта рисков - [risk-matrix.md](risk-matrix.md)
### Критические риски
* Потеря данных при миграции (AR-1)
* Отказ Event Bus (AR-3)
* Нарушение 152-ФЗ (RR-1)
* Несоответствие HIPAA (RR-2)
## План управления рисками - [risk-management.md](risk-management.md)
## Следующие шаги
1. Согласование архитектуры с бизнесом
2. Создание PoC для Kafka + Data Mesh
3. Запуск пилотного проекта в одном домене
4. Найм ключевых специалистов
5. Запуск программы обучения
