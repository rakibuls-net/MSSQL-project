USE [master]
GO
/****** Object:  Database [ContactManagementSystem]    Script Date: 10/14/2025 12:05:20 PM ******/
CREATE DATABASE [ContactManagementSystem]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'ContactManagementSystem', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.RAKIBUL\MSSQL\DATA\ContactManagementSystem.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'ContactManagementSystem_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.RAKIBUL\MSSQL\DATA\ContactManagementSystem_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [ContactManagementSystem] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ContactManagementSystem].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ContactManagementSystem] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET ARITHABORT OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ContactManagementSystem] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ContactManagementSystem] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET  ENABLE_BROKER 
GO
ALTER DATABASE [ContactManagementSystem] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ContactManagementSystem] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET RECOVERY FULL 
GO
ALTER DATABASE [ContactManagementSystem] SET  MULTI_USER 
GO
ALTER DATABASE [ContactManagementSystem] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ContactManagementSystem] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ContactManagementSystem] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ContactManagementSystem] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ContactManagementSystem] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ContactManagementSystem] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'ContactManagementSystem', N'ON'
GO
ALTER DATABASE [ContactManagementSystem] SET QUERY_STORE = ON
GO
ALTER DATABASE [ContactManagementSystem] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [ContactManagementSystem]
GO
/****** Object:  Table [dbo].[ContactCategories]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactCategories](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](255) NULL,
	[CreatedDate] [datetime2](7) NULL,
	[IsActive] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Contacts]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Contacts](
	[ContactID] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NULL,
	[MiddleName] [nvarchar](50) NULL,
	[DisplayName] [nvarchar](150) NULL,
	[CompanyName] [nvarchar](100) NULL,
	[JobTitle] [nvarchar](100) NULL,
	[Department] [nvarchar](100) NULL,
	[CategoryID] [int] NULL,
	[DateOfBirth] [date] NULL,
	[Gender] [char](1) NULL,
	[MaritalStatus] [nvarchar](20) NULL,
	[Nationality] [nvarchar](50) NULL,
	[Language] [nvarchar](50) NULL,
	[ProfilePicture] [nvarchar](255) NULL,
	[Notes] [nvarchar](max) NULL,
	[IsActive] [bit] NULL,
	[IsFavorite] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
	[ModifiedDate] [datetime2](7) NULL,
	[CreatedBy] [int] NULL,
	[ModifiedBy] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[ContactID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_ContactDetails]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_ContactDetails] AS
SELECT 
    c.ContactID,
    c.FirstName,
    c.LastName,
    c.DisplayName,
    c.CompanyName,
    c.JobTitle,
    cc.CategoryName,
    c.IsActive,
    c.IsFavorite,
    c.CreatedDate
FROM Contacts c
LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID;
GO
/****** Object:  Table [dbo].[PhoneNumbers]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhoneNumbers](
	[PhoneID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[PhoneType] [nvarchar](20) NOT NULL,
	[PhoneNumber] [nvarchar](20) NOT NULL,
	[CountryCode] [nvarchar](5) NULL,
	[Extension] [nvarchar](10) NULL,
	[IsPrimary] [bit] NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[PhoneID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EmailAddresses]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EmailAddresses](
	[EmailID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[EmailType] [nvarchar](20) NOT NULL,
	[EmailAddress] [nvarchar](255) NOT NULL,
	[IsPrimary] [bit] NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[EmailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_ContactSummary]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vw_ContactSummary] AS
SELECT 
    c.ContactID,
    c.FirstName + ' ' + ISNULL(c.LastName, '') AS FullName,
    c.CompanyName,
    c.JobTitle,
    p.PhoneNumber AS PrimaryPhone,
    e.EmailAddress AS PrimaryEmail,
    cc.CategoryName
FROM Contacts c
LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID
LEFT JOIN PhoneNumbers p ON c.ContactID = p.ContactID AND p.IsPrimary = 1
LEFT JOIN EmailAddresses e ON c.ContactID = e.ContactID AND e.IsPrimary = 1
WHERE c.IsActive = 1;
GO
/****** Object:  Table [dbo].[Addresses]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Addresses](
	[AddressID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[AddressType] [nvarchar](20) NOT NULL,
	[Street1] [nvarchar](255) NULL,
	[Street2] [nvarchar](255) NULL,
	[City] [nvarchar](100) NULL,
	[State] [nvarchar](100) NULL,
	[PostalCode] [nvarchar](20) NULL,
	[Country] [nvarchar](100) NULL,
	[IsPrimary] [bit] NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[AddressID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactDocuments]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactDocuments](
	[DocumentID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[DocumentName] [nvarchar](255) NOT NULL,
	[DocumentType] [nvarchar](50) NULL,
	[FilePath] [nvarchar](500) NULL,
	[FileSize] [bigint] NULL,
	[MimeType] [nvarchar](100) NULL,
	[UploadedDate] [datetime2](7) NULL,
	[UploadedBy] [int] NULL,
	[IsActive] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[DocumentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactGroupMembers]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactGroupMembers](
	[MemberID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[GroupID] [int] NOT NULL,
	[AddedDate] [datetime2](7) NULL,
	[AddedBy] [int] NULL,
	[IsActive] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[MemberID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[ContactID] ASC,
	[GroupID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactGroups]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactGroups](
	[GroupID] [int] IDENTITY(1,1) NOT NULL,
	[GroupName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](255) NULL,
	[CreatedDate] [datetime2](7) NULL,
	[CreatedBy] [int] NULL,
	[IsActive] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[GroupID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactInteractions]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactInteractions](
	[InteractionID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[InteractionType] [nvarchar](50) NOT NULL,
	[Subject] [nvarchar](255) NULL,
	[Description] [nvarchar](max) NULL,
	[InteractionDate] [datetime2](7) NOT NULL,
	[Duration] [int] NULL,
	[Location] [nvarchar](255) NULL,
	[CreatedDate] [datetime2](7) NULL,
	[CreatedBy] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[InteractionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactTasks]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactTasks](
	[TaskID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[TaskTitle] [nvarchar](255) NOT NULL,
	[TaskDescription] [nvarchar](max) NULL,
	[TaskType] [nvarchar](50) NULL,
	[Priority] [nvarchar](20) NULL,
	[Status] [nvarchar](20) NULL,
	[DueDate] [datetime2](7) NULL,
	[CompletedDate] [datetime2](7) NULL,
	[CreatedDate] [datetime2](7) NULL,
	[CreatedBy] [int] NULL,
	[ModifiedDate] [datetime2](7) NULL,
	[ModifiedBy] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[TaskID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SocialMediaLinks]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SocialMediaLinks](
	[SocialID] [int] IDENTITY(1,1) NOT NULL,
	[ContactID] [int] NOT NULL,
	[Platform] [nvarchar](50) NOT NULL,
	[ProfileURL] [nvarchar](255) NULL,
	[Username] [nvarchar](100) NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[SocialID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserID] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](255) NOT NULL,
	[PasswordHash] [nvarchar](255) NOT NULL,
	[FirstName] [nvarchar](50) NULL,
	[LastName] [nvarchar](50) NULL,
	[Role] [nvarchar](50) NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [datetime2](7) NULL,
	[LastLoginDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Addresses] ADD  DEFAULT ((0)) FOR [IsPrimary]
GO
ALTER TABLE [dbo].[Addresses] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Addresses] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[ContactCategories] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[ContactCategories] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[ContactDocuments] ADD  DEFAULT (getdate()) FOR [UploadedDate]
GO
ALTER TABLE [dbo].[ContactDocuments] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[ContactGroupMembers] ADD  DEFAULT (getdate()) FOR [AddedDate]
GO
ALTER TABLE [dbo].[ContactGroupMembers] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[ContactGroups] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[ContactGroups] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[ContactInteractions] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Contacts] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Contacts] ADD  DEFAULT ((0)) FOR [IsFavorite]
GO
ALTER TABLE [dbo].[Contacts] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Contacts] ADD  DEFAULT (getdate()) FOR [ModifiedDate]
GO
ALTER TABLE [dbo].[ContactTasks] ADD  DEFAULT ('Medium') FOR [Priority]
GO
ALTER TABLE [dbo].[ContactTasks] ADD  DEFAULT ('Pending') FOR [Status]
GO
ALTER TABLE [dbo].[ContactTasks] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[ContactTasks] ADD  DEFAULT (getdate()) FOR [ModifiedDate]
GO
ALTER TABLE [dbo].[EmailAddresses] ADD  DEFAULT ((0)) FOR [IsPrimary]
GO
ALTER TABLE [dbo].[EmailAddresses] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[EmailAddresses] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[PhoneNumbers] ADD  DEFAULT ((0)) FOR [IsPrimary]
GO
ALTER TABLE [dbo].[PhoneNumbers] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[PhoneNumbers] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[SocialMediaLinks] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[SocialMediaLinks] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ('User') FOR [Role]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Addresses]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ContactDocuments]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ContactGroupMembers]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ContactGroupMembers]  WITH CHECK ADD FOREIGN KEY([GroupID])
REFERENCES [dbo].[ContactGroups] ([GroupID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ContactInteractions]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Contacts]  WITH CHECK ADD FOREIGN KEY([CategoryID])
REFERENCES [dbo].[ContactCategories] ([CategoryID])
GO
ALTER TABLE [dbo].[ContactTasks]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[EmailAddresses]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
GO
ALTER TABLE [dbo].[PhoneNumbers]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
GO
ALTER TABLE [dbo].[SocialMediaLinks]  WITH CHECK ADD FOREIGN KEY([ContactID])
REFERENCES [dbo].[Contacts] ([ContactID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Contacts]  WITH CHECK ADD CHECK  (([Gender]='O' OR [Gender]='F' OR [Gender]='M'))
GO
/****** Object:  StoredProcedure [dbo].[sp_GetContactDetails]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_GetContactDetails]
    @ContactID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Basic Contact Info
    SELECT * FROM Contacts WHERE ContactID = @ContactID;
    
    -- Phone Numbers
    SELECT * FROM PhoneNumbers WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Email Addresses
    SELECT * FROM EmailAddresses WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Addresses
    SELECT * FROM Addresses WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Social Media
    SELECT * FROM SocialMediaLinks WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Recent Interactions (Last 10)
    SELECT TOP 10 * FROM ContactInteractions 
    WHERE ContactID = @ContactID 
    ORDER BY InteractionDate DESC;  -- z-a  a-z
    
    -- Pending Tasks
    SELECT * FROM ContactTasks 
    WHERE ContactID = @ContactID AND Status = 'Pending'
    ORDER BY DueDate;
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_SearchContacts]    Script Date: 10/14/2025 12:05:20 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_SearchContacts]
    @SearchTerm NVARCHAR(255) = '',
    @CategoryID INT = NULL,
    @GroupID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT DISTINCT
        c.ContactID,
        c.FirstName,
        c.LastName,
        c.FirstName + ' ' + ISNULL(c.LastName, '') AS FullName,
        c.CompanyName,
        c.JobTitle,
        cc.CategoryName,
        p.PhoneNumber,
        e.EmailAddress
    FROM Contacts c
    LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID
    LEFT JOIN ContactGroupMembers cgm ON c.ContactID = cgm.ContactID
    LEFT JOIN PhoneNumbers p ON c.ContactID = p.ContactID AND p.IsPrimary = 1
    LEFT JOIN EmailAddresses e ON c.ContactID = e.ContactID AND e.IsPrimary = 1
    WHERE c.IsActive = 1
        AND (@SearchTerm = '' OR 
             c.FirstName LIKE '%' + @SearchTerm + '%' OR
             c.LastName LIKE '%' + @SearchTerm + '%' OR
             c.CompanyName LIKE '%' + @SearchTerm + '%' OR
             p.PhoneNumber LIKE '%' + @SearchTerm + '%' OR
             e.EmailAddress LIKE '%' + @SearchTerm + '%')
        AND (@CategoryID IS NULL OR c.CategoryID = @CategoryID)
        AND (@GroupID IS NULL OR cgm.GroupID = @GroupID)
    ORDER BY c.FirstName, c.LastName;
END;
GO
USE [master]
GO
ALTER DATABASE [ContactManagementSystem] SET  READ_WRITE 
GO
