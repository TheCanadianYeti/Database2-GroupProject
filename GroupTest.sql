DROP TABLE Customer;

CREATE TABLE Customer(
    CustomerID VARCHAR2(3) PRIMARY KEY,
    First_Name VARCHAR2(10),
    Last_Name VARCHAR2(20),
    Phone_Number VARCHAR2(20),
    Birthdate DATE,
    Driver_License_Number NUMBER,
    C_Status VARCHAR2(10)
);

INSERT ALL
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status) 
VALUES ('EdV', 'Edward', 'Vongsaphay', '(905) 555-8932', TO_DATE('1/1/1990', 'MM/dd/YYYY'), 537597397, 'Active')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status) 
VALUES('FiE', 'Fiona', 'Esposito', '(905) 345-3920', TO_DATE('3/28/1955', 'MM/dd/YYYY'), 232323290, 'Active')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('GrS', 'Graeme', 'Sands', '(416) 849-5391', TO_DATE('11/30/1973', 'MM/dd/YYYY'), 492830981, 'Suspended')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('MaA', 'Margeret', 'Armstrong', '(905) 745-7342', TO_DATE('6/19/1968', 'MM/dd/YYYY'), 987654336, 'Suspended')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('MiM', 'Michael', 'McGuinty', '(905) 648-3246', TO_DATE('3/30/1984', 'MM/dd/YYYY'), 345678998, 'Active')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('PhC', 'Phil', 'Charest', '(416) 371-3979', TO_DATE('12/10/1980', 'MM/dd/YYYY'), 604604047, 'Suspended')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('PaA', 'Paula', 'Chow', '(416)635-5555', TO_DATE('10/10/1979', 'MM/dd/YYYY'), 252151212, 'Active')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('LaB', 'Lance', 'Barker', '(905)842-7586', TO_DATE('3/19/1968', 'MM/dd/YYYY'), 545182317, 'Active')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('FaJ', 'Fatimah', 'Johns', '(905)435-4294', TO_DATE('11/28/1973', 'MM/dd/YYYY'), 751394297, 'Suspended')
INTO Customer(CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
VALUES ('ReP', 'Rehan', 'Palmer', '(416)735-8426', TO_DATE('4/13/1980', 'MM/dd/YYYY'), 448741984, 'Active')
SELECT 1 FROM DUAL;

SELECT * 
FROM CUSTOMER;

DROP TABLE Category;

CREATE TABLE Category(
    CategoryID INT PRIMARY KEY,
    CaregoryName VARCHAR2(30)
);

INSERT ALL
INTO Category(CategoryID, CaregoryName) VALUES (1, 'Action/Adventure')
INTO Category(CategoryID, CaregoryName) VALUES (2, 'Biography')
INTO Category(CategoryID, CaregoryName) VALUES (3, 'Children')
INTO Category(CategoryID, CaregoryName) VALUES (4, 'Comedy')
INTO Category(CategoryID, CaregoryName) VALUES (5, 'Crime and Mystery')
INTO Category(CategoryID, CaregoryName) VALUES (6, 'Drama')
INTO Category(CategoryID, CaregoryName) VALUES (7, 'Fantasy')
INTO Category(CategoryID, CaregoryName) VALUES (8, 'Horror')
INTO Category(CategoryID, CaregoryName) VALUES (9, 'Musical')
INTO Category(CategoryID, CaregoryName) VALUES (10, 'Science Fiction')
SELECT 1 FROM DUAL;

SELECT *
FROM CATEGORY;

DROP TABLE DVD;

CREATE TABLE DVD(
    TAPE_ID INT PRIMARY KEY,
    TITLE VARCHAR2(50),
    YEAR NUMBER,
    COST NUMBER,
    CATEGORY_ID INT,
    FOREIGN KEY(CATEGORY_ID)
    REFERENCES Category(CategoryID),
    RENTED_OUT VARCHAR2(3),
    RATING VARCHAR(3),
    ACTION_ON_RETURN VARCHAR2(15)
);

INSERT ALL
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (1, 'Elizabeth: The Golden Age', 2018, 5.29, 5, 'Yes', 'PG', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (2, 'The Bourne Ultimatum', 2006, 3.99, 1, 'No', 'PG', 'Sell')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (3, 'Shrek 2', 2004, 3.99, 3, 'No', 'PG', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (4, 'Ace Ventura, Pet Detective', 2004, 3.99, 4, 'No', '14A', 'Sell')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (5, 'Hairspray', 2017, 5.29, 7, 'No', 'PG', 'Sell')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (6, 'A Charlie Brown Christmas', 2000, 3.99, 3, 'No', 'G', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (7, 'Leonard Cohen: Im Your Man', 2022, 3.99, 2, 'Yes', 'PG', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (8, 'Nightmare on Elm Street', 1999, 3.99, 6, 'Yes', 'R', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (9, 'Star Trek: Nemesis', 2005, 3.99, 8, 'Yes', 'PG', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (10, 'The Kings Speech', 2020, 5.29, 5, 'Yes', 'R', 'Return to Shelf')
INTO DVD(TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
VALUES (11, 'True Grit', 2020, 5.29, 1, 'Yes', 'PG', 'Return to Shelf')
SELECT 1 FROM DUAL;

SELECT *
FROM DVD;

DROP TABLE RENTAL;

CREATE TABLE Rental(
    Rental_ID INT PRIMARY KEY,
    Rental_Date DATE,
    Customer_ID VARCHAR2(3),
    FOREIGN KEY(Customer_ID)
    REFERENCES Customer(CustomerID),
    Tape_ID INT,
    FOREIGN KEY(Tape_ID)
    REFERENCES DVD(Tape_ID)
);

INSERT ALL
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1001, TO_DATE('12/2/2011', 'MM/dd/YYYY'), 'FiE', 10)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1002, TO_DATE('12/2/2011', 'MM/dd/YYYY'), 'FiE', 3)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1003, TO_DATE('12/2/2011', 'MM/dd/YYYY'), 'MiM', 6)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1004, TO_DATE('12/7/2011', 'MM/dd/YYYY'), 'PhC', 1)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1005, TO_DATE('12/7/2011', 'MM/dd/YYYY'), 'GrS', 7)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1006, TO_DATE('12/7/2011', 'MM/dd/YYYY'), 'GrS', 9)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1007, TO_DATE('12/12/2011', 'MM/dd/YYYY'), 'LaB', 2)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1008, TO_DATE('12/12/2011', 'MM/dd/YYYY'), 'LaB', 4)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1009, TO_DATE('12/12/2011', 'MM/dd/YYYY'), 'ReP', 8)
INTO Rental(Rental_ID, Rental_Date, Customer_ID, Tape_ID)
VALUES (1010, TO_DATE('12/17/2011', 'MM/dd/YYYY'), 'ReP', 5)
SELECT 1 FROM DUAL;

SELECT * 
FROM RENTAL;

