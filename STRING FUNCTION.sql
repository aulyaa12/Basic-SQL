-- STRING FUNCTION LOWER, UPPER, DAN INITCAP

-- Create table named messy_names
create table messy_names(
	id serial primary key,
	first_name varchar(50),
	last_name varchar(50)
);

-- insert the data into the table
INSERT INTO messy_names (first_name, last_name) VALUES
    ('john', 'smith'),
    ('MARY', 'jones'),
    ('pETER', 'Brown'),
    ('alice', 'WILLIAMS'),
    ('sTeVe', 'miller'),
    ('jennifer', 'PARKER'),
    ('mIcHaeL', 'davis'),
    ('ELIZABETH', 'wang'),
    ('david', 'NGUYEN');

-- check data insertion result
select *
from messy_names mn;

-- lower function
select lower(first_name)
from messy_names mn;

-- Upper function
select upper(first_name), upper(last_name)
from messy_names
order by first_name;

--initcap function
select initcap(first_name), initcap(last_name)
from messy_names
order by first_name;

select lower(first_name), upper(first_name), initcap(first_name)
from messy_names;


-- drop tabel
drop table messy_names;