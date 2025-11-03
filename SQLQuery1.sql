CREATE DATABASE BankDb;
GO
USE BankDb;
GO

-- === Users Table ===
CREATE TABLE Users (
    UserId       INT IDENTITY(100,1) PRIMARY KEY,
    UName        VARCHAR(50) NOT NULL,
    DoB          DATE NOT NULL,
    UAddress     VARCHAR(100),
    Gender       CHAR(1) NOT NULL CHECK (Gender IN ('M','F','O')),
    Mobile       CHAR(10) NOT NULL UNIQUE,
    Email        VARCHAR(50) NOT NULL UNIQUE,
    PANCard      VARCHAR(10) NOT NULL,
    AadharCard   CHAR(12) NOT NULL,
    LoginPassword VARCHAR(128) NOT NULL,
    TransactionPassword VARCHAR(128) NOT NULL
);

-- === Branch Table ===
CREATE TABLE Branch (
    BranchId     INT IDENTITY(1,1) PRIMARY KEY,
    BranchName   VARCHAR(50) NOT NULL,
    BAddress     VARCHAR(100),
    IFSC_Code    CHAR(12) NOT NULL UNIQUE
);

-- === Staff Table ===
CREATE TABLE Staff (
    EmpId        INT IDENTITY(100000,1) PRIMARY KEY,
    EmpName      VARCHAR(50) NOT NULL,
    EmpRole      VARCHAR(20) NOT NULL,
    EmpMobile    CHAR(10) NOT NULL UNIQUE,
    EmpEmail     VARCHAR(100) NOT NULL UNIQUE,
    EmpPass      VARCHAR(128) NOT NULL, -- store a hash
    BranchId     INT
        REFERENCES Branch(BranchId)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- === Account Table (with AccountStatus) ===
CREATE TABLE Account (
    AccNo         INT IDENTITY(1000000,1) PRIMARY KEY,
    UserId        INT NOT NULL
        FOREIGN KEY REFERENCES Users(UserId)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    AccType       VARCHAR(30) NOT NULL, 
    Balance       DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    DateOfJoining DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    IFSC_Code     CHAR(12) NOT NULL
        FOREIGN KEY REFERENCES Branch(IFSC_Code)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,
    AccountStatus VARCHAR(10) NOT NULL DEFAULT 'Active'
        CHECK (AccountStatus IN ('Active','Closed','Block'))
);

-- === Transactions Table ===
CREATE TABLE Transactions (
    TransacId     BIGINT IDENTITY(1000000000,1) PRIMARY KEY,
    TransacType   VARCHAR(25) NOT NULL
        CHECK (TransacType IN ('Credit','Debit','Transfer')),
    Amount        DECIMAL(18,2) NOT NULL CHECK (Amount > 0),
    TimeStamps    DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TransacStatus VARCHAR(25) NOT NULL
        CHECK (TransacStatus IN ('Pending','Completed','Failed')),
    AccNo       INT
        FOREIGN KEY REFERENCES Account(AccNo)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    ToAcc         INT
        FOREIGN KEY REFERENCES Account(AccNo)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    Comments      VARCHAR(200)
);