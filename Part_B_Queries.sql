SET SERVEROUTPUT ON;

-- Part 1 Of B

-- Clear existing data in reverse foreign-key dependency order
BEGIN
    DELETE FROM Rental;
    DELETE FROM DVD;
    DELETE FROM Customer;
    DELETE FROM Category;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('All existing table data cleared.');
END;
/

-- Category table operations

-- Insert Data
BEGIN
    INSERT INTO Category (CategoryID, CaregoryName)
    VALUES (1, 'Action/Adventure');
    INSERT INTO Category (CategoryID, CaregoryName)
    VALUES (2, 'Comedy');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Inserted categories 1 and 2.');
END;
/

-- Update Data
BEGIN
    UPDATE Category
    SET CaregoryName = 'Family Comedy'
    WHERE CategoryID = 2;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Updated category 2.');
END;
/

-- Delete Data
BEGIN
    INSERT INTO Category (CategoryID, CaregoryName)
    VALUES (99, 'Temp Category');
    DELETE FROM Category
    WHERE CategoryID = 99;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Deleted temporary category 99.');
END;
/

-- Customer table operations

-- Insert Data
BEGIN
    INSERT INTO Customer (CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
    VALUES ('EdV', 'Edward', 'Vongsaphay', '(905) 555-8932', TO_DATE('01/01/1990', 'MM/DD/YYYY'), 537597397, 'Active');
    INSERT INTO Customer (CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
    VALUES ('FiE', 'Fiona', 'Esposito', '(905) 345-3920', TO_DATE('03/28/1955', 'MM/DD/YYYY'), 232323290, 'Active');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Inserted customers EdV and FiE.');
END;
/

-- Update Data
BEGIN
    UPDATE Customer
    SET C_Status = 'Suspended'
    WHERE CustomerID = 'EdV';
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Updated customer EdV status to Suspended.');
END;
/

-- Delete Data
BEGIN
    INSERT INTO Customer (CustomerID, First_Name, Last_Name, Phone_Number, Birthdate, Driver_License_Number, C_Status)
    VALUES ('TsT', 'Test', 'User', '(905) 555-0000', TO_DATE('01/01/2000', 'MM/DD/YYYY'), 111111111, 'Active');
    DELETE FROM Customer
    WHERE CustomerID = 'TsT';
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Deleted test customer TsT.');
END;
/

-- DVD table operations

-- Insert Data
BEGIN
    INSERT INTO DVD (TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
    VALUES (1, 'The Bourne Ultimatum', 2006, 3.99, 1, 'No', 'PG', 'Sell');
    INSERT INTO DVD (TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
    VALUES (2, 'Shrek 2', 2004, 3.99, 2, 'No', 'PG', 'Return to Shelf');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Inserted DVDs 1 and 2.');
END;
/

-- Update Data
BEGIN
    UPDATE DVD
    SET RENTED_OUT = 'Yes'
    WHERE TAPE_ID = 1;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Updated DVD 1 rented status to Yes.');
END;
/

-- Delete Data
BEGIN
    INSERT INTO DVD (TAPE_ID, TITLE, YEAR, COST, CATEGORY_ID, RENTED_OUT, RATING, ACTION_ON_RETURN)
    VALUES (99, 'Temp Movie', 2020, 3.99, 1, 'No', 'PG', 'Sell');
    DELETE FROM DVD
    WHERE TAPE_ID = 99;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Deleted temporary DVD 99.');
END;
/

-- Rental table operations

-- Insert Data
BEGIN
    INSERT INTO Rental (Rental_ID, Rental_Date, Customer_ID, Tape_ID)
    VALUES (1001, TO_DATE('12/02/2011', 'MM/DD/YYYY'), 'FiE', 1);
    INSERT INTO Rental (Rental_ID, Rental_Date, Customer_ID, Tape_ID)
    VALUES (1002, TO_DATE('12/05/2011', 'MM/DD/YYYY'), 'EdV', 2);
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Inserted rentals 1001 and 1002.');
END;
/

-- Update Data
BEGIN
    UPDATE Rental
    SET Rental_Date = TO_DATE('12/10/2011', 'MM/DD/YYYY')
    WHERE Rental_ID = 1001;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Updated rental 1001 date.');
END;
/

-- Delete Data
BEGIN
    DELETE FROM Rental
    WHERE Rental_ID = 1002;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Deleted rental 1002.');
END;
/

-- Part 2 Of Part B


-- Question 1
CREATE OR REPLACE PROCEDURE get_available_movies (
    p_rented_status IN DVD.RENTED_OUT%TYPE
) IS
    CURSOR c_movies IS
        SELECT TAPE_ID, Title, Year, Cost, Rating
        FROM DVD
        WHERE UPPER(RENTED_OUT) = UPPER(p_rented_status)
        ORDER BY TAPE_ID;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Available Movies (RENTED_OUT = ' || p_rented_status || '):');
    FOR rec IN c_movies LOOP
        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || rec.TAPE_ID || 
            ' | Title: ' || rec.Title || 
            ' | Year: ' || rec.Year || 
            ' | Cost: $' || rec.Cost
        );
    END LOOP;
END;
/

BEGIN
    get_available_movies('No'); -- 'No' from the DVDs table signifying that the movie is NOT on the shelf
END;
/

-- Question 2
DECLARE
    v_min_cost DVD.Cost%TYPE;
    v_max_cost DVD.Cost%TYPE;
BEGIN
    SELECT MIN(Cost), MAX(Cost)
    INTO v_min_cost, v_max_cost
    FROM DVD;

    DBMS_OUTPUT.PUT_LINE('Least Renting Cost ($' || v_min_cost || '):');
    FOR rec IN (SELECT TAPE_ID, Title FROM DVD WHERE Cost = v_min_cost ORDER BY TAPE_ID) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.TAPE_ID || ': ' || rec.Title);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Highest Renting Cost ($' || v_max_cost || '):');
    FOR rec IN (SELECT TAPE_ID, Title FROM DVD WHERE Cost = v_max_cost ORDER BY TAPE_ID) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.TAPE_ID || ': ' || rec.Title);
    END LOOP;
END;
/

-- Question 3
CREATE OR REPLACE PROCEDURE get_customer_rentals (
    p_customer_id IN Customer.CustomerID%TYPE
) IS
    v_found BOOLEAN := FALSE;
BEGIN
    FOR rec IN (
        SELECT c.CustomerID, c.First_Name, c.Last_Name, c.Phone_Number, 
               c.Birthdate, c.Driver_License_Number, c.C_Status,
               r.Rental_ID, r.Rental_Date, d.TAPE_ID, d.Title, d.Cost
        FROM Customer c
        JOIN Rental r ON c.CustomerID = r.Customer_ID
        JOIN DVD d ON r.Tape_ID = d.TAPE_ID
        WHERE UPPER(c.CustomerID) = UPPER(p_customer_id)
    ) LOOP
        IF NOT v_found THEN
            DBMS_OUTPUT.PUT_LINE(
                'Customer: ' || rec.First_Name || ' ' || rec.Last_Name || 
                ' (ID: ' || rec.CustomerID || ', Phone: ' || rec.Phone_Number || 
                ', DOB: ' || rec.Birthdate || ', License: ' || rec.Driver_License_Number || 
                ', Status: ' || rec.C_Status || ')'
            );
            v_found := TRUE;
        END IF;
        DBMS_OUTPUT.PUT_LINE(
            '  Rental #' || rec.Rental_ID || ' on ' || rec.Rental_Date || 
            ': ' || rec.Title || ' ($' || rec.Cost || ')'
        );
    END LOOP;

    IF NOT v_found THEN
        DBMS_OUTPUT.PUT_LINE('No rentals found for Customer ID: ' || p_customer_id);
    END IF;
END;
/

BEGIN
    get_customer_rentals('FiE'); -- FiE from the cust id from the customer list table 
END;
/


-- Question 4
CREATE OR REPLACE FUNCTION count_customer_rentals (
    p_customer_id IN Customer.CustomerID%TYPE
) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(Rental_ID)
    INTO v_total
    FROM Rental
    WHERE Customer_ID = p_customer_id;

    RETURN v_total;
END;
/

BEGIN
    FOR rec IN (SELECT CustomerID, First_Name, Last_Name FROM Customer ORDER BY CustomerID) LOOP
        DBMS_OUTPUT.PUT_LINE(
            rec.First_Name || ' ' || rec.Last_Name || 
            ': ' || count_customer_rentals(rec.CustomerID) || ' movie(s)'
        );
    END LOOP;
END;
/

-- Question 5 - JACOB
SELECT tape_ID, title, year, cost,
    cost - AVG(cost) OVER()
    as diff_all
FROM dvd;

--Question 6 -GRIFFIN 
SELECT *
FROM(
    SELECT TITLE, COST,
        DENSE_RANK() OVER(ORDER BY COST) AS COST_RANK
    FROM DVD
)
WHERE COST_RANK = 3 OR COST_RANK = 4;
--NOTE: THIS QUERY WILL NOT RETURN ANYTHING, THIS IS BECASE THERE IS ONLY TWO PRICES FOR DVDS

--Question 7 -GRIFFIN 
SELECT C.FIRST_NAME, D.TITLE,
    SUM(COST) OVER(ORDER BY COST 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) 
            AS RUNING_TOTAL
FROM DVD D
JOIN RENTAL R
    ON D.TAPE_ID = R.TAPE_ID
JOIN CUSTOMER C
    ON C.CUSTOMERID = R.CUSTOMER_ID;