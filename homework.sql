--Задание 1
select title as "Название фильма", special_features as "Специальные атрибуты"
from film 
where 'Behind the Scenes' = ANY(special_features);

select title as "Название фильма", special_features as "Специальные атрибуты"
from film 
where special_features @>array['Behind the Scenes'];

select title as "Название фильма", special_features as "Специальные атрибуты"
from film 
where array_position(special_features, 'Behind the Scenes') is not null;

--Задание 2

select payment_id as "Идентификатор платежа", amount as "размер платежа", 
payment_date as "дата платежа"
from payment 
where payment_date >= '2005-06-17' 
and payment_date < '2005-06-20'
and amount > 1.00
order by payment_date;

--Задание 3
select customer_id as "Идентификатор пользователя",
sum(amount) as "Сумма платежей"
from payment 
group by  customer_id
order by sum(amount) desc 
limit 5;

-- Задание 4
select customer_id as "Идентификатор пользователя",
jsonb_array_length(preferences-> 'profile' ->'favorite_genres') as "количество предпочитаемых жанров"
from customer;

--Задание 5
select count(*) as "Количество пользователей"
from customer 
where (preferences -> 'notifications' ->> 'email')::boolean = false;

--Задание 6
select customer_id as "Идентификатор пользователя",
extract(month from payment_date) as "Значение месяца",
sum(amount) as "Сумма платежей" 
from payment
group by customer_id, extract(month from payment_date)
order by customer_id, "Значение месяца";

--Задание 7
select staff_id as "Идентификатор сотрудника", 
sum(amount) as "Сумма платежей"
from payment
group by staff_id;

--Задание 8
select customer_id as "Идентификатор пользователя",
round(avg(extract(epoch from (return_date - rental_date))/86400)::numeric, 2) as "среднее количество дней с учетом округления"
from rental 
where return_date is not null
group by customer_id
order by customer_id;

--Дополнительная часть
--Задание 1
select extract(isodow from rental_date) as "День недели в виде числа от 1 до 7",
count(*) as "количество аренд"
from rental
group by extract(isodow from rental_date)
order by count(*) desc
fetch first 1 rows with ties;

--Задание 2
select staff_id as "Идентификатор сотрудника",
count(*) as "количество продаж",
case when count(*) > 7300 then 'Да'
else 'Нет'
end as "Премия"
from payment 
group by staff_id
order by staff_id;

--Задание 3
select customer_id as "Идентификатор пользователя", count(*) as "количество аренд" from rental 
where rental_date >= '2005-06-10' and rental_date < '2005-06-13'
group by customer_id
having count(*) > 3
order by count(*) desc 
limit 3;


