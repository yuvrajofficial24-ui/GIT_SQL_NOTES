select * from employess;
select e.first_name,
	e.last_name, d.department_name
from employess as e 
left join department as d
on e.department_id = d.department_id;

 show tables;
 desc projects;
select * from projects;
select * from employee_projects;
select 
	e.emp_id,
    p.project_id,
   p.start_date,p.end_date,
  p.budget
from employee_projects as e
	right join projects as  p
	 on e.project_id = p.project_id;
     
   ## SUB QUERIES
 --   1. Highest Salary Employee
-- Q1: Find the name of the employee who earns the highest salary from the employees table.
SELECT * FROM EMPLOYESS;
SELECT FIRST_NAME  AS NAME,SALARY
FROM EMPLOYESS
WHERE SALARY =(SELECT SALARY 
FROM EMPLOYESS
GROUP BY SALARY
ORDER BY SALARY DESC
LIMIT 1);

-- 2. Products Above Average Price
-- Q2: List the product names and prices for products that are priced above the average price from the products table.
SELECT * FROM CUSTOMERS_ORDERS;
SELECT  ORDER_ID,AMOUNT
FROM CUSTOMERS_ORDERS
WHERE AMOUNT > (SELECT AVG(AMOUNT)
FROM CUSTOMERS_ORDERS
) ORDER BY AMOUNT DESC;

-- 3. Customers with Orders
-- Q3: Show the names of customers who have placed at least one order (using customers and orders tables).
SELECT CUSTOMER_NAME,ORDER_ID
FROM CUSTOMERS_ORDERS
WHERE ORDER_ID > (SELECT COUNT(ORDER_ID)
FROM CUSTOMERS_ORDERS
ORDER BY COUNT(ORDER_ID) DESC
);

SELECT COUNT(ORDER_ID), CUSTOMER_NAME
FROM CUSTOMERS_ORDERS
WHERE ORDER_ID =(SELECT COUNT(ORDER_ID)
FROM CUSTOMERS_ORDERS)
GROUP BY CUSTOMER_NAME
HAVING COUNT(ORDER_ID) > 1
ORDER BY COUNT(ORDER_ID) DESC;



-- 4. Latest Order for Each Customer
-- Q4: Find the order_id, customer_id, and order_date of each customer's most recent order (use a subquery inside WHERE or JOIN).
SELECT* FROM CUSTOMERS_ORDERS;
SELECT ORDER_ID, CUSTOMER_NAME , ORDER_DATE
FROM CUSTOMERS_ORDERS
GROUP BY CUSTOMER_NAME,ORDER_ID,ORDER_DATE
ORDER BY ORDER_DATE DESC;

SELECT ORDER_ID,CUSTOMER_NAME,
ORDER_DATE
FROM CUSTOMERS_ORDERS
WHERE ORDER_DATE = (SELECT ORDER_DATE 
FROM CUSTOMERS_ORDERS
ORDER BY ORDER_DATE DESC);




-- 5. Employees in Same Department as ‘Amit’
-- Q5: Find the names of all employees who work in the same department as the employee named ‘Amit’ (use subquery with WHERE).
 # I CAN'T HAVE  A PREVIEW IN THIS BECASUE OF NOT  HAVING SAME DATA SO I AM WRITNG THIS QUERY LIKE THIS 
 SELECT EMPLOYEE_NAME,DEPARTMENT
 FROM EMPLOYEES
 WHERE DEPARTEMENT = (SELECT EMPLOYEE_NAME
 FROM EMPLOYEES
 WHERE EMPLOYEE_NAME = "AMIT");

SELECT customer_name
FROM customers_ORDERS
WHERE ORDER_ID IN (
  SELECT DISTINCT ORDER_ID FROM CUSTOMERS_ORDERS
);
SELECT * FROM CUSTOMERS_ORDERS;


# SUB QUERIES
-- Q1. Highest Order Amount
-- Find the name and amount of the customer who placed the highest order amount.
SELECT CUSTOMER_NAME
FROM CUSTOMERS_ORDERS
WHERE AMOUNT IN  (SELECT MAX(AMOUNT) FROM CUSTOMERS_ORDERS);


-- Q2. Orders Above Average Amount
-- List all orders where the amount is above the average order amount.
	SELECT ORDER_ID
	FROM CUSTOMERS_ORDERS
WHERE 
AMOUNT >(SELECT AVG(AMOUNT) FROM CUSTOMERS_ORDERS);

SELECT CUSTOMER_NAME,CITY FROM CUSTOMERS_ORDERS
WHERE CITY = "HYDERABAD"
;

-- Q3. Customers from the Same City as 'Ravi'
-- Show names and emails of customers who live in the same city as the customer named 'Ravi'.
SELECT CUSTOMER_NAME, CITY
FROM CUSTOMERS_ORDERS
WHERE CITY = (SELECT CITY 
FROM CUSTOMERS_ORDERS
WHERE CUSTOMER_NAME = "ERIC AYALA");

-- Q4. First Order Placed
-- Find the order ID, customer name, and order date of the earliest order placed in the table.
SELECT CUSTOMER_NAME,ORDER_ID,ORDER_DATE
FROM CUSTOMERS_ORDERS
WHERE ORDER_DATE = (SELECT MIN(ORDER_DATE) FROM CUSTOMERS_ORDERS);



-- Q5. Customers with Duplicate Emails
-- Display all customers who share the same email address with at least one other customer (use subquery).
select 
	email,customer_name
	from customers_orders
    where email in ( select
    email from customers_orders
    group by email
    having count(*) > 1);
    
    SELECT *
