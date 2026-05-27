INSERT INTO events (name, description, start_date, end_date, location, max_teams, status) VALUES
('Hackathon Digital 2025', 'Создание цифровых решений для умного города', '2025-03-10', '2025-03-12', 'Москва, Технопарк', 20, 'planned'),
('AI Challenge', 'Хакатон по искусственному интеллекту', '2025-04-05', '2025-04-07', 'Санкт-Петербург, Коворкинг', 15, 'planned'),
('Telecom Hack', 'Разработка для мобильных операторов', '2024-11-15', '2024-11-17', 'Новосибирск, СибГУТИ', 10, 'completed');

INSERT INTO participants (full_name, email, phone, registration_date, birth_date, affiliation) VALUES
('Иванов Иван Иванович', 'ivan@example.com', '+79111234567', '2025-02-01', '1998-05-12', 'СибГУТИ'),
('Петрова Анна Сергеевна', 'anna@example.com', '+79117654321', '2025-02-02', '2000-08-23', 'НГУ'),
('Сидоров Павел Андреевич', 'pavel@example.com', '+79119876543', '2025-02-05', '1999-11-02', 'ТУСУР'),
('Кузнецова Елена Дмитриевна', 'elena@example.com', '+79115553322', '2025-02-10', '2001-03-15', 'ИТМО'),
('Смирнов Алексей Викторович', 'alex@example.com', '+79112223344', '2025-02-12', '1997-07-19', 'СамГТУ'),
('Васильева Ольга Николаевна', 'olga@example.com', '+79116667788', '2025-02-15', '2002-01-30', 'МФТИ'),
('Николаев Дмитрий Андреевич', 'dmitry@example.com', '+79119990011', '2025-02-18', '1996-09-25', 'СПбПУ'),
('Морозова Татьяна Игоревна', 'tatiana@example.com', '+79118889900', '2025-02-20', '1999-12-05', 'СибГУТИ');

INSERT INTO teams (team_name, event_id, captain_id, created_date, max_members) VALUES
('CodeCrushers', 1, 1, '2025-02-20', 4),
('DataWizards', 1, 2, '2025-02-21', 3),
('AI Innovators', 2, 3, '2025-03-01', 5),
('NetworkNinjas', 3, 4, '2024-10-15', 2),
('CloudHeroes', 2, 5, '2025-03-02', 4),
('MobileMasters', 3, 6, '2024-10-20', 3);

INSERT INTO team_members (team_id, participant_id, role, join_date) VALUES
(1, 1, 'captain', '2025-02-20'),
(1, 2, 'member', '2025-02-21'),
(1, 7, 'member', '2025-02-22'),
(2, 3, 'captain', '2025-02-21'),
(2, 4, 'member', '2025-02-22'),
(3, 5, 'captain', '2025-03-01'),
(3, 6, 'member', '2025-03-02'),
(3, 8, 'member', '2025-03-03'),
(4, 4, 'captain', '2024-10-15'),
(4, 1, 'member', '2024-10-16'),
(5, 5, 'captain', '2025-03-02'),
(5, 2, 'member', '2025-03-03'),
(6, 6, 'captain', '2024-10-20'),
(6, 3, 'member', '2024-10-21');

INSERT INTO judges (full_name, email, company, expertise) VALUES
('Баранов Константин Игоревич', 'kbaranov@tech.ru', 'Яндекс', 'ML, Backend'),
('Громова Светлана Петровна', 'sgromova@telco.ru', 'МТС', 'Big Data, Telecom'),
('Дубровин Михаил Александрович', 'mdubrovin@it.ru', 'Тинькофф', 'DevOps, Cloud');

INSERT INTO projects (team_id, event_id, project_name, description, submission_date, github_link) VALUES
(1, 1, 'SmartCity Dashboard', 'Панель мониторинга городских услуг', '2025-03-11 18:30:00', 'https://github.com/codecrushers/smartcity'),
(2, 1, 'Traffic Predictor', 'Прогнозирование загрузки дорог', '2025-03-11 19:00:00', 'https://github.com/datawizards/traffic'),
(3, 2, 'AI Assistant for Support', 'Чат-бот техподдержки', '2025-04-06 17:45:00', 'https://github.com/aiinnovators/assistant'),
(4, 3, 'Network Monitor', 'Система мониторинга сетевого оборудования', '2024-11-16 16:20:00', 'https://github.com/networkninjas/monitor'),
(5, 2, 'Cloud Cost Optimizer', 'Оптимизатор затрат в облаке', '2025-04-06 18:10:00', 'https://github.com/cloudheroes/costopt'),
(6, 3, 'Mobile Billing System', 'Тарификация услуг связи', '2024-11-16 17:00:00', 'https://github.com/mobilemasters/billing');

INSERT INTO scores (project_id, judge_id, score_value, feedback_text, scored_at) VALUES
(1, 1, 85, 'Хорошая архитектура, но UI можно улучшить', '2025-03-12 10:15:00'),
(1, 2, 78, 'Интересная идея, недостаточно данных', '2025-03-12 10:30:00'),
(2, 1, 92, 'Отличный алгоритм предсказания', '2025-03-12 11:00:00'),
(2, 3, 88, 'Хорошая масштабируемость', '2025-03-12 11:20:00'),
(3, 2, 95, 'Потрясающая реализация NLP', '2025-04-07 12:00:00'),
(3, 3, 91, 'Полезный продукт для бизнеса', '2025-04-07 12:30:00'),
(4, 1, 70, 'Базовая функциональность, нет документации', '2024-11-17 14:00:00'),
(4, 2, 75, 'Интеграция сложная', '2024-11-17 14:20:00'),
(5, 2, 88, 'Экономия до 30%', '2025-04-07 13:00:00'),
(5, 3, 82, 'Хороший MVP, требуется доработка', '2025-04-07 13:30:00'),
(6, 1, 81, 'Стабильная система, но нет инноваций', '2024-11-17 15:00:00');