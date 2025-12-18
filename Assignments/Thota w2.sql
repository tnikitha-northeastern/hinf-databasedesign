-- Nikitha Thota
-- Question 1 : Find the physicians born in 1964. How many are there ?
SELECT *
 FROM phys.physician 
 WHERE BirthDate BETWEEN '1964-1-1' AND '1964-12-31';
-- returned  3 rows

-- Question 2: Find the first names and last names of patients born in 1964 who are single. 
-- How many are there?
SELECT FirstName, LastName
 FROM phys.patient
  WHERE Birthdate  LIKE '1964%'
   AND  MaritalStatus = 'S' ;
-- returned 339 rows

-- Question 3 : Find the diagnosis dates for patients with Diabetes. How many patients are there? (Hint: these are
-- two separate questions. To do the second half, you will need a slightly different SELECT. For the second
-- half, don’t just count the diagnoses; Count patients.)
SELECT FirstDiagnosed 
FROM phys.PatientCondition 
WHERE PCondition = 'Diabetes';
-- Returned 4190 rows. 
SELECT DISTINCT patientKey
 FROM Phys.PatientCondition 
 WHERE PCondition = 'Diabetes';
-- Returned 4189 rows

--Question 4 : Find the diagnosis dates for patients with Diabetes or Hypertension. How many patients are there ? 
-- (Hint : these are also two seperate questions.)
SELECT FirstDiagnosed
 FROM phys.PatientCondition
  WHERE PCondition = 'Diabetes' OR  PCondition ='Hypertension';
-- returned 10014 rows
SELECT DISTINCT PatientKey
 FROM Phys.PatientCondition
  WHERE PCondition = 'Diabetes' OR PCondition = 'Hypertension';
-- returned 5824 rows

-- Question 5 : Find the first names of patients with a last name of Brown ? How could you
-- determine if any of them have the same first name as each other ? (For example,
-- two people named John Brown. We're not looking for people named Brown Brown.)
SELECT DISTINCT FirstName
 FROM Phys.Patient
  WHERE LastName = 'Brown' AND FirstName != 'BROWN';
-- Returned 82 rows  

-- Question 6 : Find the Physicians with a last name beginning with Sa and either have a Null Middle Name 
-- or were born after January 1st, 1960 ? How many are there ?
SELECT * 
 FROM Phys.Physician
 WHERE LastName LIKE 'Sa%' AND (MiddleName IS Null OR BirthDate > '1960-01-01' ) ;
-- Returned 10 rows
  
-- Question 7 : For the data set in the patient table, do first and last name uniquely identify 
-- a person ? How about first and last name and middle name? How about last name and date of
-- birth? How about first name, last name, and date of birth ? Write queries to test the data 
-- in the patient table; don't hypothesize about patients in general.
SELECT DISTINCT FirstName, LastName FROM Phys.Patient ;
-- Returned 18,301 rows.  82 duplicates. Hence you cannot uniquely  identify a patient based on first and last names.
SELECT DISTINCT FirstName, LastName, MiddleName FROM Phys.Patient ;
-- Returned 18,369 rows.  14 duplicates. Hence you cannot uniquely identify a patient based on first name,
-- middle name and last name.
SELECT DISTINCT BirthDate, LastName FROM Phys.Patient ;
-- Returned 18,309 rows. 74 duplicates. Hence you cannot uniquely identify a patient based on date of birth and
-- last name.
SELECT DISTINCT FirstName, LastName , BirthDate FROM Phys.Patient ;
-- Returned 18,383 rows. No duplicates. You can uniquely identify a patient based on First name, last name and date of birth.