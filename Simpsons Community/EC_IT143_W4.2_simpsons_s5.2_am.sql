DROP TABLE IF EXISTS dbo.t_simpsons_viza;
GO

CREATE TABLE dbo.t_simpsons_viza
(ledger_name        VARCHAR(50) NOT NULL,
 total_transactions INT NOT NULL
                        DEFAULT 0,
 CONSTRAINT PK_t_simpsons_viza PRIMARY KEY CLUSTERED(ledger_name ASC)
);
GO