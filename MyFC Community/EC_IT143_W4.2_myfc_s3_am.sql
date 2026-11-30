-- Q: How many total players are in the MyFC player dimension table?

-- A: Let's count the total player records in dbo.tblPlayerDim to find out...

SELECT 'MyFC Players' AS player_group
     , COUNT(*) AS total_players
  FROM dbo.tblPlayerDim;