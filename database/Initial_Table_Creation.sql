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

*/