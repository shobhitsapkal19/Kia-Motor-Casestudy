create database car_model;
use car_model;

create table MODEL(CAR_ID int PRIMARY KEY, 
MODEL_NAME VARCHAR(100) NOT NULL unique,
fuel_type varchar(100) NOT NULL CHECK (FUEL_TYPE IN('ELECTRIC','PETROL','DIESEL','HYBRID')),
PRIZE  dec(10,2) NOT NULL,
LAUNCH_YEAR INT NOT NULL CHECK(LAUNCH_YEAR >=2015));

INSERT INTO MODEL VALUES
(1,"Kia Seltos","Petrol", 1200000, 2023),
(2,"Kia Sonet", "Diesel", 950000, 2022),
(3,"Kia Carens", "Petrol", 1100000, 2023),
(4,"Kia Carnival", "DieseL", 3000000, 2021),
(5,"Kia EV6", "Electric", 6000000, 2024),
(6,"Kia EV9", "Electric", 8000000, 2024),
(7,"Kia Sorento", "Hybrid", 3500000, 2022),
(8,"Kia Sportage", "Petrol", 2500000, 2023);


SELECT * FROM MODEL;

CREATE TABLE DEALERSHIP(DEAL_ID INT PRIMARY KEY, 
DEAL_NAME VARCHAR(100) NOT NULL,
CITY VARCHAR(100) NOT NULL, 
STATE VARCHAR(100));

SELECT * FROM DEALERSHIP;

INSERT INTO DEALERSHIP VALUES
(1,"KIA Auto Mall Andheri", "Mumbai", "Maharashtra"),
(2,"KIA Elite Motors", "Pune", "Maharashtra"),
(3,"KIA Prime Cars", "Delhi", "Delhi"),
(4,"KIA Royal Wheels", "Bengaluru", "Karnataka"),
(5,"KIA Sunrise Motors", "Chennai", "Tamil Nadu"),
(6,"KIA Capital Autos", "Hyderabad", "Telangana"),
(7,"KIA Blue Ridge", "Ahmedabad", "Gujarat"),
(8,"KIA Eastern Drive", "Kolkata", "West Bengal");

CREATE TABLE CUSTOMER(CUSTOMER_ID INT PRIMARY KEY,
CUS_NAME VARCHAR(100) NOT NULL,
CITY VARCHAR(100)NOT NULL,
CUS_NO BIGINT NOT NULL UNIQUE);

SELECT * FROM CUSTOMER;

INSERT INTO CUSTOMER VALUES
(1, "Rahul Sharma", "Mumbai", 9876543210),
(2, "Ananya Verma", "Pune", 9123456789),
(3, "Amit Patel", "Ahmedabad", 9012345678),
(4, "Sneha Iyer", "Chennai", 9988776655),
(5, "Rohit Mehta", "Delhi", 9090909090),
(6, "Priya Nair", "Bengaluru", 8899776655),
(7, "Karan Singh", "Jaipur", 9345678901),
(8, "Neha Banerjee", "Kolkata", 9567890123);