-- create database BankingDB;
use bankingdb;
CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

describe Customers;

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

desc transactions;

select *from Transactions;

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

Describe Accounts;
Describe Transactions;
describe Branches;
describe AccountBranches;
describe Loans;

ALTER TABLE Customers
ADD DateOfBirth DATE;

describe Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);


#########################################
-- Add Primary Keys
ALTER TABLE Accounts
ADD CONSTRAINT PK_Accounts
PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT PK_Transactions
PRIMARY KEY (TransactionID);

ALTER TABLE Branches
ADD CONSTRAINT PK_Branches
PRIMARY KEY (BranchID);

ALTER TABLE Loans
ADD CONSTRAINT PK_Loans
PRIMARY KEY (LoanID);

-- Add Required Columns


ALTER TABLE Transactions
ADD AccountID INT;

ALTER TABLE Loans
ADD CustomerID INT;


ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Accounts
ADD BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

SELECT * FROM ACCOUNTS;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

select * from customers;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

-- Insert 4 Records into Customers Table
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9988776655', '2000-09-20'),
(103, 'Amit', 'Patel', 'amit.patel@gmail.com', '9876500001', '1995-06-18'),
(104, 'Sneha', 'Joshi', 'sneha.joshi@gmail.com', '9876500002', '1997-09-12'),
(105, 'Rohan', 'Kulkarni', 'rohan.k@gmail.com', '9876500003', '1993-11-25');

-- Insert 4 Records into Accounts Table
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000),
(203, 103, 'Savings', 35000),
(204, 104, 'Current', 60000),
(205, 105, 'Savings', 45000);

desc Transactions;


-- Insert 5 Records into Transactions Table
INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, '2025-05-10', 5000, 'Deposit'),
(302, 202, '2025-05-11', 2500, 'Withdraw'),
(303, 203, '2025-05-12', 10000, 'Deposit'),
(304, 204, '2025-05-13', 3000, 'Withdraw'),
(305, 205, '2025-05-14', 7000, 'Deposit');

select *from Transactions;

-- Insert 5 Records into Branches Table
INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1, 'Mumbai Branch', 'Andheri, Mumbai', '0221111111'),
(2, 'Pune Branch', 'Shivaji Nagar, Pune', '0202222222'),
(3, 'Nashik Branch', 'College Road, Nashik', '0253222222'),
(4, 'Nagpur Branch', 'Sitabuldi, Nagpur', '0712333333'),
(5, 'Navi Mumbai Branch', 'Vashi, Navi Mumbai', '0224444444');

select *from Branches;



-- Insert 5 Records into Loans Table
INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(301, 500000, 8.50, '2025-01-15', '2030-01-15', 101),
(302, 300000, 9.25, '2025-02-10', '2028-02-10', 102),
(303, 750000, 8.75, '2025-03-20', '2032-03-20', 103),
(304, 250000, 10.00, '2025-04-05', '2029-04-05', 104),
(305, 1000000, 7.95, '2025-05-12', '2035-05-12', 105);

desc Loans;

select*from Loans;

-- task :1- View Complete Customer Information
select*from customers;

-- task: 2- View only Required Customer Details
select FirstName, LastName, Email, Phone 
from customers;

--  task:3- Retrieve only the following details from the Accounts table: AccountID, AccountType, and Balance.
Select AccountID, AccountType, Balance
from Accounts;

-- Investigate Specific Customer Transactions
select *
from Accounts
where AccountType='Saving';

select *
from Accounts
where AccountType='Over Draft';

select *
from Accounts
where AccountType='Current';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Accounts
WHERE Balance <= 45000;

-- Retrieve Transactions Between Specific Amounts
SELECT *
FROM Accounts
WHERE Balance BETWEEN 30000 AND 450000;

-- Retrieve Records for Selected Customers:101
SELECT *
FROM Customers
WHERE CustomerID=101;

