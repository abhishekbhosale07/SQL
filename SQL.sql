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






