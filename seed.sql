-- 30 учебных записей: 15 LOST и 15 FOUND, пять районов, два вида.
-- Контакты полностью вымышленные. Выполнять только на пустой учебной БД.
WITH RECURSIVE nums(n) AS (
  SELECT 0 UNION ALL SELECT n+1 FROM nums WHERE n < 29
), data AS (
  SELECT n, CASE WHEN n<15 THEN n ELSE n-15 END AS k,
         CASE WHEN n<15 THEN 'LOST' ELSE 'FOUND' END AS kind
  FROM nums
)
INSERT INTO reports(kind,species,name,size,color,district,event_date,description,contact,photo_path,status)
SELECT
 kind,
 CASE WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%2=0 THEN 'DOG' ELSE 'CAT' END,
 CASE WHEN n<15 THEN 'Питомец-'||printf('%02d',n+1) ELSE 'Найден-'||printf('%02d',n-14) END,
 CASE WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%3=0 THEN 'SMALL'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%3=1 THEN 'MEDIUM' ELSE 'LARGE' END,
 CASE WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%6=0 THEN 'BROWN'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%6=1 THEN 'MIXED'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%6=2 THEN 'BLACK'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%6=3 THEN 'WHITE'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%6=4 THEN 'GRAY' ELSE 'OTHER' END,
 CASE WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%5=0 THEN 'Центр'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%5=1 THEN 'Северный'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%5=2 THEN 'Южный'
      WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%5=3 THEN 'Восточный' ELSE 'Западный' END,
 CASE WHEN n<15 THEN date('now','-'||((k%5)+1)||' day') ELSE date('now') END,
 'Учебное объявление №'||(n+1)||'. Описание признаков животного для демонстрации поиска.',
 'Учебный контакт: demo-'||printf('%03d',n+1),
 CASE WHEN (CASE WHEN (CASE WHEN k=5 AND n>=15 THEN 0 ELSE k END)%2=0 THEN 1 ELSE 0 END)=1
      THEN 'assets/photos/dog_barni.jpg' ELSE 'assets/photos/cat_persik.jpg' END,
 'OPEN'
FROM data;