-- Retrieve Records for Selected Customers:102,103
SELECT *
FROM Customers
WHERE CustomerID IN (102,103);


select *from Accounts;

alter table Loans add CustomerID int; 

select *from Loans;

-- task:1-View Complete Customer Information
select *from customers;

-- Retrieve Records for Selected Customers:101
select *from customers where customerid=101;

-- Retrieve Records for Selected Customers: 101,103,105
SELECT *
FROM Customers
WHERE CustomerID IN (101,103,105);

-- Task:5-Search Customers Using Partial Name Matching
SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

SELECT *
FROM Customers
WHERE FirstName LIKE 'A___';

-- FIRSTNAME ends with 't'--'%t'
SELECT *
FROM Customers
WHERE FirstName LIKE '%t';

-- first name '__a%'

SELECT *
FROM Customers
WHERE FirstName LIKE '__a%';

-- last second character is 'a'
SELECT *
FROM Customers
WHERE FirstName LIKE '%a__';

# Group by Clause --  to start the table with help of the column values in either in 
-- ascending order or descending order 

Select *from customers
order by FirstName;

Select *from customers
order by FirstName ASC;

Select *from customers
order by DateofBirth DESC;

-- Display the accounts with highest balance
SELECT *
from Accounts
ORDER by Balance desc;

Select *from Accounts where AccountID=205;

SET SQL_SAFE_UPDATES=0;

UPDATE Accounts
set AccountType='Saving'
where AccountID IN (101,203,205);

select *from Accounts;

-- Distinct > to get unique values from any column of table--
Select Distinct AccountType  from Accounts;

-- top 3 highest balance
select *from Accounts order by Balance desc limit 3;

-- least 5 lowest balance
select *from Accounts order by Balance asc limit 5;

-- OFFSET skips the number of rows from selected rows
select *from transactions order by Amount desc limit 3 offset 1;

-- fetch the second highest amount from transaction table--
select *from transactions order by Amount desc limit 1 offset 1;

-- fetch the second lowest amount from transaction table--
select *from transactions order by Amount asc limit 1 offset 1;

-- Skip the first 3 transaction records and display the next 4 records
select *from transactions limit 4 offset 3;

-- Task 4: Identify Missing Banking Information
-- find customers without phone number
SELECT *
FROM Customers
WHERE Phone IS NULL;

-- find the customer with phone number
SELECT *
FROM Customers
WHERE Phone IS not NULL;

-- Find Customers Having Email Addresses
SELECT *
FROM Customers
WHERE Email IS NOT NULL;

-- Find customers without email addresses
SELECT *
FROM Customers
WHERE Email IS  NULL;

-- Display all accounts where balance information is available
select *from Accounts
where  balance is not null;

-- Task 5: Categorize Customer Accounts Based on Balance
-- Categorize Accounts Using Balance

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

## Aggregation function in sql
/*
1) sum (): addition of values of any numeric columns
2) count(): count the number of rows of any column
3) min(): returns maximum values from any column
4) max (): it returns maximum values from any columns
5) avg (): it returns average of any numeric columns
*/

select *from customers;
-- Number of  customers

select *from loans;

select count (customerid)as 'Number of Customers' from Customers;
-- get the minimum loan--
select min (LoanAmount) as 'Lowest_Loan_Amount' from loans;
 -- get the maximum loan--
 select max(LoanAmount) as 'Highest_Loan' from loans;
 
 -- get the average loan amount--
 select round (avg(LoanAmount),0) as 'Average_loan_amount' from loans;
 
 -- groupby()
 select * from accounts;
 
 select AccountType, sum(balance)
 from Accounts
group by Accounttype order by sum(balance) desc;

select *from transactions;

select transactionType, sum(Amount) from transactions group by TransactionType;

select TransactionType , max(Amount) from transactions group by TransactionType;

select TransactionType, round (avg(amount),0) as 'Average Amount'
from transactions group by TransactionType;

## windows fuction