SELECT *
FROM customer_behavior
;

DELETE
FROM customer_behavior
WHERE satisfaction_level = '';

UPDATE customer_behavior
SET discount_applied = LTRIM(discount_applied);

SELECT *
FROM(
SELECT *,
ROW_NUMBER() OVER( PARTITION BY 
customer_id, gender, age, city, membership_type, total_spend, items_purchased, 
average_rating, discount_applied, days_since_last_purchase, satisfaction_level
) AS row_num
FROM customer_behavior) sub
WHERE row_num > 1
LIMIT 0, 1000 ;
----------------------------------------------------------
SELECT *
FROM customer_behavior;