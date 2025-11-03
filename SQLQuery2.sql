create table CustomerDetails (
	CustomerID INT Identity(101,1) PRIMARY KEY,
	CName VARCHAR(100),
	AccNo INT UNIQUE NOT NULL,
	Balance MONEY NOT NULL
);

create sequence AccNo start with 1001;

Insert into CustomerDetails values('Sandy',next value for AccNo,500);

Insert into CustomerDetails values('Shashank',next value for AccNo,516);

Select * from CustomerDetails;


create table LoginCred(
	CustomerID INT PRIMARY KEY FOREIGN KEY REFERENCES CustomerDetails(CustomerID),
	Password VARCHAR(100) NOT NULL
);

Select * from LoginCred

Insert into LoginCred values(101,'ScamBank123');

Insert into LoginCred values(102,'ScamBank123');


create table Transactions(
	TransactionID INT Identity(10,1) PRIMARY KEY,
	Amount MONEY NOT NULL,
	Type CHAR(1) CHECK (Type in ('D','W')) NOT NULL,
	Time Datetime DEFAULT GETDATE(),
	CustomerID INT FOREIGN KEY REFERENCES CustomerDetails(CustomerID),
);

Select* from Transactions;

Create trigger tgr_AddCus
ON CustomerDetails 
After Insert
as
BEGIN
	SET NOCOUNT ON;
	Insert into LoginCred(CustomerID,Password)
	SELECT CustomerID,'ScamBank123'
	FROM inserted;
END;

drop Trigger trg_Delcus;


ALTER TABLE LoginCred
DROP CONSTRAINT FK__LoginCred__Custo__3B75D760;

ALTER TABLE Transactions
DROP CONSTRAINT FK__Transacti__Custo__403A8C7D;


ALTER TABLE LoginCred
ADD CONSTRAINT FK_LoginCred_Customer
FOREIGN KEY (CustomerID)
REFERENCES CustomerDetails(CustomerID)
ON DELETE CASCADE;

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Customer
FOREIGN KEY (CustomerID)
REFERENCES CustomerDetails(CustomerID)
ON DELETE CASCADE;

INSERT INTO CustomerDetails VALUES ('TestUser', NEXT VALUE FOR AccNo, 9999);


DELETE FROM CustomerDetails WHERE CustomerID = 101;



CREATE PROCEDURE PerTrans
    @amount MONEY,
    @type CHAR(1),         
    @CID INT               
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM CustomerDetails WHERE CustomerID = @CID)
    BEGIN
        RAISERROR('Customer ID not found.', 16, 1);
        RETURN;
    END

    IF @type = 'W'
    BEGIN
        DECLARE @currentBalance MONEY;
        SELECT @currentBalance = Balance FROM CustomerDetails WHERE CustomerID = @CID;

        IF @amount > @currentBalance
        BEGIN
            RAISERROR('Withdrawal amount exceeds current balance.', 16, 1);
            RETURN;
        END

        UPDATE CustomerDetails
        SET Balance = Balance - @amount
        WHERE CustomerID = @CID;

        INSERT INTO Transactions (Amount, Type, Time, CustomerID)
        VALUES (@amount, 'W', GETDATE(), @CID);
    END
    ELSE IF @type = 'D'
    BEGIN
        
        UPDATE CustomerDetails
        SET Balance = Balance + @amount
        WHERE CustomerID = @CID;

        INSERT INTO Transactions (Amount, Type, Time, CustomerID)
        VALUES (@amount, 'D', GETDATE(), @CID);
    END
    ELSE
    BEGIN
        RAISERROR('Invalid transaction type. Use D or W.', 16, 1);
    END
END;



INSERT INTO CustomerDetails VALUES ('Ravi', NEXT VALUE FOR AccNo, 1500);
INSERT INTO CustomerDetails VALUES ('Neha', NEXT VALUE FOR AccNo, 820);
INSERT INTO CustomerDetails VALUES ('Amit', NEXT VALUE FOR AccNo, 200);
INSERT INTO CustomerDetails VALUES ('Priya', NEXT VALUE FOR AccNo, 1340);
INSERT INTO CustomerDetails VALUES ('Vikram', NEXT VALUE FOR AccNo, 760);
INSERT INTO CustomerDetails VALUES ('Anjali', NEXT VALUE FOR AccNo, 980);
INSERT INTO CustomerDetails VALUES ('Kiran', NEXT VALUE FOR AccNo, 410);
INSERT INTO CustomerDetails VALUES ('Meena', NEXT VALUE FOR AccNo, 2500);
INSERT INTO CustomerDetails VALUES ('Rohit', NEXT VALUE FOR AccNo, 175);
INSERT INTO CustomerDetails VALUES ('Dhoni', NEXT VALUE FOR AccNo, 10000);
