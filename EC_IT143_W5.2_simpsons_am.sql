/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_simpsons_am.sql
PURPOSE: Answer four stakeholder and classmate questions using the Simpsons household/corporate finance database

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   AMOGAMBI      1. Built this script for EC IT143 Assignment 5.2 (My Communities Analysis)


RUNTIME: 
1s

NOTES: 
This script answers four analytical questions for the Simpsons database by querying and joining
dbo.Family_Data, dbo.Planet_Express, and dbo.FBS_Viza_Costmo.
Questions 1-3 were authored by Andrew Anyona Mogambi, and Question 4 was authored by classmate
Oghenerukevwe Precious Ukpebitere.
 
******************************************************************************************************************/

USE Simpsons;
GO

-- Q1 (Author: Andrew Anyona Mogambi): Which company departments generate the highest total spending on Planet Express corporate cards? Please join the employee directory with the Planet Express ledger to display the department name, employee job title, transaction count, and total amount spent so we can enforce department budget limits.
-- A1: Let's join dbo.Family_Data with dbo.Planet_Express on card member name to aggregate transaction counts and total spending by department and job title...

SELECT fd.Department AS department_name
     , fd.Job_Title AS job_title
     , COUNT(pe.Date) AS transaction_count
     , SUM(pe.Amount) AS total_amount_spent
  FROM dbo.Family_Data AS fd
       INNER JOIN dbo.Planet_Express AS pe
          ON UPPER(LTRIM(RTRIM(fd.Name))) = UPPER(LTRIM(RTRIM(pe.Card_Member)))
 GROUP BY fd.Department
        , fd.Job_Title
 ORDER BY total_amount_spent DESC;


-- Q2 (Author: Andrew Anyona Mogambi): How much combined money has each employee charged across both the FBS Viza Costmo and Planet Express credit cards? Please match member names across the family employee table and both card ledgers to list each employee's name, department, and combined debit totals.
-- A2: Let's combine debit charges from dbo.FBS_Viza_Costmo and transaction amounts from dbo.Planet_Express using UNION ALL, then join to dbo.Family_Data to show combined card charges per employee...

WITH CombinedCardCharges
     AS (SELECT UPPER(LTRIM(RTRIM(Member_Name))) AS normalized_name
              , 'FBS Viza Costmo' AS card_source
              , ISNULL(Debit, 0) AS charge_amount
           FROM dbo.FBS_Viza_Costmo
          WHERE ISNULL(Debit, 0) > 0
         UNION ALL
         SELECT UPPER(LTRIM(RTRIM(Card_Member))) AS normalized_name
              , 'Planet Express' AS card_source
              , ISNULL(Amount, 0) AS charge_amount
           FROM dbo.Planet_Express
          WHERE ISNULL(Amount, 0) > 0)
     SELECT fd.Name AS employee_name
          , fd.Department AS department_name
          , COUNT(c.charge_amount) AS total_transactions
          , SUM(c.charge_amount) AS combined_debit_total
       FROM dbo.Family_Data AS fd
            INNER JOIN CombinedCardCharges AS c
               ON UPPER(LTRIM(RTRIM(fd.Name))) = c.normalized_name
      GROUP BY fd.Name
             , fd.Department
      ORDER BY combined_debit_total DESC;


-- Q3 (Author: Andrew Anyona Mogambi): What are the top three spending categories by dollar amount on Planet Express cards, and which managers oversee those spenders? Please combine employee manager details with Planet Express transaction categories and amounts so accounts payable can review vendor concentration and approval workflows.
-- A3: Let's join dbo.Planet_Express with dbo.Family_Data to calculate the top three spending categories and display the managers overseeing the employees with charges in those categories...

WITH TopThreeCategories
     AS (SELECT TOP (3) Category
                      , SUM(Amount) AS category_total_spend
           FROM dbo.Planet_Express
          GROUP BY Category
          ORDER BY SUM(Amount) DESC)
     SELECT ttc.Category AS spending_category
          , ttc.category_total_spend
          , ISNULL(fd.Manager, 'No Manager Listed') AS overseeing_manager
          , COUNT(pe.Date) AS manager_team_transactions
          , SUM(pe.Amount) AS manager_team_category_spend
       FROM TopThreeCategories AS ttc
            INNER JOIN dbo.Planet_Express AS pe
               ON ttc.Category = pe.Category
            LEFT JOIN dbo.Family_Data AS fd
              ON UPPER(LTRIM(RTRIM(pe.Card_Member))) = UPPER(LTRIM(RTRIM(fd.Name)))
      GROUP BY ttc.Category
             , ttc.category_total_spend
             , fd.Manager
      ORDER BY ttc.category_total_spend DESC
             , manager_team_category_spend DESC;


-- Q4 (Author: Oghenerukevwe Precious Ukpebitere): What is the total credit card spending by category?
-- A4: Let's group the transactions in dbo.Planet_Express by Category to summarize transaction volume and total spending across every recorded expense category...

SELECT pe.Category AS spending_category
     , COUNT(*) AS transaction_count
     , SUM(pe.Amount) AS total_spending
  FROM dbo.Planet_Express AS pe
 GROUP BY pe.Category
 ORDER BY total_spending DESC;