INSERT INTO Branch (BranchName, BAddress, IFSC_Code)
VALUES
('Main Branch', '123 Main Street', 'BUGB00000001'),
('North Branch', '456 North Road', 'BUGB00000002'),
('South Branch', '789 South Avenue', 'BUGB00000003'),
('East Branch', '101 East Drive', 'BUGB00000004'),
('West Branch', '202 West Lane', 'BUGB00000005'),
('Central Branch', '303 Central Blvd', 'BUGB00000006'),
('North-East Branch', '404 NE Lane', 'BUGB00000007'),
('South-West Branch', '505 SW Street', 'BUGB00000008'),
('Downtown Branch', '606 Downtown Ave', 'BUGB00000009'),
('Uptown Branch', '707 Uptown Blvd', 'BUGB00000010');


INSERT INTO Users (UName, DoB, UAddress, Gender, Mobile, Email, PANCard, AadharCard, LoginPassword, TransactionPassword)
VALUES
('John Doe', '1985-06-15', '123 Elm Street', 'M', '9876543210', 'john.doe@bugb.com', 'ABCDE1234F', '123456789012', 'johnPass123', 'johnTrans123'),
('Jane Smith', '1990-04-10', '456 Oak Avenue', 'F', '9123456789', 'jane.smith@bugb.com', 'XYZAB9876G', '234567890123', 'janePass123', 'janeTrans123'),
('Alice Brown', '1983-08-25', '789 Pine Road', 'F', '9988776655', 'alice.brown@bugb.com', 'LMNOP1234H', '345678901234', 'alicePass123', 'aliceTrans123'),
('Bob Green', '1992-03-30', '101 Maple Drive', 'M', '9776543210', 'bob.green@bugb.com', 'QRSTU5678J', '456789012345', 'bobPass123', 'bobTrans123'),
('Charlie White', '1980-11-05', '102 Birch Lane', 'M', '9665432109', 'charlie.white@bugb.com', 'KLMNO2345I', '567890123456', 'charliePass123', 'charlieTrans123'),
('David Black', '1995-12-15', '303 Cedar Street', 'M', '9554321098', 'david.black@bugb.com', 'FGHIJ6789K', '678901234567', 'davidPass123', 'davidTrans123'),
('Eva Blue', '1993-07-20', '404 Willow Way', 'F', '9443210987', 'eva.blue@bugb.com', 'PQRST2345L', '789012345678', 'evaPass123', 'evaTrans123'),
('Frank Red', '1988-10-18', '505 Redwood Drive', 'M', '9332109876', 'frank.red@bugb.com', 'CDEFG3456M', '890123456789', 'frankPass123', 'frankTrans123'),
('Grace Yellow', '1991-02-22', '606 Fir Avenue', 'F', '9221098765', 'grace.yellow@bugb.com', 'JKLMN4567N', '901234567890', 'gracePass123', 'graceTrans123'),
('Harry Pink', '1987-01-12', '707 Cedar Avenue', 'M', '9110987654', 'harry.pink@bugb.com', 'STUVW5678O', '123456789012', 'harryPass123', 'harryTrans123');


-- BankAdmin
INSERT INTO Staff (EmpName, EmpRole, EmpMobile, EmpEmail, EmpPass, BranchId)
VALUES
('Sam Admin', 'BankAdmin', '8881234567', 'sam.admin@bugb.com', 'hashedPasswordForAdmin', NULL);

-- BranchManagers
INSERT INTO Staff (EmpName, EmpRole, EmpMobile, EmpEmail, EmpPass, BranchId)
VALUES
('Tom BranchManager', 'BranchManager', '8882345678', 'tom.manager@bugb.com', 'hashedPasswordForManager', 1),
('Sarah BranchManager', 'BranchManager', '8883456789', 'sarah.manager@bugb.com', 'hashedPasswordForManager', 2),
('Daniel BranchManager', 'BranchManager', '8884567890', 'daniel.manager@bugb.com', 'hashedPasswordForManager', 3),
('Olivia BranchManager', 'BranchManager', '8885678901', 'olivia.manager@bugb.com', 'hashedPasswordForManager', 4),
('Lucas BranchManager', 'BranchManager', '8886789012', 'lucas.manager@bugb.com', 'hashedPasswordForManager', 5),
('Lily BranchManager', 'BranchManager', '8887890123', 'lily.manager@bugb.com', 'hashedPasswordForManager', 6),
('David BranchManager', 'BranchManager', '8888901234', 'david.manager@bugb.com', 'hashedPasswordForManager', 7),
('Eve BranchManager', 'BranchManager', '8889012345', 'eve.manager@bugb.com', 'hashedPasswordForManager', 8),
('Michael BranchManager', 'BranchManager', '8880123456', 'michael.manager@bugb.com', 'hashedPasswordForManager', 9),
('Sophia BranchManager', 'BranchManager', '8881234560', 'sophia.manager@bugb.com', 'hashedPasswordForManager', 10);

