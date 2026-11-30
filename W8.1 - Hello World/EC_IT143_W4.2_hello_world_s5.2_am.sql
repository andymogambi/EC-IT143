DROP TABLE IF EXISTS dbo.t_w3_customers;
GO

CREATE TABLE dbo.t_w3_customers
(customer_group  VARCHAR(50) NOT NULL,
 total_customers INT NOT NULL
                     DEFAULT 0,
 CONSTRAINT PK_t_w3_customers PRIMARY KEY CLUSTERED(customer_group ASC)
);
GO