select * from [dbo].[Branch]

Insert into Branch(BranchName,BAddress,IFSC_Code) Values('Kormangala','Kormangala' ,'BUGB00001234')



CREATE TABLE ScheduledTransaction (
     STId int identity(1,1) primary key,
     fromAcc int not null foreign key references Account(AccNo),
     toAcc int not null foreign key references Account(AccNo),
     Amount money not null check (Amount > 0),
     ScheduleTime DATETIME2 not null,
     CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
     TransacStatus varchar(10) not null check (TransacStatus in ('Pending','Failed','Executed','Cancelled')) default 'Pending'
);



INSERT into Branch(BranchName,BAddress,IFSC_Code) Values('Bellanduru','Sy No 79/4,Ground Floor,Opposite to Cloud Nine','BUGB00001234')
INSERT into Branch(BranchName,BAddress,IFSC_Code) Values('JP Nagar','17/2,24th Main Rd,Sarakki Kere','BUGB00001324')
INSERT into Branch(BranchName,BAddress,IFSC_Code) Values('AECS Layout','AECS Layout Main Road,AECS C Block,Brookefield','BUGB00001432')
INSERT into Branch(BranchName,BAddress,IFSC_Code) Values('Indranagar','548/D, Chinamaya Mission Hospital Road','BUGB00002413')


