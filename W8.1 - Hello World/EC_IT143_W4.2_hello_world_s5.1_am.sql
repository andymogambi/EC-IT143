-- Q: How many total customers are in the W3Schools customers table?

-- A: Let's count the total rows in dbo.t_w3_schools_customers to find out...

SELECT v.customer_group
     , v.total_customers
  INTO dbo.t_w3_customers
  FROM dbo.v_w3_customers_load AS v;