create database BankingDB;
use BankingDB;
create table customers(
customerID int primary key,
firstname varchar(50),
lastname varchar(50),
email varchar(100),
phone varchar(15),
accountcreationdate date);
create table accounts(
accountID int primary key,
customerID int,
accounttype varchar(20),
balance decimal(10,2),
foreign key (customerID) references customers(customerID));
create table transactions(
transactionID int primary key,
accountID int,
transactiondate date,
amount decimal(10,2),
transactiontype varchar(20),
foreign key (accountID) references accounts(accountID));
create table branches(
branchID int primary key,
branchname varchar(100),
branchaddress varchar(200),
branchphone varchar(15));
create table accountbranches(
accountID int,
branchID int,
assignmentdate date,
foreign key (accountID) references accounts(accountID),
foreign key (branchID) references branches(branchID));
create table loans(
loanID int primary key,
customerID int,
loanamount decimal(10,2),
interestrate decimal(5,2),
startdate date,
enddate date,
foreign key (customerID) references customers(customerID)
);
describe customers;
describe accounts;
describe transactions;
describe branches;
describe accountbranches;
describe loans;

show databases;
use bankingdb;
alter table customers
add DOB date;
select * from customers;
use bankingdb;
alter table customers modify phone varchar(20);
use bankingdb;
alter table customers
change column lastname surname varchar(20);
alter table customers drop column DOB;
desc customers;
alter table customers add DOB date;
alter table customers rename to custInfo;
desc custInfo;
alter table custInfo add age int after surname;