FROM CUSTOMERS_ORDERS
WHERE EMAIL IN (
  SELECT EMAIL
  FROM CUSTOMERS_ORDERS
  GROUP BY EMAIL
  HAVING COUNT(*) > 1
);

-- Q1. Top Paying Customer(s)
-- Find the names and emails of customers who placed an order with the highest amount.
select 
		customer_name,email,amount
			from customers_orders
where amount in ( select 
	max(amount) from customers_orders);

-- Q2. Orders Placed on the Same Date as the Earliest Order
-- Get all orders that were placed on the same date as the earliest order.
-- select * 
-- 	from customers_orders
--     where order_date  in (select
--     datediff(order_date,order_date) 
--     from customers_orders);
--     select order_date
    
    SELECT *
FROM customers_orders
WHERE order_date = (
  SELECT MIN(order_date)
  FROM customers_orders
);

    

-- Q3. Customers Who Paid by the Most Used Payment Method
-- Show names and cities of customers who used the most frequently used PAYMENT_METHOD.
select customer_name,city,payment_method
from  customers_orders
where payment_method in (select count(payment_method)
from customers_orders
order by count(payment_method) desc);

-- Q4. Orders Placed from the Same City as the Earliest Order
-- Find the customer names and order IDs from the same city as the earliest order’s customer.
select
	 customer_name,city 
	from customers_orders
	where 
		city in (select min(order_date) from 
		customers_orders
        );


-- Q5. Orders That Match the Average Amount
-- List all order_ids that were placed with the exact average order amount.
select
 order_id,amount
 from customers_orders
 where amount in (select avg(amount)
 from customers_orders);

-- 🔸 Intermediate – Logic & Filtering with Subqueries
-- Q6. Customers with More Than One Order
-- Find all customers who have placed more than one order (based on CUSTOMER_NAME).
select * from customers_orders
where customer_name in (select customer_name
from customers_orders
group by customer_name
having count(*) > 1);



-- Q7. Latest Order by Each Customer
-- For each customer, show their most recent order_id and order_date. (Use a correlated subquery.)
select customer_name, order_date ,order_id
from customers_orders as co
where order_date =  ( select  min(order_date)
from customers_orders  as cs
group by order_date
having cs.order_date = co.order_date);


SELECT customer_name, order_id, amount
FROM customers_orders AS co
WHERE amount = (
  SELECT MAX(amount)
  FROM customers_orders AS sub
  WHERE sub.customer_name = co.customer_name
);

create index idx_order_date on customers_orders (order_date);
create index idx_order_id on customers_orders (order_id);




-- Q8. Customers Whose Order Amount Is Greater Than All Orders from 'Mumbai'
-- Show customer names who placed an order with amount greater than every order placed from 'Mumbai'.

select customer_name, amount
from customers_orders
where amount > (select sum(amount) 
from customers_orders
where city = "mumbai");


-- Q9. Orders That Were Delivered Late
-- Show all orders where DELIVERY_DATE is after ORDER_DATE, and later than the average delivery time.
select deliverY_date,order_date
from customers_orders
where delivery_date > (select  avg(datediff(deliverY_date,order_date ))
from customers_orders);




-- Q10. Customers Who Used Multiple Payment Methods
-- List all customers who used more than one payment method.
select customer_name, payment_method 
from customers_orders
where payment_method in 
(select payment_method 
from customers_orders
group by payment_method
having count(*) > 1);



SELECT *  
FROM customers_orders  
WHERE DATEDIFF(delivery_date, order_date) > (
    SELECT AVG(DATEDIFF(delivery_date, order_date)) FROM customers_orders
);

select *
from 
		(select order_id, amount, avg(amount)over() as avg_amount
        from customers_orders) as cust
        where amount > avg_amount;
        
 select 
 *, rank() over(order by total_amount desc)   as cust_rank
 from 
       ( select customer_name,
        sum(amount) as total_amount
        from customers_orders
        group by customer_name) as cust;
        
select order_id,amount,customer_name,
(select count(*) from customers_orders) as count
from customers_orders;



select * from employess;
select * from department;
--  join subquery
select e.emp_id, concat(e.first_name,"", e.last_name),e.gender,d.department_name, d.department_id
from employess as e
left join (
select department_id,department_name
from department
group by department_id,department_name) as d
on e.department_id = d.department_id ;
-- second query as join
select e.first_name,e.gender,e.emp_id,
d.department_id,d.department_name
from employess as e 
left join department as d
on e.department_id = d.department_id ;




SELECT e.emp_id, e.first_name, d.department_name
FROM employess AS e
JOIN (
    SELECT department_id, department_name
    FROM department
    WHERE department_id IN (
        SELECT department_id
        FROM employess
        GROUP BY department_id
        HAVING COUNT(*) > 1
    )
) AS d
ON e.department_id = d.department_id;
	select 
    order_id,amount
	from customers_orders
where amount >
		(select avg(amount)from customers_orders
        where amount in (select avg(amount) as avg_amount from customers_orders
        ));
        
        
        
        SELECT 
    order_id,
    amount,
    AVG(amount) OVER () AS avg_amount
FROM customers_orders
WHERE amount > (SELECT AVG(amount) FROM customers_orders);
select * from customers_orders;



select * from customers_orders
where order_id not in
(select order_id
from customers_orders
where city ="mumbai");

select * from employess;
select CONCAT(first_name,last_name),salary,gender,EMP_ID
from EMPLOYESS
where gender = "F"
AND SALARY > ANY(select salary from EMPLOYESS where gender = "M"); 

SELECT * ,
(SELECT COUNT(*) FROM EMPLOYESS AS P WHERE P.EMP_ID = E.EMP_ID) AS COUNT
FROM EMPLOYESS AS E;









