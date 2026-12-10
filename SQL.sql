create database BankingDb;	
use BankingDB;

create table customers (
CustomerID int,
FirstName varchar(50),
LastName varchar(50),
Email varchar(100),
PhoneNo varchar(50),
AccountCreationDate date
);

CREATE TABLE Accounts (
    AccountID INT primary key,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY PhoneNo varchar(20);

select * from customers;

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

Drop Table AccountBranches;

ALTER TABLE customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

alter table customers
add CustomerID int primary key;

alter table Accounts 
add constraint foreign key (CustomerID) references customers(CustomerID);

alter table Accounts
add CustomerID int;

select * from Accounts;

alter table Accounts 
add BranchID INT;


alter table Accounts 
add constraint prm_key primary key (AccountID); 

describe Accounts; 

drop table Accounts; 

select * from Accounts; 

alter table Branches
add constraint prm_key primary key(BranchID);


alter table Accounts 
add constraint foreign key (BranchID) references Branches(BranchID);

alter table Transactions
add AccountID int primary key;


alter table Transactions
add constraint foreign key(AccountID) references Accounts(AccountID);

alter table Loans
add constraint prm_key primary key (CustomerID);

Alter table Loans
add constraint foreign key(CustomerID) references customers(CustomerID);

SET SQL_SAFE_UPDATES = 0;

DELETE FROM customers;

select * from customers;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, PhoneNo, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

select * from customers;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

DELETE FROM Transactions;

DELETE FROM Loans;

DELETE FROM AccountBranches;

Delete from Branches;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, PhoneNo, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9876543211', '1999-06-20'),
(103, 'Amit', 'Verma', 'amit@gmail.com', '9876543212', '1997-08-10'),
(104, 'Sneha', 'Deshmukh', 'sneha@gmail.com', '9876543213', '2000-02-25');

select * from customers;

select * from Accounts;
INSERT INTO Accounts (AccountID, AccountType, Balance)
VALUES
(202, 'Current', 40000.00),
(203, 'Savings', 30000.00),
(204, 'Current', 50000.00);

INSERT INTO Transactions
(TransactionID, TransactionDate, Amount, TransactionType)
VALUES
(301, '2026-01-10', 5000.00, 'Deposit'),
(302, '2026-01-11', 2000.00, 'Withdrawal'),
(303, '2026-01-12', 10000.00, 'Deposit'),
(304, '2026-01-13', 3000.00, 'Withdrawal'),
(305, '2026-01-14', 1500.00, 'Deposit');

select * from Transactions;

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(401, 'Main Branch', 'FC Road, Pune', '9876543210'),
(402, 'City Branch', 'Andheri, Mumbai', '9876543211'),
(403, 'Central Branch', 'College Road, Nashik', '9876543212'),
(404, 'East Branch', 'Dharampeth, Nagpur', '9876543213'),
(405, 'West Branch', 'Rajarampuri, Kolhapur', '9876543214');

select * from Branches;

INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate)
VALUES
(501, 500000.00, 8.50, '2026-01-10', '2031-01-10'),
(502, 300000.00, 9.00, '2026-02-15', '2031-02-15'),
(503, 100000.00, 11.50, '2026-03-01', '2029-03-01'),
(504, 200000.00, 7.50, '2026-04-10', '2031-04-10'),
(505, 400000.00, 10.00, '2026-05-20', '2031-05-20');

select * from Loans;

update customers
set PhoneNo='9999999999'
where CustomerID='101';

SELECT * FROM Customers
WHERE CustomerID = 101;

update customers
set Email='rahul.sharma@gmail.com'
where CustomerID='101';

select * from customers
where CustomerID='101';

select * from Accounts;

update Accounts
set balance='30000'
where AccountID='201';

select * from Accounts;

delete from Transactions
where transactionID='302';

select * from Transactions;

delete from Accounts
where AccountID='202';

select * from Accounts;

select * from Transactions;

select * from Accounts;






















