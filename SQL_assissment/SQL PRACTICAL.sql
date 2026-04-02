create database tops;
use tops;
create table bank(bank_id int primary key auto_increment,branch_name varchar(20),branch_city text);
create table loan(branch_id int primary key auto_increment,loan_no int unique,ac_holderid int,loan_amount int,loan_type text);
create table ac_holder(account_holder_id int primary key auto_increment, account_no int unique, account_holder_name varchar(20),
city varchar(20),contact int, date_of_account_created int, account_status text,
account_type text, balance float);
insert into bank(branch_name,branch_city)values
('hdfc','rajkot'),
('idfc','keshod'),
('yas','amreli'),
('sbi','bhavnagar'),
('pnb','morbi');
insert into loan(loan_no,ac_holderid,loan_amount,loan_type)values
(556644,1001,500000,'gold loan'),
(448855,1002,450000,'bike loan'),
(889966,1003,900000,'home loan'),
(963377,1004,300000,'car loan'),
(332288,1005,100000,'fd loan');
insert into ac_holder(account_no,account_holder_name,city,contact,date_of_account_created,account_status,account_type,balance)values
(551100225,'aniket dave','rajkot','9515698785','2015-02-22','active','saving',55693.00),
(996655447,'jay tank','amreli','1254896578','2008-10-21','active','current',77698.00),
(885599633,'raj bhatt','ribada','98565475245','2009-07-12','active','saving',56968.00),
(663366985,'dav hadvani','upleta','25896314785','2010-09-28','active','current',51235.00),
(558899778,'soham parmar','junagdh','12584677889','2014-06-15','active','saving',15236.00),
(112255663,'manan khut','morbi','554879663211','2016-01-02','de-active','saving',0.00);
select*from ac_holder;
select*from loan;
select*from bank;

START TRANSACTION;

UPDATE ac_holder
SET balance = balance - 100
WHERE account_no = 551100225;

UPDATE ac_holder
SET balance = balance + 100
WHERE account_no = 996655447;

SELECT *
FROM ac_holder
WHERE city = 'rajkot';

SELECT account_no, account_holder_name
FROM ac_holder
WHERE DAY(date_of_account_created) > 15;

SELECT city, COUNT(branch_id) AS Count_Branch
FROM branch
GROUP BY city;

SELECT 
    a.account_holder_id,
    a.account_holder_name,
    a.branch_id,
    l.loan_amount
FROM ac_holder a
JOIN loan l 
    ON a.account_holder_id = l.ac_holderid;
