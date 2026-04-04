--8 scripts were created

 --CT_001_Periods

CREATE TABLE Periods (
    Id INT IDENTITY PRIMARY KEY,
    [Year] INT NOT NULL,
    [Month] INT NOT NULL
);

ALTER TABLE Periods
ADD CONSTRAINT CK_Period_Month CHECK ([Month] BETWEEN 1 AND 12);
GO

ALTER TABLE Periods
ADD CONSTRAINT UQ_Period UNIQUE ([Year], [Month]);
GO

--CT_002_Accounts

CREATE TABLE Accounts (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL -- Cash, CreditCard, Debit, etc.
);


--CT_003_Products

CREATE TABLE Products (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(150) NOT NULL
);

--CT_004_Categories

CREATE TABLE Categories (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL -- Fixed, Variable, Essential, etc.
);

--CT_005_ProductCategories

CREATE TABLE ProductCategories (
    ProductId INT NOT NULL,
    CategoryId INT NOT NULL,
    PRIMARY KEY (ProductId, CategoryId),
    FOREIGN KEY (ProductId) REFERENCES Products(Id),
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);


--CT_006_Transactions

CREATE TABLE Transactions (
    Id INT IDENTITY PRIMARY KEY,
    PeriodId INT NOT NULL,
    AccountId INT NOT NULL,
    ProductId INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    TransactionDate DATETIME NOT NULL,
    Notes VARCHAR(255),

    FOREIGN KEY (PeriodId) REFERENCES Periods(Id),
    FOREIGN KEY (AccountId) REFERENCES Accounts(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id)
);

CREATE INDEX IX_Transactions_Date ON Transactions(TransactionDate);
CREATE INDEX IX_Transactions_Period ON Transactions(PeriodId);
CREATE INDEX IX_Transactions_Product ON Transactions(ProductId);

ALTER TABLE Transactions
ADD CONSTRAINT CK_Transactions_Amount CHECK (Amount >= 0);

-- CT_007_IncomeBases

CREATE TABLE IncomeBases (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

-- CT_008_IncomeBaseAmounts

CREATE TABLE IncomeBaseAmounts (
    Id INT IDENTITY PRIMARY KEY,
    IncomeBaseId INT NOT NULL,
    PeriodId INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (IncomeBaseId) REFERENCES IncomeBases(Id),
    FOREIGN KEY (PeriodId) REFERENCES Periods(Id)
);

ALTER TABLE IncomeBaseAmounts
ADD CONSTRAINT UQ_IncomeBase_Period UNIQUE (IncomeBaseId, PeriodId);


CT_009_Users

CREATE TABLE Users (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL
);


--MT_001_Periods

ALTER TABLE Periods ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE() 


--MT_002_Accounts
ALTER TABLE Accounts ADD UserId INT NOT NULL;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE Accounts
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();


--MT_003_Products

USE PersonalFinanceDB

ALTER TABLE Products ADD UserId INT NOT NULL;

ALTER TABLE Products
ADD CONSTRAINT FK_Products_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE Products
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();

--MT_004_Categories

USE PersonalFinanceDB

ALTER TABLE Categories ADD UserId INT NOT NULL;

ALTER TABLE Categories
ADD CONSTRAINT FK_Categories_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE Categories
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();

-- MT_005_Transactions

USE PersonalFinanceDB

ALTER TABLE Transactions ADD UserId INT NOT NULL;

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE Transactions
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();

--MT_006_IncomeBases

USE PersonalFinanceDB

ALTER TABLE IncomeBases ADD UserId INT NOT NULL;

ALTER TABLE IncomeBases
ADD CONSTRAINT FK_IncomeBases_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE IncomeBases
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();


--MT_007_IncomeBaseAmounts

USE PersonalFinanceDB

ALTER TABLE IncomeBaseAmounts ADD UserId INT NOT NULL;

ALTER TABLE IncomeBaseAmounts
ADD CONSTRAINT FK_IncomeBaseAmounts_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE IncomeBaseAmounts
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();


/*
scripts Name
CT_001_Periods
CT_002_Accounts
CT_003_Products
CT_004_Categories
CT_005_ProductCategories
CT_006_Transactions
CT_007_IncomeBases
CT_008_IncomeBaseAmounts

MT_001_Periods
MT_002_Accounts
MT_003_Products
MT_004_Categories
MT_005_Transactions
MT_006_IncomeBases
MT_007_IncomeBaseAmounts

*/