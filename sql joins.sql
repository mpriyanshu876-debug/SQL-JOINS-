CREATE  DATABASE IF NOT  sql_joins_db;
use sql_joins_db;


create table customer (
   customerid  INT primary KEY ,
   customername varchar(100) not null , 
   city varchar (100) );
   
   INSERT INTO customer ( customerid , customername , city) values 
 (1, 'John Smith',    'New York'),
(2, 'Mary Johnson',  'Chicago'),
(3, 'Peter Adams',   'Los Angeles'),
(4, 'Nancy Miller',  'Houston'),
(5, 'Robert White',  'Miami');


create table orders ( 
  orderID INT    primary key ,
  customer INT , 
  orderdate date ,
  amount   decimal(10,2),
  FOREIGN KEY ( customerid ) references CUSTOMERS( CUSTOMERID)
  );
  
  ALTER TABLE ORDERS 
  DROP FOREIGN KEY ORDERS_ibfk_1;
  
  
  INSERT INTO orders ( orderid , customerid,orderdate,amount,) values
  (101, 1,'2024-10-01', 250),
  (102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);


create table payment (
  paymentID  varchar(10) PRIMARY KEY,
  customerid int ,
  paymentdate date , 
  amount decimal(10,2),
   FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


 insert into payment (paymentid, customerid, paymentdate, amount, ) values
 ('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);



CREATE TABLE Employees (
    EmployeeID   INT          PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    ManagerID    INT,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Employees (EmployeeID, EmployeeName, ManagerID) VALUES
(1, 'Alex Green',  NULL),
(2, 'Brian Lee',   1),
(3, 'Carol Ray',   1),
(4, 'David Kim',   2),
(5, 'Eva Smith',   2);



SELECT * FROM Customer;
SELECT * FROM Orders;
SELECT * FROM Payment;
SELECT * FROM Employees;





  
   



