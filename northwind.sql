-- select first_name || ' ' || last_name as "nama lengkap", birth_date as "tgl lahir",
-- TO_CHAR(now() :: DATE, 'day mon, yy') as sekarang
-- from employees

-- select first_name || ' ' || last_name as "nama lengkap", birth_date as "tgl lahir",to_char(now() :: date, 'mm, dd, yyyy') as tanggal_sekarang
-- from employees


-- select employee_id, birth_date, hire_date, birth_date - hire_date from employees

-- select * from suppliers

-- select * from employees

-- Select supplier_id, company_name, concat(address, ', ', city, ', ', country) as alamat from suppliers

-- select * from order_details

-- Select order_id, quantity, unit_price, quantity * unit_price as total from order_details

-- Select last_name, first_name, to_char(now():: date, 'yyyy-mm-dd') hire_date as lama_bekerja from employees

-- Order by last_name desc

-- select *
-- from products
-- where unit_price > 20


--A. where kolom string dan numerik
--6
select *
from customers
where country = 'Brazil'

--7
select *
from products
where discontinued = 1;

--8
select customer_id, company_name, concat (address,', ',city,', ',country) as full_address
from customers 
where country != 'Canada'


--B wildcard dan left
--6
select *
from suppliers
where company_name ilike '%ltd%'

--7
select *
from employees
where (left(first_name, 1)) < (left(last_name, 1))
--(BELUM SELESAI)

--8
select *
from suppliers
where (left(company_name,1)) = (left(contact_name, 1))




--E And
--7
select product_id, unit_price
from products
where product_id % 2 = 0 and unit_price > 5


--F gabungan and or nigga
--4
select order_date, shipped_date
from orders
where order_date > '1996-12-25' and extract(day from shipped_date)-extract(day from order_date) between 20 and 30

--5
select *
from orders
where ((ship_country = 'Brazil') or (ship_country = 'Italy')) and order_date between date '1996-12-25' and date '1997-12-25'

--6
select last_name, city, extract (year from age(now(), birth_date)) as age
from employees
where ((city = 'Seattle') or (city = 'New York')) and extract (year from age(now(), birth_date)) between 50 and 60


