-- Q: How many total customers are in the W3Schools customers table?

-- A: Let's count the total rows in dbo.t_w3_schools_customers to find out...

SELECT 'W3Schools Customers' AS customer_group
     , COUNT(*) AS total_customers
  FROM dbo.t_w3_schools_customers;