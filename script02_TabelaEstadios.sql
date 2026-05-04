BEGIN TRANSACTION;
CREATE TABLE [TB_ESTADIOS] (
    [Id] int NOT NULL IDENTITY,
    [Nome] varchar(200) NULL,
    [Cidade] varchar(200) NULL,
    [Capacidade] int NOT NULL,
    CONSTRAINT [PK_TB_ESTADIOS] PRIMARY KEY ([Id])
);

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_ESTADIOS]'))
    SET IDENTITY_INSERT [TB_ESTADIOS] ON;
INSERT INTO [TB_ESTADIOS] ([Id], [Capacidade], [Cidade], [Nome])
VALUES (1, 49205, 'São Paulo', 'Neo Quimica Arena'),
(2, 66795, 'São Paulo', 'Morumbis'),
(3, 16200, 'Santos', 'Vila Belmiro'),
(4, 78838, 'Rio de Janeiro', 'Maracanã'),
(5, 84000, 'Madrid', 'Santiago Bernabeu'),
(6, 99354, 'Barcelona', 'Camp Nou'),
(7, 20185, 'Gante', 'Ghelamco Arena');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_ESTADIOS]'))
    SET IDENTITY_INSERT [TB_ESTADIOS] OFF;

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20260406111849_MigracaoEstadios', N'10.0.5');

COMMIT;
GO

