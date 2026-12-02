# GitHub workflow

## Issues
1. [UI] Каталог карточек животных и фильтры.
2. [DB] SQLite schema, ограничения и репозитории.
3. [MATCH] Расчёт совпадений и подтверждение транзакцией.
4. [TEST] JUnit и ручной отчёт тестирования.

## Feature branches
- `feature/animal-catalog`: карточки, поиск, форма, загрузка фото.
- `feature/matching-engine`: оценка совпадений, подтверждение и история.

## Коммиты
chore: initialize Maven Swing project; feat: add SQLite schema and repositories; feat: build animal catalog and filters; feat: support photo upload; feat: calculate matching candidates; feat: confirm matches transactionally; test: cover scoring rules; docs: add test report.

В обоих PR укажите связанные Issues, изменения и самостоятельную проверку (шаги, команда, ожидаемый и фактический результат). Не отмечайте непроведённые тесты успешными.