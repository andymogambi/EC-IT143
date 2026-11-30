-- Q: How many total transactions are recorded in the FBS Viza Costmo ledger?

-- A: Let's count the total transaction rows in dbo.FBS_Viza_Costmo to find out...

-- 1) Reload data

TRUNCATE TABLE dbo.t_simpsons_viza;

INSERT INTO dbo.t_simpsons_viza
       SELECT v.ledger_name
            , v.total_transactions
         FROM dbo.v_simpsons_viza_load AS v;

-- 2) Review results

SELECT t.*
  FROM dbo.t_simpsons_viza AS t;