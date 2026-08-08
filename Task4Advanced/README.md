# Моделирование домена и интеграций
### Bounded Contexts
```mermaid
graph TD
    subgraph "КОМПАНИЯ: Будущее 2.0"
        
        subgraph "КЛИНИЧЕСКИЙ ДОМЕН"
            subgraph "Управление пациентами"
                C1["BC: Управление пациентами<br>Агрегат: Patient<br>События: PatientRegistered, PatientUpdated"]
                C2["BC: Управление записями<br>Агрегат: Appointment<br>События: AppointmentScheduled, AppointmentCancelled, AppointmentCompleted"]
            end
            subgraph "Диагностика"
                C3["BC: Медицинская карта<br>Агрегат: MedicalRecord<br>События: MedicalRecordCreated, DiagnosisAdded, DiagnosisCreated"]
                C4["BC: Исследования<br>Агрегат: StudyResult<br>События: StudyResultAvailable, StudyResultConfirmed"]
            end
            subgraph "Лечение"
                C5["BC: План лечения<br>Агрегат: TreatmentPlan<br>События: TreatmentPlanStarted, TreatmentStepCompleted"]
                C6["BC: Рецепты<br>Агрегат: Prescription<br>События: PrescriptionIssued, PrescriptionFulfilled"]
            end
        end
        
        subgraph "ФИНТЕХ ДОМЕН"
            subgraph "Клиентский банкинг"
                C7["BC: Управление счетами<br>Агрегат: Account<br>События: AccountCreated, BalanceChanged"]
                C8["BC: Транзакции<br>Агрегат: Transaction<br>События: TransactionProcessed, TransactionFailed"]
            end
            subgraph "Кредитование"
                C9["BC: Заявки<br>Агрегат: LoanApplication<br>События: LoanApplicationSubmitted, LoanApplicationApproved, LoanApplicationRejected"]
                C10["BC: Договоры<br>Агрегат: LoanAgreement<br>События: LoanAgreementSigned, LoanAgreementTerminated"]
            end
        end
        
        subgraph "DATA PLATFORM"
            subgraph "Data Mesh"
                C11["BC: Витрины данных<br>Агрегат: DataProduct<br>События: DataProductPublished, SchemaChanged"]
                C12["BC: Каталог схем<br>Агрегат: Schema<br>События: SchemaRegistered, SchemaUpdated"]
            end
            subgraph "Аналитика"
                C13["BC: Отчёты<br>Агрегат: Report<br>События: ReportScheduled, ReportGenerated"]
                C14["BC: Метрики<br>Агрегат: Metric<br>События: MetricCalculated, MetricUpdated"]
            end
        end
        
        subgraph "ИНТЕГРАЦИОННЫЙ ДОМЕН"
            C15["BC: API Gateway<br>Агрегат: ApiRoute<br>События: RouteRegistered, RouteUpdated"]
            C16["BC: Легаси Мост<br>Агрегат: LegacyAdapter<br>События: DataMigrated, LegacyEventProcessed"]
        end
        
        subgraph "IoT ДОМЕН"
            C17["BC: Управление устройствами<br>Агрегат: Device<br>События: DeviceRegistered, DeviceStatusChanged"]
            C18["BC: Телеметрия<br>Агрегат: Telemetry<br>События: TelemetryReceived, AlertTriggered"]
        end
    end

    %% ===== МЕЖДОМЕННЫЕ СВЯЗИ =====
    C1 -->|"PatientRegistered"| C11
    C3 -->|"DiagnosisCreated"| C11
    C7 -->|"AccountCreated"| C11
    C9 -->|"LoanApplicationSubmitted"| C11
    C4 -->|"StudyResultConfirmed"| C11
    C6 -->|"PrescriptionFulfilled"| C13
    C8 -->|"TransactionProcessed"| C13
    C18 -->|"AlertTriggered"| C13
    
    classDef clinical fill:#E8F5E9,stroke:#2E7D32,stroke-width:2px
    classDef fintech fill:#E3F2FD,stroke:#1565C0,stroke-width:2px
    classDef data fill:#F3E5F5,stroke:#6A1B9A,stroke-width:2px
    classDef integration fill:#FFF3E0,stroke:#E65100,stroke-width:2px
    classDef iot fill:#FBE9E7,stroke:#BF360C,stroke-width:2px
    
    class C1,C2,C3,C4,C5,C6 clinical
    class C7,C8,C9,C10 fintech
    class C11,C12,C13,C14 data
    class C15,C16 integration
    class C17,C18 iot
```
### Event Storming Диаграмма
```mermaid
graph LR
    subgraph "Клинический домен (Источники)"
        E1["PatientRegistered"]
        E2["AppointmentScheduled"]
        E3["DiagnosisCreated"]
        E4["StudyResultAvailable"]
        E5["PrescriptionIssued"]
    end
    
    subgraph "Финтех домен (Источники)"
        E6["AccountCreated"]
        E7["TransactionProcessed"]
        E8["LoanApplicationSubmitted"]
        E9["LoanAgreementSigned"]
    end
    
    subgraph "IoT домен (Источники)"
        E10["DeviceRegistered"]
        E11["TelemetryReceived"]
        E12["AlertTriggered"]
    end
    
    subgraph "Data Platform (Подписчики)"
        E13["DataProductPublished"]
        E14["MetricCalculated"]
        E15["ReportGenerated"]
    end
    
    subgraph "AI Сервис (Подписчик)"
        E16["AIRecommendationGenerated"]
    end
    
    %% События от клинического домена
    E1 -->|"Обогащает"| E13
    E3 -->|"Анализирует"| E16
    E3 -->|"Обогащает"| E13
    E4 -->|"Подтверждает"| E3
    E5 -->|"Инициирует"| E8
    
    %% События от финтех домена
    E6 -->|"Обогащает"| E13
    E7 -->|"Обогащает"| E14
    E8 -->|"Обогащает"| E13
    E9 -->|"Инициирует"| E8
    
    %% События от IoT домена
    E10 -->|"Обогащает"| E13
    E11 -->|"Анализирует"| E16
    E12 -->|"Инициирует"| E15
    
    %% Обратная связь
    E16 -->|"Рекомендует лечение"| E3
    E14 -->|"Обновляет KPI"| E15
    
    classDef source fill:#4CAF50,color:#fff,stroke:#388E3C,stroke-width:2px
    classDef subscriber fill:#2196F3,color:#fff,stroke:#1565C0,stroke-width:2px
    classDef event fill:#FFC107,color:#000,stroke:#F57F17,stroke-width:2px
    
    class E1,E2,E3,E4,E5,E6,E7,E8,E9,E10,E11,E12 source
    class E13,E14,E15,E16 subscriber
```
### Агрегаты - [aggreagates.md](../Task3Advanced/aggreagates.md)
### Собитыия - [events.md](events.md)
### Обоснования - [justification.md](justification.md)