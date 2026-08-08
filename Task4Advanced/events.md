# Каталог доменных событий «Будущее 2.0»
## Клинический домен
### PatientRegistered
* **Контекст-источник**: Управление пациентами
* **Семантика**: Новый пациент зарегистрирован в системе
* **Подписчики**: Data Platform, Финтех домен (Account)
* **Минимальный контракт**: `{ eventId, timestamp, patientId, fullName, snils, contactInfo }`
### PatientUpdated
* **Контекст-источник**: Управление пациентами
* **Семантика**: Данные пациента обновлены
* **Подписчики**: Data Platform
* **Минимальный контракт**: `{ eventId, timestamp, patientId, updatedFields }`
### AppointmentScheduled
* **Контекст-источник**: Управление записями
* **Семантика**: Запись на приём создана
* **Подписчики**: Data Platform, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, appointmentId, patientId, doctorId, dateTime }`
### AppointmentCancelled
* **Контекст-источник**: Управление записями
* **Семантика**: Запись на приём отменена
* **Подписчики**: Data Platform, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, appointmentId, patientId, doctorId, reason }`
### AppointmentCompleted
* **Контекст-источник**: Управление записями
* **Семантика**: Приём завершён
* **Подписчики**: Data Platform, Медицинская карта
* **Минимальный контракт**: `{ eventId, timestamp, appointmentId, patientId, doctorId, notes }`
### DiagnosisCreated
* **Контекст-источник**: Медицинская карта
* **Семантика**: Поставлен диагноз
* **Подписчики**: Data Platform, AI Сервис, План лечения
* **Минимальный контракт**: `{ eventId, timestamp, patientId, doctorId, diagnosisCode, diagnosisDescription }`
### StudyResultAvailable
* **Контекст-источник**: Исследования
* **Семантика**: Результаты исследования готовы
* **Подписчики**: Data Platform, Медицинская карта, AI Сервис
* **Минимальный контракт**: `{ eventId, timestamp, studyId, patientId, studyType, resultData, interpretation }`
### StudyResultConfirmed
* **Контекст-источник**: Исследования
* **Семантика**: Результаты исследования подтверждены врачом
* **Подписчики**: Data Platform, Медицинская карта
* **Минимальный контракт**: `{ eventId, timestamp, studyId, patientId, doctorId, confirmedData }`
### TreatmentPlanStarted
* **Контекст-источник**: План лечения
* **Семантика**: Начат план лечения
* **Подписчики**: Data Platform, Рецепты
* **Минимальный контракт**: `{ eventId, timestamp, planId, patientId, doctorId, steps }`
### PrescriptionIssued
* **Контекст-источник**: Рецепты
* **Семантика**: Выписан рецепт
* **Подписчики**: Data Platform, Финтех домен (Loan), Аптека
* **Минимальный контракт**: `{ eventId, timestamp, prescriptionId, patientId, doctorId, medications }`
### PrescriptionFulfilled
* **Контекст-источник**: Рецепты
* **Семантика**: Рецепт выполнен (лекарства получены)
* **Подписчики**: Data Platform, Отчёты
* **Минимальный контракт**: `{ eventId, timestamp, prescriptionId, patientId, pharmacyId, fulfillmentDate }`
## Финтех домен
### AccountCreated
* **Контекст-источник**: Управление счетами
* **Семантика**: Создан новый банковский счёт
* **Подписчики**: Data Platform, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, accountId, patientId, accountType, currency }`
### BalanceChanged
* **Контекст-источник**: Управление счетами
* **Семантика**: Изменился баланс счёта
* **Подписчики**: Data Platform, Транзакции
* **Минимальный контракт**: `{ eventId, timestamp, accountId, patientId, oldBalance, newBalance, transactionId }`
### TransactionProcessed
* **Контекст-источник**: Транзакции
* **Семантика**: Финансовая транзакция обработана
* **Подписчики**: Data Platform, Ledger, Отчёты
* **Минимальный контракт**: `{ eventId, timestamp, transactionId, sourceAccountId, destinationAccountId, amount, currency, status }`
### LoanApplicationSubmitted
* **Контекст-источник**: Заявки
* **Семантика**: Подана заявка на кредит
* **Подписчики**: Data Platform, Credit Engine, Risk Engine
* **Минимальный контракт**: `{ eventId, timestamp, applicationId, patientId, amount, term, purpose }`
### LoanApplicationApproved
* **Контекст-источник**: Заявки
* **Семантика**: Кредитная заявка одобрена
* **Подписчики**: Data Platform, Договоры, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, applicationId, patientId, approvedAmount, interestRate, terms }`
### LoanAgreementSigned
* **Контекст-источник**: Договоры
* **Семантика**: Кредитный договор подписан
* **Подписчики**: Data Platform, Транзакции (выдача)
* **Минимальный контракт**: `{ eventId, timestamp, agreementId, applicationId, patientId, signedDate, amount, interestRate }`
## IoT домен
### DeviceRegistered
* **Контекст-источник**: Управление устройствами
* **Семантика**: Медицинское устройство зарегистрировано
* **Подписчики**: Data Platform, Телеметрия
* **Минимальный контракт**: `{ eventId, timestamp, deviceId, serialNumber, deviceType, location, ownerId }`
### TelemetryReceived
* **Контекст-источник**: Телеметрия
* **Семантика**: Получены телеметрические данные с устройства
* **Подписчики**: Data Platform, AI Сервис, Anomaly Detector
* **Минимальный контракт**: `{ eventId, timestamp, deviceId, metrics, values, timestamp }`
### AlertTriggered
* **Контекст-источник**: Телеметрия
* **Семантика**: Сработало оповещение по данным телеметрии
* **Подписчики**: Data Platform, Отчёты, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, deviceId, alertType, severity, message, triggeredBy }`
## Data Platform
### DataProductPublished
* **Контекст-источник**: Витрины данных
* **Семантика**: Опубликована новая витрина данных
* **Подписчики**: Self-Service BI, Data Catalog
* **Минимальный контракт**: `{ eventId, timestamp, productId, name, version, schema, owner }`
### MetricCalculated
* **Контекст-источник**: Метрики
* **Семантика**: Рассчитана бизнес-метрика
* **Подписчики**: Отчёты, Dashboard Engine
* **Минимальный контракт**: `{ eventId, timestamp, metricId, name, value, dimensions, period }`
### ReportGenerated
* **Контекст-источник**: Отчёты
* **Семантика**: Сгенерирован отчёт
* **Подписчики**: Self-Service BI, Сервис уведомлений
* **Минимальный контракт**: `{ eventId, timestamp, reportId, name, type, generatedBy, data }`
