-- 1 CREATE TABLE statements, which create two tables: artists and songs
CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100),
    birth_date DATE,
    genre VARCHAR(50)
);

CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    artist_id INT,
    album_name VARCHAR(200),
    release_year INT,
    duration_seconds INT,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

-- 2 INSERT statements to add sample data for at least 20 artists and 40 songs
INSERT INTO artists (artist_id, name, country, birth_date, genre) VALUES
(1, 'The Beatles', 'UK', '1960-01-01', 'Rock'),
(2, 'Elvis Presley', 'USA', '1935-01-08', 'Rock and Roll'),
(3, 'Michael Jackson', 'USA', '1958-08-29', 'Pop'),
(4, 'Madonna', 'USA', '1958-08-16', 'Pop'),
(5, 'Queen', 'UK', '1970-01-01', 'Rock'),
(6, 'Beyoncé', 'USA', '1981-09-04', 'R&B'),
(7, 'Drake', 'Canada', '1986-10-24', 'Hip-Hop'),
(8, 'Adele', 'UK', '1988-05-05', 'Soul'),
(9, 'Ed Sheeran', 'UK', '1991-02-17', 'Pop'),
(10, 'Taylor Swift', 'USA', '1989-12-13', 'Pop'),
(11, 'Kanye West', 'USA', '1977-06-08', 'Hip-Hop'),
(12, 'Rihanna', 'Barbados', '1988-02-20', 'Pop'),
(13, 'Eminem', 'USA', '1972-10-17', 'Hip-Hop'),
(14, 'Coldplay', 'UK', '1996-01-01', 'Alternative Rock'),
(15, 'Bruno Mars', 'USA', '1985-10-08', 'Pop'),
(16, 'Billie Eilish', 'USA', '2001-12-18', 'Alternative Pop'),
(17, 'BTS', 'South Korea', '2013-06-13', 'K-Pop'),
(18, 'The Weeknd', 'Canada', '1990-02-16', 'R&B'),
(19, 'Bad Bunny', 'Puerto Rico', '1994-03-10', 'Reggaeton'),
(20, 'Olivia Rodrigo', 'USA', '2003-02-20', 'Pop Rock');

INSERT INTO songs (song_id, title, artist_id, album_name, release_year, duration_seconds) VALUES
(101, 'Hey Jude', 1, 'Hey Jude', 1968, 431),
(102, 'Come Together', 1, 'Abbey Road', 1969, 259),
(103, 'Can’t Help Falling in Love', 2, 'Blue Hawaii', 1961, 179),
(104, 'Jailhouse Rock', 2, 'Jailhouse Rock', 1957, 152),
(105, 'Billie Jean', 3, 'Thriller', 1982, 294),
(106, 'Thriller', 3, 'Thriller', 1982, 357),
(107, 'Like a Prayer', 4, 'Like a Prayer', 1989, 342),
(108, 'Vogue', 4, 'I''m Breathless', 1990, 305),
(109, 'Bohemian Rhapsody', 5, 'A Night at the Opera', 1975, 354),
(110, 'Don’t Stop Me Now', 5, 'Jazz', 1978, 210),
(111, 'Halo', 6, 'I Am... Sasha Fierce', 2008, 261),
(112, 'Crazy in Love', 6, 'Dangerously in Love', 2003, 236),
(113, 'God''s Plan', 7, 'Scorpion', 2018, 198),
(114, 'Hotline Bling', 7, 'Views', 2015, 267),
(115, 'Hello', 8, '25', 2015, 295),
(116, 'Rolling in the Deep', 8, '21', 2011, 228),
(117, 'Shape of You', 9, 'Divide', 2017, 233),
(118, 'Perfect', 9, 'Divide', 2017, 263),
(119, 'Blank Space', 10, '1989', 2014, 231),
(120, 'Anti-Hero', 10, 'Midnights', 2022, 201),
(121, 'Stronger', 11, 'Graduation', 2007, 311),
(122, 'Gold Digger', 11, 'Late Registration', 2005, 207),
(123, 'Umbrella', 12, 'Good Girl Gone Bad', 2007, 260),
(124, 'Diamonds', 12, 'Unapologetic', 2012, 225),
(125, 'Lose Yourself', 13, '8 Mile', 2002, 326),
(126, 'The Real Slim Shady', 13, 'The Marshall Mathers LP', 2000, 284),
(127, 'Yellow', 14, 'Parachutes', 2000, 268),
(128, 'Viva La Vida', 14, 'Viva la Vida or Death and All His Friends', 2008, 242),
(129, 'Uptown Funk', 15, 'Uptown Special', 2014, 269),
(130, 'Just the Way You Are', 15, 'Doo-Wops & Hooligans', 2010, 220),
(131, 'Bad Guy', 16, 'When We All Fall Asleep, Where Do We Go?', 2019, 194),
(132, 'Happier Than Ever', 16, 'Happier Than Ever', 2021, 298),
(133, 'Dynamite', 17, 'BE', 2020, 199),
(134, 'Butter', 17, 'Butter', 2021, 164),
(135, 'Blinding Lights', 18, 'After Hours', 2019, 200),
(136, 'Starboy', 18, 'Starboy', 2016, 230),
(137, 'Titi Me Pregunto', 19, 'Un Verano Sin Ti', 2022, 210),
(138, 'Dakiti', 19, 'El Último Tour Del Mundo', 2020, 205),
(139, 'Drivers License', 20, 'SOUR', 2021, 242),
(140, 'Vampire', 20, 'GUTS', 2023, 218);

