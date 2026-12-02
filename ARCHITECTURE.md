MVC: model — модели/enum; view — Swing; controller — события; repository — JDBC/SQL; service — валидация, скоринг и бизнес-правила.

Допуск пары: активные LOST и FOUND, одинаковый вид, дата находки не раньше даты пропажи. Баллы: район 35, окрас 30, дата 0–7 дней 20, размер 15; порог 50. Сортировка по score DESC, затем found_id ASC.

Подтверждение в одной транзакции: повторная проверка двух активных объявлений и текущего score, выбранная пара CONFIRMED, оба reports RESOLVED, конкурирующие PENDING REJECTED; при ошибке rollback.

SwingWorker выполняет длительные обращения к SQLite; CardLayout переключает экраны; JScrollPane используется для списков.