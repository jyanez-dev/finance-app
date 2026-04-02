CREATE TABLE Accounts (
    Id INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL -- Cash, CreditCard, Debit, etc.
);


