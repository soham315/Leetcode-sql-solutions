-- WITH CTE AS (
--     SELECT
--         product_id,
--         new_price,
--         ROW_NUMBER() OVER (
--             PARTITION BY product_id
--             ORDER BY change_date DESC
--         ) AS rnk
--     FROM Products
--     WHERE change_date <= '2019-08-16'
-- )
-- ,CTE_2 AS(SELECT product_id, new_price AS price
-- FROM CTE
-- WHERE rnk = 1)

-- ,CTE_3 AS(select distinct product_id,10 as price from products where product_id 
-- not in (SELECT product_id from CTE_2))

-- Select product_id,price from CTE_2
-- UNION
-- Select product_id,price from CTE_3


with CTE AS
(select * , row_number() over(partition by product_id order by change_date desc) as product_rank
from Products
where change_date <= '2019-08-16')

,CTE_1 AS
(Select product_id , new_price as price from CTE where product_rank=1)

,CTE_2 AS
(
Select distinct product_id , 10 as price from Products
where product_id not in
(select product_id from CTE_1)
)

Select product_id,price from CTE_1
UNION
Select product_id,price from CTE_2



















