-- Q: How many total players are in the MyFC player dimension table?

-- A: Let's count the total player records in dbo.tblPlayerDim to find out...

SELECT v.player_group
     , v.total_players
  INTO dbo.t_myfc_players
  FROM dbo.v_myfc_players_load AS v;