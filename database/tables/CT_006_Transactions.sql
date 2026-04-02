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