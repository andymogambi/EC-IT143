DROP TABLE IF EXISTS dbo.t_myfc_players;
GO

CREATE TABLE dbo.t_myfc_players
(player_group  VARCHAR(50) NOT NULL,
 total_players INT NOT NULL
                   DEFAULT 0,
 CONSTRAINT PK_t_myfc_players PRIMARY KEY CLUSTERED(player_group ASC)
);
GO