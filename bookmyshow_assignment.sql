-- ==========================================
-- BookMyShow Database Design Assignment
-- ==========================================

-- ==========================================
-- Create Database
-- ==========================================

CREATE DATABASE IF NOT EXISTS bookmyshow;

USE bookmyshow;


-- ==========================================
-- Theatre Table
-- ==========================================

CREATE TABLE theatre (

    theatre_id INT PRIMARY KEY AUTO_INCREMENT,

    theatre_name VARCHAR(100) NOT NULL,

    city VARCHAR(100) NOT NULL,

    address VARCHAR(200) NOT NULL

);


-- ==========================================
-- Movie Table
-- ==========================================

CREATE TABLE movie (

    movie_id INT PRIMARY KEY AUTO_INCREMENT,

    movie_name VARCHAR(100) NOT NULL,

    language VARCHAR(50) NOT NULL,

    certificate VARCHAR(10) NOT NULL,

    duration_minutes INT NOT NULL

);


-- ==========================================
-- Screen Table
-- ==========================================

CREATE TABLE screen (

    screen_id INT PRIMARY KEY AUTO_INCREMENT,

    theatre_id INT NOT NULL,

    screen_name VARCHAR(50) NOT NULL,

    capacity INT NOT NULL,

    FOREIGN KEY (theatre_id)

    REFERENCES theatre(theatre_id)

);


-- ==========================================
-- Movie Show Table
-- ==========================================

CREATE TABLE movie_show (

    show_id INT PRIMARY KEY AUTO_INCREMENT,

    movie_id INT NOT NULL,

    screen_id INT NOT NULL,

    show_date DATE NOT NULL,

    show_time TIME NOT NULL,

    FOREIGN KEY (movie_id)

    REFERENCES movie(movie_id),

    FOREIGN KEY (screen_id)

    REFERENCES screen(screen_id)

);


-- ==========================================
-- Insert Theatre Data
-- ==========================================

INSERT INTO theatre

VALUES

(1,'PVR Nexus','Bangalore','Koramangala');


-- ==========================================
-- Insert Movie Data
-- ==========================================

INSERT INTO movie

VALUES

(1,'Dasara','Telugu','UA',156),

(2,'Kisi Ka Bhai Kisi Ki Jaan','Hindi','UA',145),

(3,'Tu Jhoothi Main Makkaar','Hindi','UA',150),

(4,'Avatar: The Way of Water','English','U',192);


-- ==========================================
-- Insert Screen Data
-- ==========================================

INSERT INTO screen

VALUES

(1,1,'Screen 1',180),

(2,1,'Screen 2',220),

(3,1,'Screen 3',250);


-- ==========================================
-- Insert Movie Show Data
-- ==========================================

INSERT INTO movie_show

VALUES

(1,1,1,'2026-04-25','12:15:00'),

(2,2,2,'2026-04-25','01:00:00'),

(3,2,2,'2026-04-25','04:10:00'),

(4,2,2,'2026-04-25','06:20:00'),

(5,2,2,'2026-04-25','07:20:00'),

(6,2,2,'2026-04-25','10:30:00'),

(7,3,3,'2026-04-25','01:15:00'),

(8,4,1,'2026-04-25','01:20:00');


-- ==========================================
-- P2 Query
-- List all shows on a given date
-- at a given theatre with timings
-- ==========================================

SELECT

    t.theatre_name,

    m.movie_name,

    ms.show_date,

    ms.show_time

FROM movie_show ms

JOIN movie m

ON ms.movie_id = m.movie_id

JOIN screen s

ON ms.screen_id = s.screen_id

JOIN theatre t

ON s.theatre_id = t.theatre_id

WHERE

t.theatre_name = 'PVR Nexus'

AND

ms.show_date = '2026-04-25'

ORDER BY

m.movie_name,

ms.show_time;