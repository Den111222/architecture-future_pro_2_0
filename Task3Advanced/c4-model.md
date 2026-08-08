# Целевая архитектура «Будущее 2.0» (3-летний горизонт)
## Определение доменов и границы контекстов
```mermaid
graph TD
    subgraph "КОМПАНИЯ: Будущее 2.0"
        
        subgraph "ДОМЕН 1: Клинический"
            subgraph "ПОДДОМЕН 1.1: Управление пациентами"
                C1["КОНТЕКСТ: Управление пациентами<br>Агрегат: Patient<br>События: PatientRegistered, PatientUpdated"]
                C2["КОНТЕКСТ: Управление записями<br>Агрегат: Appointment<br>События: AppointmentScheduled, AppointmentCancelled, AppointmentCompleted"]
            end
            subgraph "ПОДДОМЕН 1.2: Диагностика"
                C3["КОНТЕКСТ: Медицинская карта<br>Агрегат: MedicalRecord<br>События: MedicalRecordCreated, DiagnosisAdded, DiagnosisCreated"]
                C4["КОНТЕКСТ: Исследования<br>Агрегат: StudyResult<br>События: StudyResultAvailable, StudyResultConfirmed"]
            end
            subgraph "ПОДДОМЕН 1.3: Лечение"
                C5["КОНТЕКСТ: План лечения<br>Агрегат: TreatmentPlan<br>События: TreatmentPlanStarted, TreatmentStepCompleted"]
                C6["КОНТЕКСТ: Рецепты<br>Агрегат: Prescription<br>События: PrescriptionIssued, PrescriptionFulfilled"]
            end
        end
        
        subgraph "ДОМЕН 2: Финтех"
            subgraph "ПОДДОМЕН 2.1: Клиентский банкинг"
                C7["КОНТЕКСТ: Управление счетами<br>Агрегат: Account<br>События: AccountCreated, BalanceChanged"]
                C8["КОНТЕКСТ: Транзакции<br>Агрегат: Transaction<br>События: TransactionProcessed, TransactionFailed"]
            end
            subgraph "ПОДДОМЕН 2.2: Кредитование"
                C9["КОНТЕКСТ: Заявки<br>Агрегат: LoanApplication<br>События: LoanApplicationSubmitted, LoanApplicationApproved, LoanApplicationRejected"]
                C10["КОНТЕКСТ: Договоры<br>Агрегат: LoanAgreement<br>События: LoanAgreementSigned, LoanAgreementTerminated"]
            end
        end
        
        subgraph "ДОМЕН 3: Data Platform"
            subgraph "ПОДДОМЕН 3.1: Data Mesh"
                C11["КОНТЕКСТ: Витрины данных<br>Агрегат: DataProduct<br>События: DataProductPublished, SchemaChanged"]
                C12["КОНТЕКСТ: Каталог схем<br>Агрегат: Schema<br>События: SchemaRegistered, SchemaUpdated"]
            end
            subgraph "ПОДДОМЕН 3.2: Аналитика"
                C13["КОНТЕКСТ: Отчёты<br>Агрегат: Report<br>События: ReportScheduled, ReportGenerated"]
                C14["КОНТЕКСТ: Метрики<br>Агрегат: Metric<br>События: MetricCalculated, MetricUpdated"]
            end
        end
        
        subgraph "ДОМЕН 4: Интеграционный"
            subgraph "ПОДДОМЕН 4.1: API Gateway"
                C15["КОНТЕКСТ: API Gateway<br>Агрегат: ApiRoute<br>События: RouteRegistered, RouteUpdated"]
            end
            subgraph "ПОДДОМЕН 4.2: Легаси Мост"
                C16["КОНТЕКСТ: Легаси Мост<br>Агрегат: LegacyAdapter<br>События: DataMigrated, LegacyEventProcessed"]
            end
        end
        
        subgraph "ДОМЕН 5: IoT"
            subgraph "ПОДДОМЕН 5.1: Управление устройствами"
                C17["КОНТЕКСТ: Управление устройствами<br>Агрегат: Device<br>События: DeviceRegistered, DeviceStatusChanged"]
            end
            subgraph "ПОДДОМЕН 5.2: Телеметрия"
                C18["КОНТЕКСТ: Телеметрия<br>Агрегат: Telemetry<br>События: TelemetryReceived, AlertTriggered"]
            end
        end
    end

    %% ===== СВЯЗИ МЕЖДУ КОНТЕКСТАМИ =====
    
    %% Клинический домен
    C1 --- C3
    C1 --- C5
    C1 --- C7
    C3 --- C5
    C3 --- C7
    C5 --- C7
    C2 --- C1
    C4 --- C3
    C6 --- C5
    C8 --- C7
    
    %% Финтех домен
    C7 --- C9
    C7 --- C11
    C9 --- C11
    C8 --- C7
    C10 --- C9
    
    %% Data Platform
    C11 --- C13
    C11 --- C14
    C13 --- C14
    C12 --- C11
    
    %% Интеграционный домен
    C15 --- C1
    C15 --- C7
    C15 --- C11
    C16 --- C1
    C16 --- C7
    C16 --- C11
    
    %% IoT домен
    C17 --- C18
    C17 --- C11
    C18 --- C11
    C18 --- C13
    
    %% Междоменные связи (события)
    C1 -->|"PatientRegistered"| C11
    C3 -->|"DiagnosisCreated"| C11
    C4 -->|"StudyResultConfirmed"| C11
    C6 -->|"PrescriptionFulfilled"| C13
    C7 -->|"AccountCreated"| C11
    C8 -->|"TransactionProcessed"| C13
    C9 -->|"LoanApplicationSubmitted"| C11
    C18 -->|"AlertTriggered"| C13
    class C1,C2,C3,C4,C5,C6 clinical
    class C7,C8,C9,C10 fintech
    class C11,C12,C13,C14 data
    class C15,C16 integration
    class C17,C18 iot
```
## Контекстная диаграмма (C4 Level 1)
```mermaid
graph TB
    %% ===== АКТОРЫ (ПОЛЬЗОВАТЕЛИ) =====
    patient[("Пациент")]
    doctor[("Врач")]
    analyst[("Аналитик")]
    finance[("Финансовый менеджер")]
    admin[("Администратор")]

    %% ===== ОСНОВНАЯ СИСТЕМА =====
    subgraph "Будущее 2.0"
        future20[("Цифровая экосистема")]
    end

    %% ===== ВНЕШНИЕ СИСТЕМЫ =====
    subgraph "Внешние системы"
        pharma[("Фармацевтические компании")]
        medtech[("Производители медоборудования")]
        banks[("Банки-партнёры")]
        labs[("Лаборатории")]
        payment_systems[("Платёжные системы")]
    end

    %% ===== СВЯЗИ =====
    patient -->|"Получает медицинские услуги"| future20
    doctor -->|"Работает с пациентами"| future20
    analyst -->|"Анализирует бизнес-данные"| future20
    finance -->|"Управляет финансами"| future20
    admin -->|"Настраивает систему"| future20

    future20 -->|"Синхронный REST: заказ препаратов"| pharma
    future20 -->|"Асинхронный MQTT: мониторинг оборудования"| medtech
    future20 -->|"Синхронный REST: финансовые операции"| banks
    future20 -->|"Синхронный REST: диагностические исследования"| labs
    future20 -->|"Асинхронный: платежи"| payment_systems

    %% ===== СТИЛИЗАЦИЯ =====
    classDef person fill:#08427B,color:#fff,stroke:#052E56,stroke-width:2px
    classDef system fill:#1168BD,color:#fff,stroke:#0B4A87,stroke-width:2px
    classDef external fill:#6C47B0,color:#fff,stroke:#4A2F7A,stroke-width:2px

    class patient,doctor,analyst,finance,admin person
    class future20 system
    class pharma,medtech,banks,labs,payment_systems external
```
## Контейнерная диаграмма (C4 Level 2)
```mermaid
graph TB
    %% ===== СТИЛИ =====
    classDef person fill:#08427B,color:#fff,stroke:#052E56,stroke-width:2px
    classDef container fill:#1168BD,color:#fff,stroke:#0B4A87,stroke-width:2px
    classDef db fill:#7F8C8D,color:#fff,stroke:#5A6A72,stroke-width:2px
    classDef queue fill:#F39C12,color:#fff,stroke:#C87F0A,stroke-width:2px
    classDef external fill:#6C47B0,color:#fff,stroke:#4A2F7A,stroke-width:2px

    %% ===== АКТОРЫ =====
    patient[("Пациент")]:::person
    doctor[("Врач")]:::person
    analyst[("Аналитик")]:::person

    %% ===== КЛИНИЧЕСКИЙ ДОМЕН =====
    subgraph "Клинический домен"
        emr["EMR System<br>React/TypeScript"]:::container
        ai["AI Diagnostic Service<br>Python/TensorFlow"]:::container
        clinical_db[("Clinical Data Warehouse<br>PostgreSQL")]:::db
        lab["Lab Integration<br>Java/Spring"]:::container
    end

    %% ===== ФИНТЕХ ДОМЕН =====
    subgraph "Финтех домен"
        banking["Core Banking<br>Golang"]:::container
        ledger["Ledger Service<br>Java/Event Sourcing"]:::container
        credit["Credit Engine<br>Python"]:::container
        payment["Payment Gateway<br>Golang"]:::container
    end

    %% ===== DATA PLATFORM =====
    subgraph "Data Platform"
        kafka["Kafka<br>:9092"]:::queue
        flink["Flink<br>Stream Processor"]:::container
        mesh["Data Mesh<br>OpenTofu/dbt"]:::container
        bi["Self-Service BI<br>Power BI/Superset"]:::container
        catalog["Data Catalog<br>Apache Atlas"]:::container
    end

    %% ===== ИНТЕГРАЦИОННЫЙ ДОМЕН =====
    subgraph "Интеграционный домен"
        gateway["API Gateway<br>Kong"]:::container
        camel["Legacy Bridge<br>Apache Camel"]:::container
    end

    %% ===== IoT ДОМЕН =====
    subgraph "IoT домен"
        iot_gateway["IoT Gateway<br>MQTT/HTTP"]:::container
        device_manager["Device Manager<br>Golang"]:::container
        telemetry_processor["Telemetry Processor<br>Python"]:::container
    end

    %% ===== ВНЕШНИЕ СИСТЕМЫ =====
    pharma["Фарм. компании"]:::external
    medtech["Производители"]:::external
    banks["Банки-партнёры"]:::external
    labs["Лаборатории"]:::external

    %% ===== СВЯЗИ =====
    patient -->|"Записывается"| emr
    doctor -->|"Ведёт приём"| emr
    doctor -->|"Запрашивает диагностику"| ai
    analyst -->|"Использует"| bi

    %% API Gateway
    gateway --> emr
    gateway --> banking
    gateway --> lab
    gateway --> device_manager

    %% Клинический домен -> Внешние
    lab -->|"Отправляет запросы"| labs
    emr -->|"Заказывает препараты"| pharma

    %% IoT домен -> Внешние
    iot_gateway -->|"Собирает телеметрию"| medtech
    telemetry_processor -->|"Обрабатывает данные"| medtech

    %% Клинический домен -> События
    emr -->|"Публикует события"| kafka
    ai -->|"Публикует диагнозы"| kafka
    lab -->|"Публикует результаты"| kafka

    %% Финтех домен -> События
    banking -->|"Публикует транзакции"| kafka
    credit -->|"Публикует решения"| kafka
    payment --> banks

    %% IoT домен -> События
    iot_gateway -->|"Публикует телеметрию"| kafka
    device_manager -->|"Публикует события устройств"| kafka

    %% События -> Обработка
    kafka --> flink
    flink --> mesh
    mesh --> bi
    mesh --> catalog

    %% Clinical DWH
    emr --> clinical_db
    banking --> ledger
    clinical_db -.->|"CDC"| mesh

    %% Legacy Bridge
    camel --> kafka

    %% ===== СТИЛИЗАЦИЯ =====
    classDef person fill:#08427B,color:#fff,stroke:#052E56,stroke-width:2px
    classDef container fill:#1168BD,color:#fff,stroke:#0B4A87,stroke-width:2px
    classDef db fill:#7F8C8D,color:#fff,stroke:#5A6A72,stroke-width:2px
    classDef queue fill:#F39C12,color:#fff,stroke:#C87F0A,stroke-width:2px
    classDef external fill:#6C47B0,color:#fff,stroke:#4A2F7A,stroke-width:2px
```
## Компонентная диаграмма (C4 Level 3)
```mermaid
graph TB
    %% ===== СТИЛИ =====
    classDef component fill:#1168BD,color:#fff,stroke:#0B4A87,stroke-width:2px
    classDef domain fill:#FFD700,color:#000,stroke:#D4A800,stroke-width:2px
    classDef event fill:#F39C12,color:#fff,stroke:#C87F0A,stroke-width:2px
    classDef stream fill:#2ECC71,color:#fff,stroke:#1EA85A,stroke-width:2px
    classDef product fill:#9B59B6,color:#fff,stroke:#7D3C98,stroke-width:2px
    classDef interface fill:#E74C3C,color:#fff,stroke:#A93226,stroke-width:2px,stroke-dasharray: 5 5
    classDef external fill:#6C47B0,color:#fff,stroke:#4A2F7A,stroke-width:2px
    classDef db fill:#7F8C8D,color:#fff,stroke:#5A6A72,stroke-width:2px

    %% ============================================
    %% 1. EMR SYSTEM
    %% ============================================
    subgraph "EMR System (React/TypeScript)"
        PatientRegistry["Patient Registry<br>Управление пациентами<br>Агрегат: Patient"]:::component
        AppointmentService["Appointment Service<br>Управление записями<br>Агрегат: Appointment"]:::component
        MedicalRecord["Medical Record<br>Ведение истории болезни<br>Агрегат: MedicalRecord"]:::component
        PrescriptionService["Prescription Service<br>Выписка рецептов<br>Агрегат: Prescription"]:::component
    end

    %% ============================================
    %% 2. AI DIAGNOSTIC SERVICE
    %% ============================================
    subgraph "AI Diagnostic Service (Python/TensorFlow)"
        AIPredictor["AI Predictor<br>Обучение модели"]:::component
        AIAnalyzer["AI Analyzer<br>Анализ изображений"]:::component
        AIRecommender["AI Recommender<br>Рекомендации лечения"]:::component
    end

    %% ============================================
    %% 3. CORE BANKING
    %% ============================================
    subgraph "Core Banking (Golang)"
        AccountService["Account Service<br>Управление счетами<br>Агрегат: Account"]:::component
        TransactionService["Transaction Service<br>Обработка транзакций<br>Агрегат: Transaction"]:::component
        LoanService["Loan Service<br>Кредитные продукты<br>Агрегат: LoanApplication"]:::component
        RiskEngine["Risk Engine<br>Скоринг и риски"]:::component
    end

    %% ============================================
    %% 4. LEDGER
    %% ============================================
    subgraph "Ledger Service (Java/Event Sourcing)"
        EventStore["Event Store<br>Хранилище событий"]:::component
        ProjectionEngine["Projection Engine<br>Построение проекций"]:::component
        BalanceCalculator["Balance Calculator<br>Расчёт баланса"]:::component
    end

    %% ============================================
    %% 5. PAYMENT GATEWAY
    %% ============================================
    subgraph "Payment Gateway (Golang)"
        PaymentProcessor["Payment Processor<br>Обработка платежей"]:::component
        RefundService["Refund Service<br>Возвраты"]:::component
        ReconciliationService["Reconciliation Service<br>Сверка транзакций"]:::component
    end

    %% ============================================
    %% 6. LAB INTEGRATION
    %% ============================================
    subgraph "Lab Integration (Java/Spring)"
        OrderManager["Order Manager<br>Управление заказами"]:::component
        ResultHandler["Result Handler<br>Обработка результатов"]:::component
        ReportGenerator["Report Generator<br>Генерация отчётов"]:::component
    end

    %% ============================================
    %% 7. IoT GATEWAY
    %% ============================================
    subgraph "IoT Gateway (MQTT/HTTP)"
        DeviceManager["Device Manager<br>Управление устройствами<br>Агрегат: Device"]:::component
        TelemetryCollector["Telemetry Collector<br>Сбор телеметрии"]:::component
        AlertEngine["Alert Engine<br>Оповещения"]:::component
    end

    %% ============================================
    %% 8. API GATEWAY
    %% ============================================
    subgraph "API Gateway (Kong)"
        AuthMiddleware["Auth Middleware<br>JWT/Аутентификация"]:::component
        RateLimiter["Rate Limiter<br>Лимит запросов"]:::component
        Router["Router<br>Маршрутизация<br>Агрегат: ApiRoute"]:::component
        Cache["Cache<br>Кэширование"]:::component
    end

    %% ============================================
    %% 9. KAFKA EVENT BUS
    %% ============================================
    subgraph "Kafka Event Bus"
        PatientEvents["Patient Events Topic<br>PatientRegistered, PatientUpdated"]:::event
        DiagnosisEvents["Diagnosis Events Topic<br>DiagnosisCreated, AIAnalysisComplete"]:::event
        FinanceEvents["Finance Events Topic<br>AccountCreated, TransactionProcessed"]:::event
        DeviceEvents["Device Events Topic<br>DeviceRegistered, TelemetryReceived, AlertTriggered"]:::event
        LegacyEvents["Legacy Events Topic<br>DataMigrated, LegacyEventProcessed"]:::event
    end

    %% ============================================
    %% 10. STREAM PROCESSOR (FLINK)
    %% ============================================
    subgraph "Stream Processor (Apache Flink)"
        PatientEnrichment["Patient Enrichment<br>Обогащение данных пациентов"]:::stream
        RiskCalculator["Risk Calculator<br>Расчёт кредитного риска"]:::stream
        Aggregator["Aggregator<br>Агрегация метрик"]:::stream
        AnomalyDetector["Anomaly Detector<br>Обнаружение аномалий"]:::stream
    end

    %% ============================================
    %% 11. DATA MESH
    %% ============================================
    subgraph "Data Mesh (OpenTofu + dbt)"
        ClinicalProduct["Clinical Data Product<br>Витрина: пациенты, диагнозы"]:::product
        FinanceProduct["Finance Data Product<br>Витрина: транзакции, кредиты"]:::product
        AnalyticsProduct["Analytics Data Product<br>Витрина: KPI, метрики"]:::product
        OperationalProduct["Operational Data Product<br>Витрина: оборудование, IoT"]:::product
    end

    %% ============================================
    %% 12. DATA CATALOG
    %% ============================================
    subgraph "Data Catalog (Apache Atlas)"
        SchemaRegistry["Schema Registry<br>Реестр схем<br>Агрегат: Schema"]:::component
        DataLineage["Data Lineage<br>Линия данных"]:::component
        QualityMonitor["Quality Monitor<br>Мониторинг качества"]:::component
    end

    %% ============================================
    %% 13. SELF-SERVICE BI
    %% ============================================
    subgraph "Self-Service BI (Power BI/Superset)"
        DashboardEngine["Dashboard Engine<br>Дашборды"]:::component
        ReportGeneratorBI["Report Generator<br>Генерация отчётов<br>Агрегат: Report"]:::component
        DataExplorer["Data Explorer<br>Исследование данных"]:::component
    end

    %% ============================================
    %% 14. LEGACY BRIDGE
    %% ============================================
    subgraph "Legacy Bridge (Apache Camel)"
        SQL2008Adapter["SQL Server 2008 Adapter<br>Миграция данных<br>Агрегат: LegacyAdapter"]:::component
        PowerBuilderAdapter["PowerBuilder Adapter<br>Интеграция UI"]:::component
        ESBAdapter["ESB Adapter<br>Интеграция шины"]:::component
    end

    %% ============================================
    %% 15. БАЗЫ ДАННЫХ
    %% ============================================
    clinical_db[("Clinical Data Warehouse<br>PostgreSQL")]:::db
    ledger_db[("Ledger<br>Event Store")]:::db

    %% ============================================
    %% 16. ВНЕШНИЕ СИСТЕМЫ
    %% ============================================
    subgraph "Внешние системы"
        pharma[("Фармацевтические<br>компании")]:::external
        medtech[("Производители<br>оборудования")]:::external
        banks[("Банки-партнёры")]:::external
        labs[("Лаборатории")]:::external
    end

    %% ============================================
    %% СВЯЗИ: EMR -> KAFKA
    %% ============================================
    PatientRegistry -->|"PatientRegistered"| PatientEvents
    AppointmentService -->|"AppointmentScheduled"| PatientEvents
    MedicalRecord -->|"DiagnosisCreated"| DiagnosisEvents
    PrescriptionService -->|"PrescriptionIssued"| DiagnosisEvents

    %% ============================================
    %% СВЯЗИ: AI -> KAFKA
    %% ============================================
    AIAnalyzer -->|"AIAnalysisComplete"| DiagnosisEvents

    %% ============================================
    %% СВЯЗИ: CORE BANKING -> KAFKA
    %% ============================================
    AccountService -->|"AccountCreated"| FinanceEvents
    TransactionService -->|"TransactionProcessed"| FinanceEvents
    LoanService -->|"LoanApplicationSubmitted"| FinanceEvents

    %% ============================================
    %% СВЯЗИ: LAB -> KAFKA
    %% ============================================
    ResultHandler -->|"StudyResultAvailable"| DiagnosisEvents

    %% ============================================
    %% СВЯЗИ: IOT -> KAFKA
    %% ============================================
    DeviceManager -->|"DeviceRegistered"| DeviceEvents
    TelemetryCollector -->|"TelemetryReceived"| DeviceEvents
    AlertEngine -->|"AlertTriggered"| DeviceEvents

    %% ============================================
    %% СВЯЗИ: LEGACY BRIDGE -> KAFKA
    %% ============================================
    SQL2008Adapter -->|"DataMigrated"| LegacyEvents
    ESBAdapter -->|"LegacyEventProcessed"| LegacyEvents

    %% ============================================
    %% СВЯЗИ: KAFKA -> STREAM PROCESSOR
    %% ============================================
    PatientEvents --> PatientEnrichment
    DiagnosisEvents --> RiskCalculator
    FinanceEvents --> Aggregator
    DeviceEvents --> AnomalyDetector
    LegacyEvents --> Aggregator

    %% ============================================
    %% СВЯЗИ: STREAM PROCESSOR -> DATA MESH
    %% ============================================
    PatientEnrichment --> ClinicalProduct
    RiskCalculator --> FinanceProduct
    Aggregator --> AnalyticsProduct
    AnomalyDetector --> OperationalProduct

    %% ============================================
    %% СВЯЗИ: DATA MESH -> CATALOG
    %% ============================================
    ClinicalProduct -.-> SchemaRegistry
    FinanceProduct -.-> SchemaRegistry
    AnalyticsProduct -.-> SchemaRegistry

    %% ============================================
    %% СВЯЗИ: DATA MESH -> BI
    %% ============================================
    ClinicalProduct --> DashboardEngine
    FinanceProduct --> ReportGeneratorBI
    AnalyticsProduct --> DataExplorer
    OperationalProduct --> DashboardEngine

    %% ============================================
    %% СВЯЗИ: API GATEWAY -> СЕРВИСЫ
    %% ============================================
    Router --> PatientRegistry
    Router --> AppointmentService
    Router --> MedicalRecord
    Router --> PrescriptionService
    Router --> AccountService
    Router --> TransactionService
    Router --> LoanService
    Router --> OrderManager
    Router --> DeviceManager

    %% ============================================
    %% СВЯЗИ: ВНЕШНИЕ СИСТЕМЫ
    %% ============================================
    OrderManager --> labs
    DeviceManager --> medtech
    TelemetryCollector --> medtech
    PrescriptionService --> pharma
    ReconciliationService --> banks

    %% ============================================
    %% СВЯЗИ: СЕРВИСЫ <-> БД
    %% ============================================
    MedicalRecord --> clinical_db
    AccountService --> ledger_db

    %% ============================================
    %% CDC
    %% ============================================
    clinical_db -.-> PatientEvents
    clinical_db -.-> DiagnosisEvents
    ledger_db -.-> FinanceEvents
```
## Ключевые изменения при масштабировании
### 1. Отказ от легаси
| Легаси система | Замена | Срок |
|----------------|--------|------|
| SQL Server 2008 DWH | Data Mesh (PostgreSQL + dbt) | 12-18 мес |
| PowerBuilder UI | React/TypeScript EMR | 6-12 мес |
| Apache Camel ESB | Apache Kafka (событийная шина) | 12-24 мес |
### 2. Интеграция новых источников данных
| Источник | Способ интеграции | События |
|----------|-------------------|---------|
| Фармацевтические компании | API Gateway + Kafka | MedicationOrdered, StockUpdated |
| Производители оборудования | MQTT + Kafka      | DeviceStatusChanged, MaintenanceRequired |
| Банки-партнёры | Webhooks + Kafka  | PaymentProcessed, CreditApproved |
| Лаборатории | REST + Kafka | StudyRequested, StudyCompleted |
### 3. Появление новых бизнес-направлений
| Направление | Технологии | Взаимодействие |
|-------------|------------|----------------|
| Телемедицина | WebRTC, AI Service | События: VideoConsultationStarted |
| Страхование | Core Banking, Risk Engine | События: InsurancePolicyCreated |
| Цифровая аптека | Prescription Service, Pharma Integration | События: PrescriptionFulfilled |
### 4. Эволюция Data Mesh (3 года)
* Год 1:
* * Пилот: 2 Data Product (Clinical, Finance)
* * Self-Service BI для аналитиков
* * Stream Processing: базовые агрегации
* Год 2:
* * 5 Data Products (добавлены Pharma, Device, Analytics)
* * Data Quality мониторинг
* * Real-time дашборды
* Год 3:
* * 10+ Data Products
* * ML модели на потоковых данных
* * Автоматическая каталогизация
