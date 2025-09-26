use company_management_system;
select * from dep;
select * from employees;
# find the employees with  max salary in their respecctive department 
-- with cte_rnk as 
-- (select d.department_id,
-- d.location,
-- rank() over(partition by d.department_id ) as rnk
-- from dep as d)
-- -- left join employees as e
-- -- on d.department_id = e.department_id)
-- select r.department_id, e.name, e.salary, r.location,r.rnk
-- from cte_rnk as r
-- left join employees as e
-- on r.department_id = e.department_id
-- where rnk = 1
-- order by e.salary desc;




with cte_max_salary as 
(select e.department_id , max(e.salary) as max_salary
from employees as  e
group by e.department_id
)
# find the the location of employees who has the higest salary in their respective department
,cte_location as 
(select d.department_name, d.location ,d.department_id,
max(e.salary) over (partition by d.department_id ) as max_salary 
from dep as d
left join employees  as e
on d.department_id = e.department_id
)
# rank employees based on higest salary across all department and thir respective department
# nested cte 
, cte_rnk as 
(select m.department_id,m.max_salary,
dense_rank() over(order by m.max_salary desc) as employee_rnk
from cte_max_salary as m
)
# employee segmentation based on salary
, cte_employee as 
(select cte4.max_salary,
cte4.department_id,
case when cte4.max_salary > 100000 then 'high'
when cte4.max_salary > 50000 then 'medium'
else  'low'
end cte_employee
from cte_max_salary as cte4
)
--  # main query
    select
    c.name as full_name ,
		cte1.max_salary as max_salary,
		 cte1.department_id as dep_id,
		 cte2.location as location, 
         cte2.department_name as  dep_name,
         cte3.employee_rnk as emp_rank,
         cte4.cte_employee
		 from employees as c
	 join cte_max_salary as cte1
	 on c.department_id = cte1.department_id 
	 join cte_location as cte2
	 on c.department_id = cte2.department_id
	 join cte_rnk as cte3
	 on c.department_id = cte3.department_id
     join cte_employee as cte4
     on c.department_id = cte4.department_id 
     order by emp_rank desc;
 