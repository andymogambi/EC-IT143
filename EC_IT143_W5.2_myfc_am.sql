/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_myfc_am.sql
PURPOSE: Answer four stakeholder and classmate questions using the MyFC soccer management database

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2026   AMOGAMBI      1. Built this script for EC IT143 Assignment 5.2 (My Communities Analysis)
1.1     12/01/2026   AMOGAMBI      2. Updated Q2 join column to f.as_of_date = d.day_date


RUNTIME: 
1s

NOTES: 
This script answers four analytical questions for the MyFC database by joining dimension and fact tables
(dbo.tblPlayerDim, dbo.tblPlayerFact, dbo.tblPositionDim, dbo.tblTeamDim, and dbo.DateDim).
Questions 1-3 were authored by Andrew Anyona Mogambi, and Question 4 was authored by classmate Nathaniel Neyor, II.
 
******************************************************************************************************************/

USE MyFC;
GO

-- Q1 (Author: Andrew Anyona Mogambi): Which player positions carry the highest total monthly salary expense across our club? Please show the position name, target roster count, active player count, and total monthly salary from the position, player, and salary fact tables so we can evaluate budget allocation.
-- A1: Let's join dbo.tblPositionDim, dbo.tblPlayerDim, and dbo.tblPlayerFact to compare each position's target headcount against its active player count and total monthly payroll...

SELECT pos.p_name AS position_name
     , pos.p_target AS target_roster_count
     , COUNT(DISTINCT p.pl_id) AS active_player_count
     , SUM(f.mtd_salary) AS total_monthly_salary
  FROM dbo.tblPositionDim AS pos
       LEFT JOIN dbo.tblPlayerDim AS p
         ON pos.p_id = p.p_id
       LEFT JOIN dbo.tblPlayerFact AS f
         ON p.pl_id = f.pl_id
 GROUP BY pos.p_name
        , pos.p_target
 ORDER BY total_monthly_salary DESC;


-- Q2 (Author: Andrew Anyona Mogambi): How did our total club payroll spending change each month throughout the recorded season? Please combine the calendar month name and year from the date dimension with summed monthly salaries from the player fact table so finance can forecast seasonal cash flow requirements.
-- A2: Let's join dbo.tblPlayerFact with dbo.DateDim on the reporting date (as_of_date) to aggregate total monthly salary expenses chronologically across the season...

SELECT d.year_number AS calendar_year
     , d.month_number
     , d.month_name
     , SUM(f.mtd_salary) AS total_club_payroll
  FROM dbo.tblPlayerFact AS f
       INNER JOIN dbo.DateDim AS d
          ON f.as_of_date = d.day_date
 GROUP BY d.year_number
        , d.month_number
        , d.month_name
 ORDER BY d.year_number ASC
        , d.month_number ASC;


-- Q3 (Author: Andrew Anyona Mogambi): Who are the top five highest-paid players on each team roster, and what jersey numbers do they wear? Please join the team, player, and salary fact tables to display the team code, player full name, jersey number, and monthly salary for coaching staff review.
-- A3: Let's use a Common Table Expression (CTE) with DENSE_RANK() partitioned by team code across dbo.tblTeamDim, dbo.tblPlayerDim, and dbo.tblPlayerFact to list the top five earners on every team...

WITH RankedTeamSalaries
     AS (SELECT t.t_code AS team_code
              , p.pl_name AS player_full_name
              , p.pl_num AS jersey_number
              , SUM(f.mtd_salary) AS total_salary
              , DENSE_RANK() OVER(PARTITION BY t.t_code ORDER BY SUM(f.mtd_salary) DESC) AS salary_rank
           FROM dbo.tblTeamDim AS t
                INNER JOIN dbo.tblPlayerDim AS p
                   ON t.t_id = p.t_id
                INNER JOIN dbo.tblPlayerFact AS f
                   ON p.pl_id = f.pl_id
          GROUP BY t.t_code
                 , p.pl_name
                 , p.pl_num)
     SELECT team_code
          , salary_rank
          , player_full_name
          , jersey_number
          , total_salary
       FROM RankedTeamSalaries
      WHERE salary_rank <= 5
      ORDER BY team_code ASC
             , salary_rank ASC
             , player_full_name ASC;


-- Q4 (Author: Nathaniel Neyor, II): Which team has the highest average player salary?
-- A4: Let's join dbo.tblTeamDim, dbo.tblPlayerDim, and dbo.tblPlayerFact to calculate the average monthly player salary per team and sort from highest to lowest...

SELECT t.t_code AS team_code
     , COUNT(DISTINCT p.pl_id) AS total_players
     , AVG(f.mtd_salary) AS average_player_salary
     , SUM(f.mtd_salary) AS total_team_salary
  FROM dbo.tblTeamDim AS t
       INNER JOIN dbo.tblPlayerDim AS p
          ON t.t_id = p.t_id
       INNER JOIN dbo.tblPlayerFact AS f
          ON p.pl_id = f.pl_id
 GROUP BY t.t_code
 ORDER BY average_player_salary DESC;