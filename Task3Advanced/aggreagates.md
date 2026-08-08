# Агрегаты «Будущее 2.0»
## Клинический домен
### Patient (Управление пациентами)
* **Корень**: Patient
* **Вложенные**: ContactInfo, InsuranceInfo, EmergencyContact
* **Инварианты**: Уникальный SNILS/INN, активный контакт
* **События**: PatientRegistered, PatientUpdated
* **Границы**: Управление жизненным циклом пациента
### Appointment (Управление записями)
* **Корень**: Appointment
* **Вложенные**: Schedule, Doctor, Patient, Status
* **Инварианты**: Нельзя записать двух пациентов на одно время, запись не может быть в прошлом
* **События**: AppointmentScheduled, AppointmentCancelled, AppointmentCompleted
* **Границы**: Управление расписанием приёмов
### MedicalRecord (Медицинская карта)
* **Корень**: MedicalRecord
* **Вложенные**: Diagnosis, Prescription, Procedure, Note
* **Инварианты**: Все записи датированы, цепочка изменений
* **События**: MedicalRecordCreated, DiagnosisAdded, DiagnosisCreated
* **Границы**: Ведение истории болезни
### StudyResult (Результаты исследований)
* **Корень**: StudyResult
* **Вложенные**: StudyType, ResultData, Interpretation, DoctorComment
* **Инварианты**: Результат должен быть подтверждён врачом, не может быть изменён после подтверждения
* **События**: StudyResultAvailable, StudyResultConfirmed
* **Границы**: Управление диагностическими исследованиями
### TreatmentPlan (План лечения)
* **Корень**: TreatmentPlan
* **Вложенные**: TreatmentStep, Medication
* **Инварианты**: План утверждён врачом
* **События**: TreatmentPlanStarted, TreatmentStepCompleted
* **Границы**: Планирование лечения
### Prescription (Рецепт)
* **Корень**: Prescription
* **Вложенные**: Medication, Dosage, Duration, Pharmacy
* **Инварианты**: Рецепт действителен только 30 дней, не может быть выписан без диагноза
* **События**: PrescriptionIssued, PrescriptionFulfilled
* **Границы**: Выписка и выполнение рецептов
## Финтех домен
### Account (Счёт)
* **Корень**: Account
* **Вложенные**: Balance, Transaction
* **Инварианты**: Баланс ≥ 0
* **События**: AccountCreated, BalanceChanged
* **Границы**: Управление банковскими счетами
### Transaction (Транзакция)
* **Корень**: Transaction
* **Вложенные**: Amount, Currency, Status, SourceAccount, DestinationAccount
* **Инварианты**: Сумма > 0, транзакция должна быть верифицирована
* **События**: TransactionProcessed, TransactionFailed
* **Границы**: Обработка финансовых транзакций
### LoanApplication (Кредитная заявка)
* **Корень**: LoanApplication
* **Вложенные**: Applicant, Collateral, PaymentPlan
* **Инварианты**: Сумма ≤ лимит, статус меняется последовательно
* **События**: LoanApplicationSubmitted, LoanApplicationApproved, LoanApplicationRejected
* **Границы**: Управление кредитными заявками
### LoanAgreement (Кредитный договор)
* **Корень**: LoanAgreement
* **Вложенные**: Terms, InterestRate, PaymentSchedule, Signatures
* **Инварианты**: Договор подписан обеими сторонами, сумма соответствует заявке
* **События**: LoanAgreementSigned, LoanAgreementTerminated
* **Границы**: Управление кредитными договорами
## Data Platform
### DataProduct (Витрина данных)
* **Корень**: DataProduct
* **Вложенные**: Schema, Contract, MetricDefinitions
* **Инварианты**: Уникальное имя, версионность
* **События**: DataProductPublished, SchemaChanged
* **Границы**: Управление витринами данных
### Schema (Схема данных)
* **Корень**: Schema
* **Вложенные**: Fields, Types, Constraints, Version
* **Инварианты**: Схема должна быть валидной, обратная совместимость при изменениях
* **События**: SchemaRegistered, SchemaUpdated
* **Границы**: Управление схемами данных
### Report (Отчёт)
* **Корень**: Report
* **Вложенные**: Metrics, Filters, Visualizations, Schedule
* **Инварианты**: Отчёт должен содержать хотя бы одну метрику
* **События**: ReportScheduled, ReportGenerated
* **Границы**: Управление отчётами
### Metric (Метрика)
* **Корень**: Metric
* **Вложенные**: Name, Value, Dimensions, Timestamp
* **Инварианты**: Значение метрики должно быть в допустимом диапазоне
* **События**: MetricCalculated, MetricUpdated
* **Границы**: Управление бизнес-метриками
## Интеграционный домен
### ApiRoute (API Маршрут)
* **Корень**: ApiRoute
* **Вложенные**: Path, Method, TargetService, AuthConfig
* **Инварианты**: Уникальный path+method, валидный target
* **Ключи**: routeId (UUID), path (String)
* **События**: RouteRegistered, RouteUpdated
* **Границы**: Управление маршрутами API Gateway
### LegacyAdapter (Легаси адаптер)
* **Корень**: LegacyAdapter
* **Вложенные**: SourceSystem, TargetSystem, MappingRules
* **Инварианты**: Обратная совместимость, mapping должен быть валидным
* **Ключи**: adapterId (UUID), sourceSystem (String)
* **События**: DataMigrated, LegacyEventProcessed
* **Границы**: Интеграция с легаси системами
## IoT домен
### Device (Устройство)
* **Вложенные**: DeviceInfo, Location, Status, Owner
* **Инварианты**: Уникальный serialNumber, активный статус
* **Ключи**: deviceId (UUID), serialNumber (String, уникальный)
* **События**: DeviceRegistered, DeviceStatusChanged
* **Границы**: Управление медицинскими устройствами
### Telemetry (Телеметрия)
* **Корень**: Telemetry
* **Вложенные**: Metrics, Timestamp, DeviceId, AlertRules
* **Инварианты**: Данные должны быть валидными, timestamp не в будущем
* **Ключи**: telemetryId (UUID), deviceId
* **События**: TelemetryReceived, AlertTriggered
* **Границы**: Сбор и обработка телеметрии
