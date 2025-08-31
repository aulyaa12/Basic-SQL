CREATE TABLE minimarket_kelas (
    transaction_id int primary key,
    product_name varchar(50),
    product_category varchar(50),
    sales_amount decimal(10, 2)
);



insert into minimarket_kelas (transaction_id, product_name, product_category, sales_amount)
values
    (1, 'Product A', 'Category 1', 100.00),
    (2, 'Product B', 'Category 2', 150.00),
    (3, 'Product C', 'Category 1', 75.00),
    (4, 'Product D', 'Category 3', 200.00),
    (5, 'Product E', 'Category 2', 120.00),
    (6, 'Product F', 'Category 1', 50.00),
    (7, 'Product G', 'Category 2', 180.00),
    (8, 'Product H', 'Category 1', 90.00),
    (9, 'Product I', 'Category 3', 220.00),
    (10, 'Product J', 'Category 2', 80.00),
    (11, 'Product K', 'Category 1', 120.00),
    (12, 'Product L', 'Category 3', 300.00),
    (13, 'Product M', 'Category 2', 170.00),
    (14, 'Product N', 'Category 1', 110.00),
    (15, 'Product O', 'Category 3', 250.00),
    (16, 'Product P', 'Category 2', 70.00),
    (17, 'Product Q', 'Category 1', 130.00),
    (18, 'Product R', 'Category 3', 280.00),
    (19, 'Product S', 'Category 2', 160.00),
    (20, 'Product T', 'Category 1', 95.00);


select * 
from minimarket_kelas;

-- menggunakan group by dengan fungsi agregat count
select product_category, count(*)
from minimarket_kelas
group by product_category
order by product_category;

-- memfilter data hasil agregasi menggunakan having
select product_category, count(*) Jumlah_Transaksi
from minimarket_kelas
group by product_category 
having count(*) > 5
order by count(*) desc;

-- menggunakan group by dengan fungsi agregat sum
select product_category, sum(sales_amount) Jumlah_Penjualan
from minimarket_kelas
group by product_category
order by Jumlah_Penjualan desc;

-- memfilter data hasil agregasi menggunakan HAVING
select product_category, sum(sales_amount) Jumlah_Penjualan
from minimarket_kelas
group by product_category
having sum(sales_amount) <= 1000
order by Jumlah_Penjualan desc;

drop table minimarket_kelas