# Task4Advanced — доменное моделирование и интеграции

- `bounded-contexts.puml` — 6 bounded contexts (Patient Care, AI Diagnostics,
  Fintech, Partner Integration, Data Platform, Legacy Bridge) и отношения
  между ними (Customer-Supplier, Partnership, Published Language,
  Anti-Corruption Layer).
- `event-storming.puml` — упрощённый event storming: команды → агрегаты →
  события → политики (policies), от регистрации пациента до кредитного
  договора и подписки Data Platform на обезличенные события.
- `aggregates.md` — агрегаты по доменам: ключи, границы, инварианты.
- `events.md` — каталог доменных событий с минимальными контрактами и
  подписчиками.
- `justification.md` — почему события, а не доработка Camel/DWH.

Открыть `.puml` можно любым PlantUML-рендерером (VS Code plugin, IntelliJ,
plantuml.com/plantuml).

Ключевое архитектурное решение, которое проходит через все четыре файла:
медицинские карты, истории болезни и результаты исследований — это
отдельные агрегаты внутри Patient Care, они не публикуются как события в
Data Platform. В Data Platform уходят только обезличенные бизнес-события
(например, "исследование пройдено" без содержания результата,
"счёт выставлен", "показания устройства получены") — это прямо соответствует
требованию бизнеса не включать мед. данные в витрину для аналитики.
