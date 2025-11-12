create database Bank_Database;
use Bank_Database;

create table Branch
(branch_name varchar(20),
branch_city varchar(10),
assets real,
primary key(branch_name));

create table BankAccount
(accno int, 
branch_name varchar(20),
balance real,
primary key(accno, branch_name),
foreign key(branch_name) references Branch(branch_name));

create table BankCustomer
(customer_name varchar(10), 
customer_street varchar(20), 
customer_city varchar(10), 
primary key(customer_name));

create table Depositer
(customer_name varchar(10), 
accno int, 
primary key(customer_name,accno),
foreign key(customer_name) references BankCustomer(customer_name),
foreign key(accno) references BankAccount(accno));

CREATE table Loan
(loan_number int, 
branch_name varchar(20), 
amount real,
primary key(loan_number, branch_name),
foreign key(branch_name) references Branch(branch_name));

INSERT INTO Branch (branch_name, branch_city, assets) 
VALUES ('SBI_Chamrajpet', 'Bangalore', 100000),
('SBI_ResidencyRoad', 'Bangalore', 200000),
('SBI_Shivajinagar', 'Bombay', 50000),
('SBI_JantarMantar', 'Delhi', 200000),
('SBI_ParlimentRoad', 'Delhi', 10000);

INSERT INTO BankAccount (accno, branch_name, balance) 
VALUES (1, 'SBI_Chamrajpet', 2000),
(2, 'SBI_ResidencyRoad', 5000),
(3, 'SBI_Shivajinagar', 6000),
(4, 'SBI_ParlimentRoad', 9000),
(5, 'SBI_JantarMantar', 8000),
(6, 'SBI_Shivajinagar', 4000),
(8, 'SBI_ResidencyRoad', 4000),
(9, 'SBI_ParlimentRoad', 3000),
(10, 'SBI_ResidencyRoad', 5000),
(11, 'SBI_JantarMantar', 2000);

INSERT INTO BankCustomer (customer_name, customer_street, customer_city) 
VALUES('Avinash', 'Bull_Temple_Road', 'Bangalore'),
('Dinesh', 'Bannergatta_Road', 'Bangalore'),
('Mohan', 'NationalCollege_Road', 'Bangalore'),
('Nikil', 'Akbar_Road', 'Delhi'),
('Ravi', 'Prithviraj_Road', 'Delhi');

INSERT INTO Depositer (customer_name, accno) 
VALUES('Avinash', 1),
('Dinesh', 2),
('Nikil', 4),
('Ravi', 5),
('Avinash', 8),
('Nikil', 9),
('Dinesh', 10),
('Nikil', 3);

INSERT INTO Loan (loan_number,branch_name, amount) VALUES
(1, 'SBI_Chamrajpet', 1000),
(2, 'SBI_ResidencyRoad', 2000),
(3, 'SBI_Shivajinagar', 3000),
(4, 'SBI_ParlimentRoad', 4000),
(5, 'SBI_JantarMantar', 5000);

SELECT branch_name, assets/100000 AS "assets in lakhs" FROM Branch;

SELECT D.customer_name, A.branch_name, COUNT(A.accno) AS number_of_accounts FROM Depositer AS D
JOIN BankAccount AS A ON D.accno = A.accno
GROUP BY D.customer_name, A.branch_name HAVING COUNT(A.accno) >= 2;

CREATE VIEW Branch_Loan AS
SELECT branch_name, SUM(amount) AS Total_Loan_Amount FROM Loan GROUP BY branch_name;
select * from Branch_Loan;

UPDATE BankAccount
SET balance = balance * 1.05;




#ADDITIONAL QUERIES ON BANK DATABASE

SELECT branch_name FROM Branch
WHERE assets > ALL (SELECT assets FROM Branch WHERE branch_city = 'Bangalore');

select d.customer_name, b.branch_city
from branch b
JOIN bankaccount a ON b.branch_name = a.branch_name
JOIN depositer d ON a.accno = d.accno
GROUP BY d.customer_name, b.branch_city
HAVING count(distinct a.branch_name) =
    (select count(*) from branch b2 where b2.branch_city = b.branch_city);

delete from bankaccount
where branch_name IN (select branch_name from branch
					   where branch_city = "Bombay");
                       
SET SQL_SAFE_UPDATES = 0;
UPDATE BankAccount
SET balance = balance * 1.05;
select* from bankaccount;

CREATE VIEW Branch_Loan AS
SELECT branch_name, SUM(amount) AS Total_Loan_Amount FROM Loan GROUP BY branch_name;
select * from Branch_Loan;
