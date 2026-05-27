-- 1. Список всех мероприятий 
SELECT * FROM events;

-- 2. Список всех участников 
SELECT participant_id, full_name, email FROM participants;

-- 3. Список всех команд с максимальным размером 
SELECT team_name, max_members FROM teams;

-- 4. Участники, зарегистрированные после 2025-02-01
SELECT full_name, registration_date FROM participants WHERE registration_date > '2025-02-01';

-- 5. Мероприятия со статусом 'planned'
SELECT name, start_date FROM events WHERE status = 'planned';

-- 6. Команды и их капитаны 
SELECT t.team_name, p.full_name AS captain_name
FROM teams t JOIN participants p ON t.captain_id = p.participant_id;

-- 7. Проекты с названиями команд
SELECT pr.project_name, t.team_name
FROM projects pr JOIN teams t ON pr.team_id = t.team_id;

-- 8. Количество участников в каждой команде
SELECT t.team_name, COUNT(tm.participant_id) AS member_count
FROM teams t LEFT JOIN team_members tm ON t.team_id = tm.team_id
GROUP BY t.team_id;

-- 9. Средний балл по каждому проекту
SELECT pr.project_name, AVG(s.score_value)::NUMERIC(5,2) AS avg_score
FROM projects pr LEFT JOIN scores s ON pr.project_id = s.project_id
GROUP BY pr.project_id;

-- 10. Количество проектов на каждом мероприятии
SELECT e.name, COUNT(pr.project_id) AS project_count
FROM events e LEFT JOIN projects pr ON e.event_id = pr.event_id
GROUP BY e.event_id;

-- 11. Мероприятия, где количество команд больше 2 
SELECT e.name, COUNT(t.team_id) AS team_count
FROM events e LEFT JOIN teams t ON e.event_id = t.event_id
GROUP BY e.event_id
HAVING COUNT(t.team_id) > 2;

-- 12. Судьи, чей средний балл ниже 80 
SELECT j.full_name, AVG(s.score_value) AS avg_score
FROM judges j JOIN scores s ON j.judge_id = s.judge_id
GROUP BY j.judge_id
HAVING AVG(s.score_value) < 80;

-- 13. Топ-2 самых молодых участников 
SELECT full_name, birth_date
FROM participants
WHERE birth_date IS NOT NULL
ORDER BY birth_date DESC
LIMIT 2;

-- 14. Топ-3 проектов с наивысшим средним баллом 
WITH project_avg AS (
    SELECT pr.project_name, AVG(s.score_value) AS avg_score
    FROM projects pr JOIN scores s ON pr.project_id = s.project_id
    GROUP BY pr.project_id
)
SELECT project_name, avg_score
FROM project_avg
ORDER BY avg_score DESC
LIMIT 3;

-- 15. Участники, которые не являются капитанами ни в одной команде 
SELECT full_name FROM participants
WHERE participant_id NOT IN (SELECT captain_id FROM teams WHERE captain_id IS NOT NULL);

-- 16. Проекты, которые получили хотя бы одну оценку 90 и выше
SELECT DISTINCT pr.project_name, s.score_value
FROM projects pr JOIN scores s ON pr.project_id = s.project_id
WHERE s.score_value >= 90;

-- 17. Общее количество оценок, выставленных каждым судьёй 
SELECT j.full_name, COUNT(s.score_id) AS total_scores
FROM judges j LEFT JOIN scores s ON j.judge_id = s.judge_id
GROUP BY j.judge_id;

-- 18. Список команд, созданных до 2025-03-01 
SELECT team_name, created_date FROM teams WHERE created_date < '2025-03-01';

-- 19. Список участников с их ролью в команде 
SELECT p.full_name, tm.role, t.team_name
FROM participants p
JOIN team_members tm ON p.participant_id = tm.participant_id
JOIN teams t ON tm.team_id = t.team_id;

-- 20. Общее количество участников, команд и проектов в системе
SELECT 
    (SELECT COUNT(*) FROM participants) AS total_participants,
    (SELECT COUNT(*) FROM teams) AS total_teams,
    (SELECT COUNT(*) FROM projects) AS total_projects;