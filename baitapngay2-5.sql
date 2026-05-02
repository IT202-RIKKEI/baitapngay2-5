USE cinemagic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    duration_minutes INT,
    age_restriction INT DEFAULT 0
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    max_seats INT,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price DECIMAL(10,2),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);


INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 0),
('Fast & Furious 11', 140, 0),
('The Nun 2', 120, 18),
('Kung Fu Panda 4', 110, 0);


INSERT INTO rooms (name, max_seats, status) VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 60, 'maintenance');


INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 18:00:00', 90000),
(2, 2, '2026-05-01 20:00:00', 100000),
(3, 1, '2026-05-02 19:00:00', 95000),
(4, 2, '2026-05-02 21:00:00', 85000),
(1, 1, '2026-05-03 17:00:00', 90000);


INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0900000001'),
(2, 'Tran Thi B', '0900000002'),
(3, 'Le Van C', '0900000003'),
(4, 'Pham Thi D', '0900000004'),
(5, 'Hoang Van E', '0900000005'),
(1, 'Do Thi F', '0900000006'),
(2, 'Bui Van G', '0900000007'),
(3, 'Dang Thi H', '0900000008'),
(4, 'Vo Van I', '0900000009'),
(5, 'Nguyen Thi K', '0900000010');

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

DELETE FROM bookings
WHERE showtime_id IN (
    SELECT id FROM showtimes WHERE movie_id = 3
);

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;