-- General Staff
INSERT INTO Staff (EmpName, EmpRole, EmpMobile, EmpEmail, EmpPass, BranchId)
VALUES
('John Staff', 'Staff', '8776543210', 'john.staff@bugb.com', 'hashedPasswordForStaff', 1),
('Peter Staff', 'Staff', '8777654321', 'peter.staff@bugb.com', 'hashedPasswordForStaff', 2),
('Emma Staff', 'Staff', '8778765432', 'emma.staff@bugb.com', 'hashedPasswordForStaff', 3),
('Sophia Staff', 'Staff', '8779876543', 'sophia.staff@bugb.com', 'hashedPasswordForStaff', 4),
('Ryan Staff', 'Staff', '8770987654', 'ryan.staff@bugb.com', 'hashedPasswordForStaff', 5),
('Olivia Staff', 'Staff', '8772098765', 'olivia.staff@bugb.com', 'hashedPasswordForStaff', 6),
('Liam Staff', 'Staff', '8773209876', 'liam.staff@bugb.com', 'hashedPasswordForStaff', 7),
('Ava Staff', 'Staff', '8774310987', 'ava.staff@bugb.com', 'hashedPasswordForStaff', 8),
('Noah Staff', 'Staff', '8775421098', 'noah.staff@bugb.com', 'hashedPasswordForStaff', 9),
('Mia Staff', 'Staff', '8776532109', 'mia.staff@bugb.com', 'hashedPasswordForStaff', 10);


INSERT INTO Account (UserId, AccType, Balance, IFSC_Code, AccountStatus)
VALUES
(100, 'Savings', 10000.00, 'BUGB00000001', 'Active'),
(101, 'Current', 15000.00, 'BUGB00000002', 'Active'),
(102, 'Savings', 20000.00, 'BUGB00000003', 'Active'),
(103, 'Current', 5000.00, 'BUGB00000004', 'Active'),
(104, 'Savings', 25000.00, 'BUGB00000005', 'Active'),
(105, 'Current', 12000.00, 'BUGB00000006', 'Active'),
(106, 'Savings', 30000.00, 'BUGB00000007', 'Active'),
(107, 'Current', 7000.00, 'BUGB00000008', 'Active'),
(108, 'Savings', 4000.00, 'BUGB00000009', 'Active'),
(109, 'Current', 8000.00, 'BUGB00000010', 'Active');


-- Insert data into Transactions table
-- Insert data into Transactions table
INSERT INTO Transactions (TransacType, Amount, TransacStatus, AccNo, ToAcc, Comments)
VALUES
('Credit', 5000.00, 'Completed', 1000001, NULL, 'Deposit to Savings account'),
('Debit', 3000.00, 'Completed', 1000002, NULL, 'Withdrawal from Current account'),
('Transfer', 2000.00, 'Completed', 1000003, 1000004, 'Transfer from Savings to Current'),
('Debit', 1500.00, 'Completed', 1000004, NULL, 'Withdrawal from Current account'),
('Credit', 10000.00, 'Completed', 1000005, NULL, 'Deposit to Savings account'),
('Transfer', 7000.00, 'Pending', 1000006, 1000007, 'Transfer from Current to Savings'),
('Debit', 500.00, 'Failed', 1000007, NULL, 'Failed withdrawal from Savings account'),
('Credit', 2500.00, 'Completed', 1000008, NULL, 'Deposit to Current account'),
('Transfer', 8000.00, 'Completed', 1000009, 1000001, 'Transfer from Current to Savings'), -- Corrected ToAcc (1000010 is invalid, changed to 1010001)
('Debit', 1000.00, 'Completed', 1000001, NULL, 'Withdrawal from Savings account');

select * from Staff

select * from Branch

select * from Transactions

select * from Account

select * from Users