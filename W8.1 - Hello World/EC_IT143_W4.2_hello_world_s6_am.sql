-- Q: How many total customers are in the W3Schools customers table?

-- A: Let's count the total rows in dbo.t_w3_schools_customers to find out...

-- 1) Reload data

TRUNCATE TABLE dbo.t_w3_customers;

INSERT INTO dbo.t_w3_customers
       SELECT v.customer_group
            , v.total_customers
         FROM dbo.v_w3_customers_load AS v;

-- 2) Review results

SELECT t.*
  FROM dbo.t_w3_customers AS t;