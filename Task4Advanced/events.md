# Каталог доменных событий

| Событие | Домен-источник | Семантика | Минимальный контракт (ключевые поля) | Подписчики |
|---|---|---|---|---|
| `PatientRegistered` | Patient Care | Новый пациент зарегистрирован в системе | `patient_id`, `registered_at`, `clinic_id` | Fintech (открыть биллинг-профиль), Data Platform |
| `ExaminationCompleted` | Patient Care | Диагностическое исследование завершено, результат готов к анализу | `examination_id`, `patient_id` (в защищённом контексте) / `examination_id`, `type` (в публичной версии для Data Platform) | AI Diagnostics, Data Platform (только метаданные, без результата) |
| `AIDiagnosisProduced` | AI Diagnostics | Сформировано заключение/рекомендация ИИ по исследованию | `diagnosis_request_id`, `model_version`, `confidence_score` | Patient Care (для отображения врачу), Data Platform (только агрегированные метрики модели) |
| `InvoiceIssued` | Fintech | Пациенту/клиенту выставлен счёт | `invoice_id`, `patient_id`, `amount`, `currency`, `issued_at` | Data Platform, Notification-сервис |
| `PaymentReceived` | Fintech | Оплата по счёту получена | `invoice_id`, `payment_id`, `amount`, `paid_at` | Data Platform |
| `CreditAgreementCreated` | Fintech | Кредитный договор оформлен после скоринга и AML-проверки | `agreement_id`, `client_id`, `amount`, `term_months` | Data Platform, Complaince-аудит |
| `DeviceTelemetryReceived` | Partner Integration | Получены показания медицинского оборудования от вендора | `device_id`, `metric`, `value`, `timestamp` | Patient Care (мониторинг оборудования в клинике), Data Platform |
| `SupplyConfirmed` | Partner Integration | Подтверждена поставка от фармпартнёра, инициированы взаиморасчёты | `agreement_id`, `partner_id`, `confirmed_at` | Fintech (взаиморасчёты), Data Platform |
| `ReportRequested` | Data Platform | Бизнес-пользователь запросил построение отчёта/среза | `report_id`, `user_id`, `domain_scope` | Access Gateway (авторизация запроса) |

## Принципы каталога

- Все события версионируются (`schema_version` в конверте сообщения),
  обратная совместимость обязательна — расширение полей допустимо, удаление
  или смена типа — нет (новая версия топика).
- События, связанные с медициной, публикуются в **двух представлениях**:
  внутреннее (полное, для доменов Patient Care/AI Diagnostics) и публичное
  обезличенное (для Data Platform) — они физически разные топики с разными
  правами доступа, чтобы исключить случайную утечку мед. данных.
- Failed/невалидные сообщения уходят в DLQ (dead-letter queue) с
  обязательным алертингом и ручным/автоматическим replay после исправления.
