USE PersonalFinanceDB

ALTER TABLE IncomeBaseAmounts ADD UserId INT NOT NULL;

ALTER TABLE IncomeBaseAmounts
ADD CONSTRAINT FK_IncomeBaseAmounts_Users
FOREIGN KEY (UserId) REFERENCES Users(Id);

ALTER TABLE IncomeBaseAmounts
ADD CreatedAt DATETIME NOT NULL DEFAULT GETDATE();
