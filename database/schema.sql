-- SpeakOut – Anti-Corruption Reporting System
-- SQL Server schema (generated from the project's database model)

IF DB_ID('SpeakDB') IS NULL CREATE DATABASE SpeakDB;
GO
USE SpeakDB;
GO

CREATE TABLE [dbo].[Users] (
    [UserId]       INT            IDENTITY (1, 1) NOT NULL,
    [Name]         NVARCHAR (100) NULL,
    [Email]        NVARCHAR (100) NULL,
    [PasswordHash] NVARCHAR (255) NULL,
    [Role]         NVARCHAR (20)  NULL,
    [CreatedAt]    DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([UserId] ASC),
    UNIQUE NONCLUSTERED ([Email] ASC)
);
GO

CREATE TABLE [dbo].[Reports] (
    [ReportId]         INT            IDENTITY (1, 1) NOT NULL,
    [Title]            NVARCHAR (200) NULL,
    [Description]      NVARCHAR (MAX) NULL,
    [TypeOfCorruption] NVARCHAR (100) NULL,
    [Location]         NVARCHAR (200) NULL,
    [Date]             DATETIME       NULL,
    [Status]           NVARCHAR (50)  DEFAULT ('Pending') NULL,
    [SubmittedBy]      INT            NULL,
    [IsAnonymous]      BIT            DEFAULT ((0)) NULL,
    [CreatedAt]        DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([ReportId] ASC),
    FOREIGN KEY ([SubmittedBy]) REFERENCES [dbo].[Users] ([UserId])
);
GO

CREATE TABLE [dbo].[Comments] (
    [CommentId]   INT            IDENTITY (1, 1) NOT NULL,
    [ReportId]    INT            NULL,
    [UserId]      INT            NULL,
    [CommentText] NVARCHAR (MAX) NULL,
    [Timestamp]   DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([CommentId] ASC),
    FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId]),
    FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([UserId])
);
GO

CREATE TABLE [dbo].[Evidence] (
    [EvidenceId] INT            IDENTITY (1, 1) NOT NULL,
    [ReportId]   INT            NULL,
    [FilePath]   NVARCHAR (300) NULL,
    [FileType]   NVARCHAR (50)  NULL,
    [UploadedAt] DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([EvidenceId] ASC),
    FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId])
);
GO

CREATE TABLE [dbo].[ReportAssignments] (
    [AssignmentId]   INT      IDENTITY (1, 1) NOT NULL,
    [ReportId]       INT      NULL,
    [InvestigatorId] INT      NULL,
    [AssignedAt]     DATETIME DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([AssignmentId] ASC),
    FOREIGN KEY ([InvestigatorId]) REFERENCES [dbo].[Users] ([UserId]),
    FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId])
);
GO

CREATE TABLE [dbo].[ReportHistory] (
    [HistoryId] INT            IDENTITY (1, 1) NOT NULL,
    [ReportId]  INT            NULL,
    [Status]    NVARCHAR (50)  NULL,
    [ChangedBy] INT            NULL,
    [Note]      NVARCHAR (MAX) NULL,
    [Timestamp] DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([HistoryId] ASC),
    FOREIGN KEY ([ChangedBy]) REFERENCES [dbo].[Users] ([UserId]),
    FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId])
);
GO

-- Demo accounts (change these before any real use)
INSERT INTO [dbo].[Users] ([Name],[Email],[PasswordHash],[Role]) VALUES
  ('Demo Admin',        'admin@speakout.test',        'admin123', 'Admin'),
  ('Demo Investigator', 'investigator@speakout.test', 'invest123','Investigator'),
  ('Demo Reporter',     'reporter@speakout.test',     'report123','Reporter');
GO
