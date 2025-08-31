select *
from actor a;

select first_name, last_name
from actor a;

select * from actor a
where first_name = 'Joe';

-- Mengambil 5 baris pertama di sebuah tabel
select *
from address a
limit 5;

-- Mengambil 5 baris terakhir di sebuah tabel
select *
from address a
order by address_id desc
limit 5;

-- Mengambil 5 baris pertama setelah baris ke 10
select *
from address a
limit 5
offset 5;

-- Menulis ALIAS menggunakan AS
select 
title as judul,
rental_rate as harga_sewa
from film;

-- Menulis ALIAS tanpa menggunakan AS
select 
title  judul,
rental_rate  harga_sewa
from film;

-- Menulis nama kolom dengan ada spasi
select 
title "judul",
rental_rate "harga sewa"
from film;

select * from payment limit 5;

-- Menggunkan ALIAS bersama fungsi agregat(sum, min, max, avg, count)
select 
sum(amount) total_pendapatan,
count(*) jumlah_transaksi,
min(amount) pembayaran_minimum,
max(amount) pembayaran_max,
avg(amount) pembayran_ratarata
from payment p;

select * from film limit 2;
select * from category limit 2;
select * from film_category limit 2;

-- Menggunakan Alias pada JOINS
select 
f.film_id,
f.title,
f.release_year,
f.rental_rate,
c."name"
from film f
join film_category fc 
on f.film_id=fc.film_id
join category c 
on fc.category_id = c.category_id ;

-- menggunakan ALIAS pada SUBQUERY
select *
from (select
* from film f
join film_category fc 
on f.film_id = fc.film_id
join category c 
on fc.category_id = c.category_id 
where f.length >= 60) as film_data_60;