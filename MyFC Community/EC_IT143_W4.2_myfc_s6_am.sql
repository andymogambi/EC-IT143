-- Q: How many total players are in the MyFC player dimension table?

-- A: Let's count the total player records in dbo.tblPlayerDim to find out...

-- 1) Reload data

TRUNCATE TABLE dbo.t_myfc_players;

INSERT INTO dbo.t_myfc_players
       SELECT v.player_group
            , v.total_players
         FROM dbo.v_myfc_players_load AS v;

-- 2) Review results

SELECT t.*
  FROM dbo.t_myfc_players AS t;