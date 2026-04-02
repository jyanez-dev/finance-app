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