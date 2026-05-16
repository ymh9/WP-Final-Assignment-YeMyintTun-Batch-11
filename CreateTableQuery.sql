CREATE TABLE [Role] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY,
    [RoleDescription] VARCHAR(100) NOT NULL UNIQUE, 
    [ProgramPermission] VARCHAR(255) NOT NULL DEFAULT 'A', 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE()
);

CREATE TABLE [Person] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [PersonNo] VARCHAR(20) UNIQUE NOT NULL, 
    [PersonType] CHAR(1) NOT NULL CHECK ([PersonType] IN ('D', 'N', 'O', 'A')), 
    [FullName] VARCHAR(255) NOT NULL, 
    [Qualification] VARCHAR(100), 
    [Specializing] VARCHAR(100), 
    [StreetName] VARCHAR(100), 
    [Block] VARCHAR(50), 
    [Township] VARCHAR(100), 
    [City] VARCHAR(100), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE() 
);

-- UPDATED USER TABLE WITH PASSWORD COLUMN
CREATE TABLE [User] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [UserCode] VARCHAR(50) UNIQUE NOT NULL, 
    [PersonNo] VARCHAR(20) UNIQUE NOT NULL REFERENCES [Person]([PersonNo]), 
    [Password] VARCHAR(500) NOT NULL,
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE() 
);

CREATE TABLE [UserRole] ( 
    [UserID] INT REFERENCES [User]([ID]), 
    [RoleID] INT REFERENCES [Role]([ID]), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    PRIMARY KEY ([UserID], [RoleID]) 
);

CREATE TABLE [Program] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [ProgramName] VARCHAR(100) NOT NULL, 
    [Route] VARCHAR(100) NOT NULL, 
    [Params] NVARCHAR(MAX), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE() 
);

CREATE TABLE [ProgramRole] ( 
    [ProgramID] INT REFERENCES [Program]([ID]), 
    [RoleID] INT REFERENCES [Role]([ID]), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    PRIMARY KEY ([ProgramID], [RoleID]) 
);

CREATE TABLE [Patient] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [PatientNo] VARCHAR(20) UNIQUE NOT NULL, 
    [FullName] VARCHAR(255) NOT NULL, 
    [DOB] DATE, 
    [Age] INT, 
    [Sex] CHAR(1) CHECK ([Sex] IN ('M', 'F', 'O')), 
    [BloodGroup] VARCHAR(5), 
    [Alergy] NVARCHAR(MAX), 
    [FatherName] VARCHAR(255), 
    [SpouseName] VARCHAR(255), 
    [StreetName] VARCHAR(100), 
    [Block] VARCHAR(50), 
    [Township] VARCHAR(100), 
    [City] VARCHAR(100), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE()
);

CREATE TABLE [CostRate] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [CostCode] VARCHAR(50) UNIQUE NOT NULL, 
    [CostName] VARCHAR(100) NOT NULL, 
    [CostAmount] NUMERIC(10, 2) NOT NULL, 
    [CostType] VARCHAR(50) NOT NULL CHECK ([CostType] IN ('LAB', 'OPD', 'OT', 'IP', 'Doctor', 'Nurse', 'OtherIncome', 'OtherExpense')), 
    [IorE] CHAR(1) NOT NULL CHECK ([IorE] IN ('I', 'E')), 
    [AccountCode] VARCHAR(50), 
    [RegisteredSince] DATETIME2 NOT NULL DEFAULT GETDATE() 
);

CREATE TABLE [IncomeBill] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DateTime] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    [PatientNo] VARCHAR(20) NOT NULL REFERENCES [Patient]([PatientNo]), 
    [TotalAmount] NUMERIC(10, 2) NOT NULL, 
    [OperatorNo] VARCHAR(20) NOT NULL REFERENCES [Person]([PersonNo]), 
    [IsPosted] BIT DEFAULT 0, 
    [IsVoided] BIT DEFAULT 0,
    [PostedDate] DATE 
);

CREATE TABLE [IncomeBillItem] ( 
    [ID] BIGINT IDENTITY(1,1) PRIMARY KEY, 
    [IncomeBillID] INT NOT NULL REFERENCES [IncomeBill]([ID]), 
    [CostCode] VARCHAR(50) NOT NULL REFERENCES [CostRate]([CostCode]), 
    [Amount] NUMERIC(10, 2) NOT NULL, 
    UNIQUE ([IncomeBillID], [CostCode])
);

