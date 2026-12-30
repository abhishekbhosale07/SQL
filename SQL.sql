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

select * from customers;

select FirstName , lastName , Email , PhoneNo
from customers;

select AccountID , AccountType , balance
from Accounts;

select * from Accounts
where AccountType="Savings";

select * from Accounts
where balance > 25000;

UPDATE Accounts
SET CustomerID = 102
WHERE AccountID = 203;

UPDATE Accounts
SET CustomerID = 103
WHERE AccountID = 204;

select * from Transactions
where Amount between 5000 and 20000;

UPDATE Transactions
SET TransactionID = 301
WHERE AccountID =201;

UPDATE Transactions
SET TransactionID = 302
WHERE AccountID =203;

select * from Transactions;

select * from customers 
where CustomerID in (101,102,103);

select * from customers
where FirstName like "R%";

select * from Accounts
where AccountType="current";

select * from Accounts
where balance < 15000;

select * from Transactions
where Amount between 1000 and 10000;

select * from customers
where CustomerId in (104,105);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, PhoneNo, DateOfBirth)
VALUES
(105, 'Rahul', 'Sharma', 'rahul@gmail.com', '9876543214', '1998-11-15');

select * from customers
where LastName like "S%";

select * from customers
order by FirstName Asc;

select * from Accounts
order by Balance desc;

select distinct AccountType
from Accounts;

select * from Accounts
order by Balance Desc
limit 3;

select * from Transactions
limit 5 offset 2;

select * from customers
order by lastName;

select * from Transactions
order by Amount desc;

select distinct TransactionType
from Transactions;

select * from Transactions
limit 7 offset 3;

select * from customers
where PhoneNo is Null;

select * from customers
where Email is Not Null;

select * from customers
where Email is Null;

select * from Accounts
where Balance is not Null;

select * from Accounts;


select AccountID, Balance,
	case
		when Balance >= 50000 then "Premium Account"
        when Balance >= 30000 then "Standard Account"
        else "Basic Account"
	end as Account_Category
from Accounts;


select * from Transactions;

select TransactionID, Amount,
	case
		when Amount >=10000 then "High Amount"
		when Amount >= 5000 then "Medium Amount"
		else "Low Amount"
	end as Transaction_Category
from Transactions;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

select
    CustomerID,
    AccountID,
    Balance,
    rank() over (order by balance desc) as balancerank
from Accounts;

select
    AccountID,
    CustomerID,
    Balance,
    sum(Balance) over (
        order by AccountID
        rows between unbounded preceding and current row
    ) as runningtotal
from Accounts;

select
    TransactionID,
    AccountID,
    Amount,
    max(Amount) over () as maxtransactionamount
from Transactions;

Select * from customers
where FirstName like "A%";

select * from customers
where Email like"gmail%";

SELECT *
FROM customers
WHERE LastName LIKE '%rma';

select *
from customers
where FirstName like 'r%';

select *
from customers
where Email like '%yahoo%';

select *
from customers
where LastName like 'p%';

select *
from customers
where PhoneNo like '%99';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM customers
WHERE CustomerID IN (101,102,105);

select *
from Accounts
where AccountType in ('Salary', 'Savings');

select *
from Transactions
where TransactionType in ('Payment', 'Deposit');

select *
from customers
where CustomerID in (103, 104);

select *
from Accounts
where AccountID in (101, 102, 105, 108);

SELECT *
FROM customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate desc;

select * from customers
order by FirstName asc;

select * from Accounts
order by AccountType;

select * from Transactions
order by Amount desc;

select * from customers
order by DateOfBirth;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

select * from Transactions
order by Amount desc limit 3;

select * from customers
limit 4;

select * from Accounts
limit 5 offset 2;

select * from Transactions
order by TransactionDate;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM customers;

SELECT
    FirstName,
    IFNULL(PhoneNo, 'Not Available') AS PhoneNumber
FROM customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

Select
    LoanID,
    CustomerID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

SET SQL_SAFE_UPDATES = 0;

SELECT * FROM Accounts;
SELECT * FROM Transactions;

select 
	a.AccountID, a.AccountType , a.Balance,
    t.transactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a 
inner join Transactions t
on a.AccountID = t.AccountID;

select 
	a.AccountID, a.AccountType , a.Balance,
    t.transactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a 
left join Transactions t
on a.AccountID = t.AccountID;

select 
	a.AccountID, a.AccountType , a.Balance,
    t.transactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a 
inner join Transactions t
on a.AccountID = t.AccountID
where t.TransactionType = "Deposit";

select 
	a.AccountID, a.AccountType , a.Balance,
    t.transactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a 
inner join Transactions t
on a.AccountID = t.AccountID
where a.Balance > 30000
order by a.Balance desc;

select * from Transactions
where Amount > 
( select avg(Amount) from Transactions );

select AccountID,AccountType,Balance,CustomerID
from Accounts
where Balance >
(
	select avg(Balance)
    from Accounts
)
order by Balance desc;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE AccountID IN
(
    SELECT AccountID
    FROM Transactions
    WHERE TransactionType = 'Deposit'
);

select AccountID,AccountType,Balance,CustomerID
from Accounts 
where Balance = 
(
	select max(Balance)
    from Accounts
);

CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;

SELECT *
FROM High_Balance_Accounts;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID, a.AccountType, a.Balance, a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;











    























