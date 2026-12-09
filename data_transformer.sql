create database data_transformer;
use data_transformer;

create table customers (
    customer_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    registration_date date
);

insert into customers values
(1, 'john', 'doe', 'john.doe@gmail.com', '2022-03-15'),
(2, 'jane', 'smith', 'jane.smith@gmail.com', '2021-11-02'),
(3, 'michael', 'brown', 'michael.brown@gmail.com', '2023-01-10'),
(4, 'sarah', 'wilson', 'sarah.wilson@gmail.com', '2022-07-22'),
(5, 'david', 'lee', 'david.lee@gmail.com', '2023-04-18'),
(6, 'emma', 'davis', 'emma.davis@gmail.com', '2021-09-05'),
(7, 'robert', 'taylor', 'robert.taylor@gmail.com', '2022-12-12'),
(8, 'olivia', 'martin', 'olivia.martin@gmail.com', '2023-06-30'),
(9, 'william', 'anderson', 'william.anderson@gmail.com', '2022-05-14'),
(10, 'sophia', 'thomas', 'sophia.thomas@gmail.com', '2023-08-09');

select * from customers;

create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
);

insert into orders values
(101, 1, '2023-01-15', 2500.00),
(102, 2, '2023-02-10', 4500.00),
(103, 3, '2023-03-05', 3200.00),
(104, 1, '2023-04-12', 1800.00),
(105, 4, '2023-05-20', 5600.00),
(106, 5, '2023-06-18', 2900.00),
(107, 6, '2023-07-25', 7200.00),
(108, 2, '2023-08-14', 1500.00),
(109, 7, '2023-09-09', 6300.00),
(110, 8, '2023-10-11', 4100.00),
(111, 3, '2023-11-16', 8500.00),
(112, 9, '2023-12-22', 2700.00),
(113, 10, '2024-01-08', 9200.00),
(114, 5, '2024-02-19', 3800.00),
(115, 8, '2024-03-25', 5100.00);

select * from orders;

create table employees (
    employee_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    department varchar(50),
    salary decimal(10,2),
    joining_date date
);

insert into employees values
(201, 'alex', 'johnson', 'sales', 35000.00, '2021-05-10'),
(202, 'lisa', 'miller', 'hr', 42000.00, '2020-08-15'),
(203, 'mark', 'wilson', 'it', 55000.00, '2022-01-20'),
(204, 'anna', 'davis', 'finance', 48000.00, '2021-11-12'),
(205, 'james', 'brown', 'sales', 38000.00, '2023-03-05'),
(206, 'sophia', 'taylor', 'it', 62000.00, '2019-06-18'),
(207, 'ryan', 'martin', 'hr', 39000.00, '2022-09-25'),
(208, 'emma', 'thomas', 'finance', 51000.00, '2020-02-14'),
(209, 'daniel', 'lee', 'it', 58000.00, '2023-07-01'),
(210, 'olivia', 'clark', 'sales', 45000.00, '2021-12-08');

select * from employees;

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.total_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id;

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
from customers c
left join orders o
on c.customer_id = o.customer_id;

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
from customers c
right join orders o
on c.customer_id = o.customer_id;

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
from customers c
left join orders o
on c.customer_id = o.customer_id

union

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
from customers c
right join orders o
on c.customer_id = o.customer_id;

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.total_amount
from customers c
join orders o
on c.customer_id = o.customer_id
where o.total_amount > (
    select avg(total_amount)
    from orders
);

select
    employee_id,
    first_name,
    last_name,
    salary
from employees
where salary > (
    select avg(salary)
    from employees
);

select
    order_id,
    order_date,
    year(order_date) as order_year,
    month(order_date) as order_month
from orders;

select
    order_id,
    order_date,
    datediff(curdate(), order_date) as days_difference
from orders;

select
    order_id,
    order_date,
    date_format(order_date, '%d-%b-%Y') as formatted_date
from orders;

select
    employee_id,
    concat(first_name, ' ', last_name) as full_name
from employees;

select
    first_name,
    replace(first_name, 'john', 'jonathan') as updated_name
from customers;

select
    upper(first_name) as first_name,
    lower(last_name) as last_name
from customers;

select
    email,
    trim(email) as cleaned_email
from customers;

select
    order_id,
    order_date,
    total_amount,
    sum(total_amount) over (
        order by order_date, order_id
    ) as running_total
from orders;

select
    order_id,
    total_amount,
    rank() over (
        order by total_amount desc
    ) as order_rank
from orders;

select
    order_id,
    total_amount,
    case
        when total_amount > 1000 then '10%'
        when total_amount > 500 then '5%'
        else '0%'
    end as discount
from orders;

select
    employee_id,
    first_name,
    salary,
    case
        when salary >= 50000 then 'high'
        when salary >= 40000 then 'medium'
        else 'low'
    end as salary_category
from employees;
