-- Membuat tabel

CREATE TABLE events (
    event_id SERIAL PRIMARY KEY, -- id event
    event_name VARCHAR(255), -- nama event / acara 
    event_date DATE, -- tanggal acara
    event_time TIME, -- waktu acara
    event_datetime TIMESTAMP, -- waktu dan tanggal acara
    event_time_with_tz TIMETZ, -- waktu acara disertai zona waktu
    event_datetime_with_tz TIMESTAMPTZ, -- waktu dan tanggal acara disertai zona waktu
    event_duration interval -- lama / durasi acara
);


-- Memasukkan Data ke dalam Tabel
insert into events (event_name, event_date, event_time, event_datetime, event_time_with_tz, event_datetime_with_tz, event_duration)
values
    ('Meeting', '2023-09-18', '14:30:00', '2023-09-18 14:30:00', '14:30:00+02', '2023-09-18 14:30:00+02', '1 hour 30 minutes'),
    ('Webinar', '2023-09-20', '10:00:00', '2023-09-20 10:00:00', '10:00:00-05', '2023-09-20 10:00:00-05', '2 hours'),
    ('Workshop', '2023-09-22', '09:00:00', '2023-09-22 09:00:00', '09:00:00+08', '2023-09-22 09:00:00+08', '3 days 4 hours');

--lihat isi tabel
select * from events;

-- cara lain menulis data type interval
INSERT INTO events (event_name, event_date, event_time, event_datetime, event_time_with_tz, event_datetime_with_tz, event_duration)
VALUES
    ('Meeting', '2023-09-18', '14:30:00', '2023-09-18 14:30:00', '14:30:00+02', '2023-09-18 14:30:00+02', '01:30:00'),
    ('Workshop', '2023-09-22', '09:00:00', '2023-09-22 09:00:00', '09:00:00+08', '2023-09-22 09:00:00+08', '3 days 04:00:00'),
   	('Workshop', '2023-09-22', '09:00:00', '2023-09-22 09:00:00', '09:00:00+08', '2023-09-22 09:00:00+08', '76:00:00');

-- menggunakan data type interval untuk menghitung waktu berakhir sebuah event
select 
event_datetime as start_time,
event_duration,
event_datetime + event_duration as event_finish_time
from events;


-- drop tabel
drop table events


-- TIPE DATA CHART, TEXT, DAN VARCHAR


-- membuat table profil pengguna
CREATE TABLE user_profiles (
    user_id serial PRIMARY KEY,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    date_of_birth date,
    branch_code char(3),
    bio text
);

-- memasukkan data ke dalam tabel user_profiles
INSERT INTO user_profiles (first_name, last_name, email, date_of_birth, branch_code, bio)
VALUES
    ('John', 'Doe', 'john.doe@example.com', '1990-05-15', 'JKT', 'Saya seorang insinyur perangkat lunak dengan passion terhadap teknologi dan pemrograman.'),
    ('Alice', 'Smith', 'alice.smith@example.com', '1985-12-10', 'BDG', 'Saya suka berpergian, fotografi, dan menjelajahi budaya baru.'),
    ('Bob', 'Johnson', 'bob.johnson@example.com', '1995-03-22', 'MDN', 'Saya seorang musisi pemula, dan saya bermain gitar dan piano.')
    
-- cek hasil insert 

select *
from user_profiles ;

-- Hati-hati saat menggunakan data type CHAR
-- melebihi LIMIT

INSERT INTO user_profiles (first_name, last_name, email, date_of_birth, branch_code, bio)
VALUES
    ('', '', 'a', '1990-05-15', 'JAKARTA', '');

-- kurang dari limit
INSERT INTO user_profiles (first_name, last_name, email, date_of_birth, branch_code, bio)
VALUES    
    ('', '', 'b', '1990-05-15', 'YK', ''),
    ('', '', 'b', '1990-05-15', 'Y', '')
    
    
-- DROP / HAPUS TABEL
drop table user_profiles 