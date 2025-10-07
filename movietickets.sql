CREATE DATABASE movie_booking_db;
USE movie_booking_db;

-- Movie Table
CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    duration INT,  -- in minutes
    release_year INT
);

-- Theatre Table
CREATE TABLE theatres (
    theatre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    total_seats INT
);

-- Show Table
CREATE TABLE shows (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    theatre_id INT,
    show_time DATETIME,
    price DECIMAL(8,2),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES theatres(theatre_id)
);

-- Booking Table
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    show_id INT,
    customer_name VARCHAR(100),
    seats_booked INT,
    total_price DECIMAL(10,2),
    booking_date DATE,
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
);


-- Movies
INSERT INTO movies (title, genre, duration, release_year) VALUES
('Jawan', 'Action', 165, 2023),
('Pathaan', 'Action', 150, 2023),
('OMG 2', 'Drama', 135, 2023),
('Leo', 'Thriller', 170, 2023),
('Dunki', 'Comedy', 140, 2024);

-- Theatres
INSERT INTO theatres (name, city, total_seats) VALUES
('PVR Cinema', 'Delhi', 200),
('INOX', 'Mumbai', 150),
('Cinepolis', 'Patna', 180),
('Miraj Cinema', 'Kolkata', 120);

-- Shows
INSERT INTO shows (movie_id, theatre_id, show_time, price) VALUES
(1, 1, '2023-10-10 18:00:00', 300),
(2, 2, '2023-10-11 20:00:00', 350),
(3, 3, '2023-10-12 17:30:00', 250),
(4, 4, '2023-10-13 19:00:00', 280),
(5, 1, '2023-10-14 16:00:00', 320);

-- Bookings
INSERT INTO bookings (show_id, customer_name, seats_booked, total_price, booking_date) VALUES
(1, 'Kundan Kumar', 2, 600, '2023-10-09'),
(3, 'Riya Sharma', 3, 750, '2023-10-11'),
(2, 'Aman Gupta', 1, 350, '2023-10-10'),
(5, 'Neha Singh', 4, 1280, '2023-10-12'),
(4, 'Vikram Patel', 2, 560, '2023-10-13');

SELECT * FROM movies;

SELECT * FROM movies WHERE genre = 'Action';

SELECT * FROM movies WHERE title LIKE '%an%';

SELECT b.booking_id, b.customer_name, m.title AS movie_name, 
       t.name AS theatre_name, t.city, s.show_time, b.seats_booked, b.total_price
FROM bookings b
JOIN shows s ON b.show_id = s.show_id
JOIN movies m ON s.movie_id = m.movie_id
JOIN theatres t ON s.theatre_id = t.theatre_id;

SELECT m.title AS movie_name, COUNT(b.booking_id) AS total_bookings, 
       SUM(b.total_price) AS total_revenue
FROM bookings b
JOIN shows s ON b.show_id = s.show_id
JOIN movies m ON s.movie_id = m.movie_id
GROUP BY m.title
ORDER BY total_revenue DESC;

SELECT s.show_id, m.title, t.name AS theatre, t.city, s.show_time
FROM shows s
JOIN movies m ON s.movie_id = m.movie_id
JOIN theatres t ON s.theatre_id = t.theatre_id
WHERE t.city = 'Patna';

-- Update ticket price for a specific movie’s show
UPDATE shows
SET price = 350
WHERE movie_id = 3;

-- Delete a cancelled booking
DELETE FROM bookings
WHERE booking_id = 3;

SELECT m.title, SUM(b.total_price) AS revenue
FROM bookings b
JOIN shows s ON b.show_id = s.show_id
JOIN movies m ON s.movie_id = m.movie_id
GROUP BY m.title
ORDER BY revenue DESC
LIMIT 3;

SELECT t.city, AVG(s.price) AS avg_ticket_price
FROM shows s
JOIN theatres t ON s.theatre_id = t.theatre_id
GROUP BY t.city;








