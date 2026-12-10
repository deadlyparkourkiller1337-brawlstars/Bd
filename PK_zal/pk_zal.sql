-- Создание таблиц
CREATE TABLE Zone (
    zone_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE CPU (
    cpu_id SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL
);

CREATE TABLE GPU (
    gpu_id SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL
);

CREATE TABLE Genre (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Client (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    balance DECIMAL(10, 2) DEFAULT 0.00
);

CREATE TABLE Computer (
    pc_id SERIAL PRIMARY KEY,
    zone_id INT NOT NULL,
    cpu_id INT NOT NULL,
    ram_capacity VARCHAR(50) NOT NULL,
    gpu_id INT NOT NULL,
    FOREIGN KEY (zone_id) REFERENCES Zone(zone_id),
    FOREIGN KEY (cpu_id) REFERENCES CPU(cpu_id),
    FOREIGN KEY (gpu_id) REFERENCES GPU(gpu_id)
);

CREATE TABLE Game (
    game_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    genre_id INT NOT NULL,
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);

CREATE TABLE Installed_Games (
    pc_id INT NOT NULL,
    game_id INT NOT NULL,
    PRIMARY KEY (pc_id, game_id),
    FOREIGN KEY (pc_id) REFERENCES Computer(pc_id),
    FOREIGN KEY (game_id) REFERENCES Game(game_id)
);

CREATE TABLE Session (
    session_id SERIAL PRIMARY KEY,
    client_id INT NOT NULL,
    pc_id INT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP,
    total_cost DECIMAL(10, 2),
    FOREIGN KEY (client_id) REFERENCES Client(client_id),
    FOREIGN KEY (pc_id) REFERENCES Computer(pc_id)
);

-- Заполнение данными
INSERT INTO Zone (name) VALUES
('Standard'),
('VIP'),
('BootCamp');

INSERT INTO CPU (model) VALUES
('Intel Core i5-13400F'),
('Intel Core i7-13700K'),
('AMD Ryzen 5 7500F'),
('AMD Ryzen 7 7800X3D');

INSERT INTO GPU (model) VALUES
('NVIDIA GeForce RTX 4060'),
('NVIDIA GeForce RTX 4070 Ti'),
('NVIDIA GeForce RTX 4080 Super');

INSERT INTO Genre (name) VALUES
('Шутер'),
('MOBA'),
('RPG'),
('Королевская битва'),
('Спортивный симулятор');

INSERT INTO Client (full_name, telephone, balance) VALUES
('Иван Иванов', '+7-900-111-22-33', 1500.00),
('Мария Петрова', '+7-900-222-33-44', 850.50),
('Алексей Смирнов', '+7-900-333-44-55', 3200.00),
('Елена Васильева', '+7-900-444-55-66', 400.00),
('Андрей Николаев', '+7-900-555-66-77', 0.00),
('Дмитрий Соколов', '+7-901-123-45-67', 1200.00),
('Анна Морозова', '+7-902-234-56-78', 500.00),
('Сергей Волков', '+7-903-345-67-89', 2450.00),
('Ольга Кузнецова', '+7-904-456-78-90', 150.00),
('Максим Попов', '+7-905-567-89-01', 4100.00),
('Наталья Лебедева', '+7-906-678-90-12', 750.00),
('Артем Козлов', '+7-908-789-01-23', 0.00),
('Екатерина Новикова', '+7-909-890-12-34', 1800.50),
('Никита Морозов', '+7-910-901-23-45', 950.00),
('Виктория Павлова', '+7-911-012-34-56', 300.00),
('Кирилл Семенов', '+7-912-123-45-78', 2700.00),
('Татьяна Голубева', '+7-913-234-56-89', 600.00),
('Александр Виноградов', '+7-914-345-67-90', 1350.00),
('Юлия Богданова', '+7-915-456-78-01', 200.00),
('Роман Воробьев', '+7-916-567-89-12', 5000.00);

INSERT INTO Computer (zone_id, cpu_id, ram_capacity, gpu_id) VALUES
(1, 1, '16 ГБ', 1),
(1, 3, '16 ГБ', 1),
(2, 2, '32 ГБ', 2),
(2, 2, '32 ГБ', 2),
(3, 4, '64 ГБ', 3);

INSERT INTO Game (title, genre_id) VALUES
('Counter-Strike 2', 1),
('Dota 2', 2),
('Cyberpunk 2077', 3),
('Apex Legends', 4),
('EA Sports FC 24', 5);

INSERT INTO Installed_Games (pc_id, game_id) VALUES
(1, 1), (1, 2),
(2, 1), (2, 4),
(3, 1), (3, 3),
(4, 2), (4, 5),
(5, 1), (5, 2), (5, 3);

INSERT INTO Session (client_id, pc_id, start_time, end_time, total_cost) VALUES
(1, 1, '2026-12-01 14:00:00', '2026-12-01 17:00:00', 450.00),
(2, 3, '2026-12-01 15:30:00', '2026-12-01 18:30:00', 750.00),
(3, 5, '2026-12-02 18:00:00', '2026-12-02 23:00:00', 1500.00),
(4, 2, '2026-12-03 12:00:00', '2026-12-03 14:00:00', 300.00),
(1, 4, '2026-12-06 20:00:00', '2026-12-06 22:00:00', 500.00),
(6, 1, '2026-12-04 10:00:00', '2026-12-04 13:00:00', 450.00),
(8, 3, '2026-12-04 16:00:00', '2026-12-04 20:00:00', 1000.00),
(10, 5, '2026-12-05 14:00:00', '2026-12-05 18:00:00', 1200.00),
(13, 2, '2026-12-05 19:00:00', '2026-12-05 21:00:00', 300.00),
(16, 4, '2026-12-06 11:00:00', '2026-12-06 14:00:00', 750.00),
(20, 5, '2026-12-06 15:00:00', '2026-12-06 19:00:00', 1200.00);

-- 1. Клиент, который чаще всего играл в текущем месяце
SELECT c.full_name, COUNT(s.session_id) AS sessions_count
FROM Client c
JOIN Session s ON c.client_id = s.client_id
WHERE s.start_time >= '2026-12-01' AND s.start_time < '2027-01-01'
GROUP BY c.client_id, c.full_name
ORDER BY sessions_count DESC, c.client_id
FETCH FIRST 1 ROW ONLY;

-- 2. Самая длинная сессия
SELECT session_id, client_id, pc_id, start_time, end_time,
       ROUND(EXTRACT(EPOCH FROM (end_time - start_time)) / 60) AS duration_minutes
FROM Session
WHERE end_time IS NOT NULL
ORDER BY duration_minutes DESC
FETCH FIRST 1 ROW ONLY;

-- 3. Сколько заработали за текущий месяц
SELECT SUM(total_cost) AS monthly_revenue
FROM Session
WHERE start_time >= '2026-12-01' AND start_time < '2027-01-01';

-- 4. Компьютер, который бронируют реже всего
SELECT c.pc_id, z.name AS zone_name, COUNT(s.session_id) AS usage_count
FROM Computer c
JOIN Zone z ON c.zone_id = z.zone_id
LEFT JOIN Session s ON c.pc_id = s.pc_id
GROUP BY c.pc_id, z.name
ORDER BY usage_count ASC, c.pc_id
FETCH FIRST 1 ROW ONLY;

-- 5. Сколько в среднем длится одна сессия у каждого компьютера
SELECT pc_id, 
       ROUND(AVG(EXTRACT(EPOCH FROM (end_time - start_time)) / 60), 2) AS avg_duration_minutes
FROM Session
WHERE end_time IS NOT NULL
GROUP BY pc_id
ORDER BY pc_id;