CREATE TABLE [ExpenseBill] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DateTime] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    [PatientNo] VARCHAR(20) REFERENCES [Patient]([PatientNo]), 
    [TotalAmount] NUMERIC(10, 2) NOT NULL,
    [OperatorNo] VARCHAR(20) NOT NULL REFERENCES [Person]([PersonNo]), 
    [IsPosted] BIT DEFAULT 0, 
    [IsVoided] BIT DEFAULT 0,
    [PostedDate] DATE 
);

CREATE TABLE [ExpenseBillItem] ( 
    [ID] BIGINT IDENTITY(1,1) PRIMARY KEY, 
    [ExpenseBillID] INT NOT NULL REFERENCES [ExpenseBill]([ID]), 
    [CostCode] VARCHAR(50) NOT NULL REFERENCES [CostRate]([CostCode]), 
    [Amount] NUMERIC(10, 2) NOT NULL, 
    UNIQUE ([ExpenseBillID], [CostCode]) 
);

CREATE TABLE [PostingTransaction] ( 
    [PDATE] DATE DEFAULT GETDATE(), 
    [AccountCode] VARCHAR(50) NOT NULL, 
    [Total] NUMERIC(10, 2) NOT NULL, 
    [OperatorNo] VARCHAR(20) NOT NULL REFERENCES [Person]([PersonNo]),
    [CheckedPersonNo] VARCHAR(20) REFERENCES [Person]([PersonNo]), 
    PRIMARY KEY ([PDATE], [AccountCode], [OperatorNo]) 
);

CREATE TABLE [PatientVital] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [BP] VARCHAR(20), 
    [Oximeter] NUMERIC(5, 2), 
    [Weight] NUMERIC(5, 2), 
    [RespRate] INT, 
    [Height] NUMERIC(5, 2), 
    [DateTime] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    [OperatorNo] VARCHAR(20) NOT NULL REFERENCES [Person]([PersonNo]) 
);

CREATE TABLE [PatientCheckInOut] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DateTime] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    [PatientNo] VARCHAR(20) NOT NULL REFERENCES [Patient]([PatientNo]),
    [PatientVitalID] INT REFERENCES [PatientVital]([ID]), 
    [DoctorNo] VARCHAR(20) REFERENCES [Person]([PersonNo]), 
    [CIN_TIME] TIME NOT NULL, 
    [COUT_TIME] TIME, 
    [isServed] BIT DEFAULT 0, 
    [isBilled] BIT DEFAULT 0 
);

CREATE TABLE [PatientDocument] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DocumentContent] VARBINARY(MAX), 
    [DocumentType] VARCHAR(50) 
);

CREATE TABLE [PatientLabRecord] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DateTime] DATETIME2 NOT NULL DEFAULT GETDATE(), 
    [DoctorNo] VARCHAR(20) REFERENCES [Person]([PersonNo]),
    [IncomeBillID] INT REFERENCES [IncomeBill]([ID]), 
    [isCollected] BIT DEFAULT 0, 
    [PatientDocumentID] INT REFERENCES [PatientDocument]([ID]) 
);

CREATE TABLE [ClinicDocument] ( 
    [ID] INT IDENTITY(1,1) PRIMARY KEY, 
    [DocumentContent] VARBINARY(MAX), 
    [DocumentName] VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE [TicketHeader] ( 
    [ClinicName] VARCHAR(100) NOT NULL, 
    [HeaderLine1] VARCHAR(255), 
    [HeaderLine2] VARCHAR(255), 
    [HeaderLine3] VARCHAR(255), 
    [LabOPD] CHAR(3) NOT NULL CHECK ([LabOPD] IN ('LAB', 'OPD')),
    PRIMARY KEY ([ClinicName], [LabOPD]) 
);

CREATE TABLE [TicketFooter] ( 
    [ClinicName] VARCHAR(100) NOT NULL, 
    [FooterLine1] VARCHAR(255), 
    [FooterLine2] VARCHAR(255), 
    [FooterLine3] VARCHAR(255), 
    [LabOPD] CHAR(3) NOT NULL CHECK ([LabOPD] IN ('LAB', 'OPD')),
    PRIMARY KEY ([ClinicName], [LabOPD]) 
);