# Write your MySQL query statement below
with CTE as(
select d.name as department,e.name as Employee,e.salary as salary ,
dense_rank() over(partition by d.name order by salary desc) as rnk
from employee e
left join department d
on e.departmentId = d.id
)

select department , employee , salary from CTE where rnk<=3














