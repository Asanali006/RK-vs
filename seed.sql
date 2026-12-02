-- 30 учебных записей: 15 LOST и 15 FOUND, пять районов, минимум пять подходящих пар,
-- пять неподходящих пар и конкурирующий кандидат для одного потерянного животного.
-- Только вымышленные контакты. Выполнять на пустой учебной БД.
WITH RECURSIVE nums(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM nums WHERE n<29),
data AS (
 SELECT n, CASE WHEN n<15 THEN n ELSE n-15 END AS k,
        CASE WHEN n>=15 AND (n-15)=5 THEN 0 ELSE CASE WHEN n<15 THEN n ELSE n-15 END END AS spk,
        CASE WHEN n>=15 AND (n-15)=5 THEN 0 WHEN n>=15 AND (n-15)>=6 THEN (n-15)+1
             ELSE CASE WHEN n<15 THEN n ELSE n-15 END END AS v,
        CASE WHEN n<15 THEN 'LOST' ELSE 'FOUND' END AS kind
 FROM nums
)
INSERT INTO reports(kind,species,name,size,color,district,event_date,description,contact,photo_path,status)
SELECT kind,
 CASE WHEN spk%2=0 THEN 'DOG' ELSE 'CAT' END,
 CASE WHEN n<15 THEN 'Питомец-'||printf('%02d',n+1) ELSE 'Найден-'||printf('%02d',n-14) END,
 CASE WHEN v%3=0 THEN 'SMALL' WHEN v%3=1 THEN 'MEDIUM' ELSE 'LARGE' END,
 CASE WHEN v%6=0 THEN 'BROWN' WHEN v%6=1 THEN 'MIXED' WHEN v%6=2 THEN 'BLACK'
      WHEN v%6=3 THEN 'WHITE' WHEN v%6=4 THEN 'GRAY' ELSE 'OTHER' END,
 CASE WHEN v%5=0 THEN 'Центр' WHEN v%5=1 THEN 'Северный' WHEN v%5=2 THEN 'Южный'
      WHEN v%5=3 THEN 'Восточный' ELSE 'Западный' END,
 CASE WHEN n<15 THEN date('now','-'||((k%5)+1)||' day') ELSE date('now') END,
 'Учебное объявление №'||(n+1)||'. Описание признаков животного для демонстрации поиска.',
 'Учебный контакт: demo-'||printf('%03d',n+1),
 CASE WHEN spk%2=0 THEN 'assets/photos/dog_barni.jpg' ELSE 'assets/photos/cat_persik.jpg' END,
 'OPEN'
FROM data;
