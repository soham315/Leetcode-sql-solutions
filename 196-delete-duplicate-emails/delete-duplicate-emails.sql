-- -- DELETE FROM Person
-- -- WHERE id NOT IN (
-- --     SELECT min_id
-- --     FROM (
-- --         SELECT MIN(id) AS min_id
-- --         FROM Person
-- --         GROUP BY email
--     ) AS keepers
-- );


with CTE AS
(Select * , row_number() over(partition by email order by id) as rnk
from Person)

Delete from person where id in
(select id from CTE where rnk>1)