-- Branch: BUGB00001234 (Users: 108, 112, 116, 121)
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (108, 'Savings', 10000.00, 'BUGB00001234', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (108, 'Current', 5000.00, 'BUGB00001234', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (108, 'Fixed Deposit', 50000.00, 'BUGB00001234', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (112, 'Savings', 10000.00, 'BUGB00001234', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (112, 'Current', 5000.00, 'BUGB00001234', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (112, 'Fixed Deposit', 50000.00, 'BUGB00001234', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (116, 'Savings', 10000.00, 'BUGB00001234', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (116, 'Current', 5000.00, 'BUGB00001234', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (116, 'Fixed Deposit', 50000.00, 'BUGB00001234', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (121, 'Savings', 10000.00, 'BUGB00001234', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (121, 'Current', 5000.00, 'BUGB00001234', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (121, 'Fixed Deposit', 50000.00, 'BUGB00001234', 'Closed');


-- Branch: BUGB00001324 (Users: 109, 113, 117, 122)
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (109, 'Savings', 10000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (109, 'Current', 5000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (109, 'Fixed Deposit', 50000.00, 'BUGB00001324', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (113, 'Savings', 10000.00, 'BUGB00001324', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (113, 'Current', 5000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (113, 'Fixed Deposit', 50000.00, 'BUGB00001324', 'Closed');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (117, 'Savings', 10000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (117, 'Current', 5000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (117, 'Fixed Deposit', 50000.00, 'BUGB00001324', 'Closed');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (122, 'Savings', 10000.00, 'BUGB00001324', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (122, 'Current', 5000.00, 'BUGB00001324', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (122, 'Fixed Deposit', 50000.00, 'BUGB00001324', 'Active');


-- Branch: BUGB00001432 (Users: 110, 114, 118, 123)
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (110, 'Savings', 10000.00, 'BUGB00001432', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (110, 'Current', 5000.00, 'BUGB00001432', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (110, 'Fixed Deposit', 50000.00, 'BUGB00001432', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (114, 'Savings', 10000.00, 'BUGB00001432', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (114, 'Current', 5000.00, 'BUGB00001432', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (114, 'Fixed Deposit', 50000.00, 'BUGB00001432', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (118, 'Savings', 10000.00, 'BUGB00001432', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (118, 'Current', 5000.00, 'BUGB00001432', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (118, 'Fixed Deposit', 50000.00, 'BUGB00001432', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (123, 'Savings', 10000.00, 'BUGB00001432', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (123, 'Current', 5000.00, 'BUGB00001432', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (123, 'Fixed Deposit', 50000.00, 'BUGB00001432', 'Active');


-- Branch: BUGB00002413 (Users: 111, 115, 120, 124)
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (111, 'Savings', 10000.00, 'BUGB00002413', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (111, 'Current', 5000.00, 'BUGB00002413', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (111, 'Fixed Deposit', 50000.00, 'BUGB00002413', 'Closed');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (115, 'Savings', 10000.00, 'BUGB00002413', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (115, 'Current', 5000.00, 'BUGB00002413', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (115, 'Fixed Deposit', 50000.00, 'BUGB00002413', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (120, 'Savings', 10000.00, 'BUGB00002413', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (120, 'Current', 5000.00, 'BUGB00002413', 'Closed');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (120, 'Fixed Deposit', 50000.00, 'BUGB00002413', 'Active');

INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (124, 'Savings', 10000.00, 'BUGB00002413', 'Active');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (124, 'Current', 5000.00, 'BUGB00002413', 'Block');
INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus) VALUES (124, 'Fixed Deposit', 50000.00, 'BUGB00002413', 'Active');

---Transaction Part

-- Transactions Table Inserts
-- Each transaction follows your AccNo / ToAcc logic
-- About 56 total entries

INSERT INTO Transactions (TransacType, Amount, TransacStatus, AccNo, ToAcc, Comments) VALUES
('Credit', 2500.00, 'Completed', 1000008, NULL, 'Salary credited'),
('Debit', 800.00, 'Completed', 1000008, NULL, 'ATM withdrawal'),
('Transfer', 1500.00, 'Completed', 1000008, 1000011, 'Rent payment'),

('Credit', 3000.00, 'Completed', 1000011, NULL, 'Refund from merchant'),
('Transfer', 1000.00, 'Completed', 1000011, 1000014, 'Send to friend'),
('Debit', 500.00, 'Pending', 1000011, NULL, 'Online shopping'),

('Transfer', 2000.00, 'Completed', 1000014, 1000017, 'Send to relative'),
('Credit', 2200.00, 'Completed', 1000014, NULL, 'UPI received'),
('Debit', 700.00, 'Completed', 1000014, NULL, 'Electricity bill'),

('Credit', 1800.00, 'Completed', 1000017, NULL, 'Interest credited'),
('Transfer', 1200.00, 'Completed', 1000017, 1000020, 'Family transfer'),
('Debit', 600.00, 'Failed', 1000017, NULL, 'Failed online payment'),

('Credit', 4500.00, 'Completed', 1000020, NULL, 'Bonus credited'),
('Debit', 1000.00, 'Completed', 1000020, NULL, 'Groceries'),
('Transfer', 2000.00, 'Completed', 1000020, 1000023, 'Transfer to friend'),

('Credit', 3200.00, 'Completed', 1000023, NULL, 'Interest credit'),
('Transfer', 900.00, 'Completed', 1000023, 1000026, 'Gift transfer'),
('Debit', 700.00, 'Completed', 1000023, NULL, 'Recharge'),

('Credit', 2800.00, 'Completed', 1000026, NULL, 'Reversal from merchant'),
('Transfer', 1500.00, 'Completed', 1000026, 1000029, 'UPI transfer'),
('Debit', 600.00, 'Completed', 1000026, NULL, 'Fuel payment'),

('Transfer', 1000.00, 'Completed', 1000029, 1000032, 'Rent sharing'),
('Credit', 1700.00, 'Completed', 1000029, NULL, 'Refund received'),
('Debit', 800.00, 'Completed', 1000029, NULL, 'Restaurant expense'),

('Credit', 2200.00, 'Completed', 1000032, NULL, 'Salary credited'),
('Transfer', 1200.00, 'Completed', 1000032, 1000035, 'Send to sibling'),
('Debit', 500.00, 'Failed', 1000032, NULL, 'Failed recharge'),

('Credit', 3500.00, 'Completed', 1000035, NULL, 'Bonus'),
('Debit', 1200.00, 'Completed', 1000035, NULL, 'Bill payment'),
('Transfer', 800.00, 'Completed', 1000035, 1000038, 'Transfer to friend'),

('Credit', 2600.00, 'Completed', 1000038, NULL, 'Interest credit'),
('Debit', 700.00, 'Completed', 1000038, NULL, 'Utility payment'),
('Transfer', 900.00, 'Completed', 1000038, 1000041, 'Send to family'),

('Credit', 1900.00, 'Completed', 1000041, NULL, 'UPI credit'),
('Transfer', 1100.00, 'Completed', 1000041, 1000044, 'Rent transfer'),
('Debit', 500.00, 'Completed', 1000041, NULL, 'Online purchase'),

('Credit', 2100.00, 'Completed', 1000044, NULL, 'Interest credited'),
('Debit', 800.00, 'Pending', 1000044, NULL, 'Card payment'),
('Transfer', 700.00, 'Completed', 1000044, 1000047, 'UPI send'),

('Credit', 2800.00, 'Completed', 1000047, NULL, 'Cash deposit'),
('Transfer', 900.00, 'Completed', 1000047, 1000050, 'Friend transfer'),
('Debit', 600.00, 'Completed', 1000047, NULL, 'Groceries'),

('Credit', 2000.00, 'Completed', 1000050, NULL, 'Interest credited'),
('Transfer', 1100.00, 'Completed', 1000050, 1000053, 'UPI send'),
('Debit', 700.00, 'Completed', 1000050, NULL, 'Bill payment'),

('Credit', 3100.00, 'Completed', 1000053, NULL, 'Salary credited'),
('Debit', 900.00, 'Completed', 1000053, NULL, 'Online shopping'),
('Transfer', 1200.00, 'Completed', 1000053, 1000008, 'Send to friend'),

-- a few cross transactions to ensure each appears multiple times as receiver
('Transfer', 950.00, 'Completed', 1000014, 1000020, 'Extra transfer'),
('Transfer', 1300.00, 'Completed', 1000023, 1000035, 'Transfer link'),
('Transfer', 750.00, 'Completed', 1000041, 1000029, 'Friend repay'),
('Transfer', 1800.00, 'Completed', 1000047, 1000011, 'Cash to friend'),
('Transfer', 950.00, 'Completed', 1000026, 1000044, 'Family gift'),
('Transfer', 1050.00, 'Completed', 1000038, 1000050, 'Balance transfer'),
('Transfer', 700.00, 'Completed', 1000053, 1000032, 'Return payment');


--select * from [dbo].[Account]
--select * from [dbo].[Branch]
select * from [dbo].[ScheduledTransaction]
--select * from [dbo].[Staff]
--select * from [dbo].[Transactions]
--select * from [dbo].[Users]
SELECT 
    ScheduleTime,
    SYSDATETIMEOFFSET() AS ServerLocalTime,
    SYSUTCDATETIME() AS ServerUTCTime
FROM ScheduledTransaction;


SELECT GETDATE() AS ServerTime; -- Check server time
SELECT * FROM ScheduledTransaction WHERE TransacStatus='Pending';
SELECT COUNT(*) FROM ScheduledTransaction 
WHERE TransacStatus='Pending' AND ScheduleTime <= GETDATE();



Insert into Staff(EmpName,EmpRole,EmpMobile,EmpEmail,EmpPass,BranchId,SoftDelete) Values ('Partha Sarathy','BankAdmin','9885117630','parthu2@bugb.com','AQAAAAIAAYagAAAAEBTEq3GnPJCPvM34FgVe2GuRLQJARoNmka5yG5MraMKKREU/eugbEKZPVmjJASEW9Q==',11,1)