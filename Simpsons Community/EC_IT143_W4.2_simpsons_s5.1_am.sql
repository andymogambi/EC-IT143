-- Q: How many total transactions are recorded in the FBS Viza Costmo ledger?

-- A: Let's count the total transaction rows in dbo.FBS_Viza_Costmo to find out...

SELECT v.ledger_name
     , v.total_transactions
  INTO dbo.t_simpsons_viza
  FROM dbo.v_simpsons_viza_load AS v;