-- 3 Basic SELECT statements to verify data insertion
SELECT * FROM artists;
SELECT * FROM songs;

-- 4 Update statement that changes the "and" in the genre of Elvis Presley to "&"
UPDATE artists
SET genre = 'Rock & Roll'
WHERE name = 'Elvis Presley';

-- 5 SELECT statement to retrieve all artists from the USA
SELECT name
FROM artists
WHERE country = 'USA';

-- 6 SELECT statement to retrieve all songs released after 2015
SELECT title
FrOM songs
WHERE release_year > 2015;

-- 7 SELECT statement to display all unique genres from the artists table
SELECT DISTINCT genre
FROM artists;

-- 8 JOIN statement to list all songs along with their respective artist names
SELECT s.title, a.name
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id;

-- 9 JOIN statement to find all songs released before 2010 along with artist names and release years
SELECT a.name, s.title, s.release_year
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
WHERE s.release_year < 2010;

-- 10 INSERT INTO statements that are inserting additional data into artists table
INSERT INTO artists (artist_id, name, country, birth_date, genre) VALUES
(21, 'Imagine Dragons', 'USA', '2008-01-01', 'Alternative Rock'),
(22, 'Lizzo', 'USA', '1988-04-27', 'Pop'),
(23, 'Shawn Mendes', 'Canada', '1998-08-08', 'Pop'),
(24, 'Dua Lipa', 'UK', '1995-08-22', 'Pop'),
(25, 'Post Malone', 'USA', '1995-07-04', 'Hip-Hop');

-- 11 LEFT JOIN statement to list all artists along with their songs, including artists with no songs
SELECT a.name, s.title
FROM artists a
LEFT JOIN songs s
ON a.artist_id = s.artist_id;

-- 12 GROUP BY statement to find artists with more than one song in the songs table
SELECT a.name
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY a.name
HAVING COUNT(s.song_id) > 1;

-- 13 AVG() Aggregate function to find the average duration of songs for each artist
SELECT a.name, AVG(s.duration_seconds) AS average_song_duration
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY a.name;

-- 14 COUNT() function to find the number of songs each artist has in the songs table
SELECT a.name, COUNT(song_id) AS num_songs
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY a.name;

-- 15 COUNT() function to find the number of songs in each genre, ordered by the number of songs in descending order
SELECT genre, COUNT(song_id) AS num_songs
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY a.genre
ORDER BY num_songs DESC;

-- 16 Nested query to find the artist with the longest average song duration
SELECT name, MAX(average_song_duration) AS longest_average_duration
FROM (
SELECT a.name, AVG(s.duration_seconds) AS average_song_duration
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY a.name
) AS avg_durations;

-- 17 GROUP BY statement to find the number of songs released in each decade
SELECT (s.release_year / 10) * 10 AS decade, COUNT(s.song_id) AS num_songs
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
GROUP BY s.release_year / 10
ORDER BY s.release_year / 10;

-- 18 EXCEPT statement to find all songs by artists not from the USA
SELECT s.title, a.name
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
EXCEPT 
SELECT s.title, a.name
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
WHERE a.country = 'USA';

-- 19 RANK() function to rank songs by duration for each artist
SELECT s.title, a.name,
RANK() OVER (
    PARTITION BY a.name
    ORDER BY s.duration_seconds DESC
) AS duration_rank
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id;

-- 20 CTE to find the top 3 longest songs for each genre
WITH ranked_songs AS (
    SELECT s.title, a.genre, s.duration_seconds,
    RANK() OVER (
        PARTITION BY a.genre
        ORDER BY s.duration_seconds DESC
    ) AS duration_rank
    FROM artists a
    JOIN songs s
    ON a.artist_id = s.artist_id
)
SELECT title, genre, duration_seconds, duration_rank
FROM ranked_songs
WHERE duration_rank <= 3;

-- 21 Calculating the age of each artist at the time of their song releases (or group age for bands)
-- Uses CAST and strftime to extract year from birth_date (normally done with EXTRACT in other SQL dialects)
SELECT a.name, s.title, 
    (s.release_year - CAST(strftime('%Y', a.birth_date) AS INTEGER)) AS group_age_at_release
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id;

-- 22 LIMIT statement for finding the top 5 longest songs along with their artist names using ORDER BY and LIMIT
SELECT s.title, a.name, s.duration_seconds AS song_duration
FROM artists a
JOIN songs s
ON a.artist_id = s.artist_id
ORDER BY song_duration DESC
LIMIT 5;

-- 23 Using UPPER() string function to convert artist names to uppercase
SELECT UPPER(name) AS artist_name_uppercase
FROM artists;

-- 24 Using CASE statement to categorize songs based on their duration
SELECT title,
    CASE
        WHEN duration_seconds < 180 THEN 'Short'
        WHEN duration_seconds BETWEEN 180 AND 300 THEN 'Medium'
        ELSE 'Long'
    END AS song_length_category
FROM songs;