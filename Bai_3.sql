
CREATE DATABASE IF NOT EXISTS Hospital_Finance_Final;
USE Hospital_Finance_Final;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(18, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments (Dept_ID, Dept_Name) VALUES (1, 'Noi'), (2, 'Ngoai');
INSERT INTO Invoices (Invoice_ID, Patient_ID, Dept_ID, Amount) 
VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);


CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name, 
    COUNT(i.Invoice_ID) AS Total_Patients, 
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;


SELECT Dept_Name, Total_Patients, Total_Revenue 
FROM Department_Revenue_View;

UPDATE Department_Revenue_View 
SET Total_Revenue = 5000 
WHERE Dept_Name = 'Noi';