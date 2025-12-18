4-- Nikitha Thota
-- Q1 List the names and ages of all patients (not just Carlsons). 
-- Interpret "names" however you wish, but use the string expressions that we have learned to make the names look good.
SELECT
	PatientKey, 
	FirstName + ' ' + 
	CASE WHEN MiddleName IS NULL 
	THEN ''
	ELSE
	MiddleName + ' ' 
	END +
    LastName +
    CASE WHEN Suffix IS NULL
    THEN ''
    ELSE
    ' ' + Suffix 
    END
    AS FullName,
    FLOOR(DATEDIFF(Day, BirthDate, GETDATE()) / 365.25) AS Age
FROM Phys.Patient;
-- RETURNED 18383 ROWS.

-- Q2 2. List all of the physicians with  the names of the physicians in one column formatted as: LastName, FirstName
SELECT
     PhysicianKey,
     LastName + ', ' + FirstName  AS FullName
FROM Phys.Physician;
-- Returned 101 rows.

-- AGGREGATES
-- Q1 Find the minimum and maximum Hemoglobin A1c result in the entire table of results.  (Not just for Carlsons).  
--That's one minimum and one maximum for the entire table.
SELECT
MIN(lt.value) AS Minimum_A1c,
MAX(lt.value) AS Maximum_A1c
FROM Phys.LaboratoryTests lt
JOIN Phys.patient pat ON pat.PatientKey = lt.PatientKey
WHERE lt.Description LIKE 'Hemoglobin A1c';
-- Returned Min value = 3.101330605928112 and Max value = 12.074370165710143


-- Q2 Find the minimum and maximum Hemoglobin A1c result for each patient.  (Not just Carlsons.) 
-- That's one minimum and one maximum for each patient.  Show the patient key, first name, last name, min A1c, and max A1c.
SELECT 
lt.PatientKey,
FirstName,
LastName,
MIN(lt.value) AS Minimum_A1c,
MAX(lt.value) AS Maximum_A1c
FROM Phys.LaboratoryTests lt
JOIN Phys.Patient pt ON lt.PatientKey = pt.PatientKey
WHERE lt.Description LIKE 'Hemoglobin A1C'
GROUP BY lt.PatientKey, FirstName, LastName;
-- Returned 2650 rows

-- Q3. Find the average of all Hemoglobin A1c results for each condition. 
-- We should get one average for each condition, and each condition should be listed once.  (Not just the Carlsons.)
SELECT 
PCondition,
AVG(lt.value) AS Average_A1c
FROM
Phys.PatientCondition pc
JOIN Phys.LaboratoryTests lt ON lt.PatientKey = PC.PatientKey
WHERE lt.Description LIKE 'Hemoglobin A1c'
GROUP BY PCondition;
-- Returned 6 rows

-- Q4. We are now going to clean up the query from question #2. 
-- In query #2, you were listing minimum and maximum and PatientKey.
-- For #4, copy the query from #2 and modify the query to add a title in each result column that
-- doesn't have a title (use aliases).  
-- Select columns as needed so that you display PatientKey, LastName, and FirstName columns in the selected results 
-- along with the min,max,average, and count of A1c tests (the count for each patient). 
-- Order the results alphabetically.  Only include patients with at least two A1c tests.

SELECT 
lt.PatientKey AS PatientKey,
FirstName,
LastName,
MIN(lt.value) AS Minimum_A1c,
MAX(lt.value) AS Maximum_A1c,
AVG(lt.value) AS Average_A1c,
COUNT(*) AS TestCount
FROM Phys.LaboratoryTests lt
JOIN Phys.Patient pt ON lt.PatientKey = pt.PatientKey
WHERE lt.Description LIKE 'Hemoglobin A1C'
GROUP BY lt.PatientKey, FirstName, LastName
HAVING COUNT(*)>2
ORDER BY LastName, FirstName, PatientKey;
-- Returned 81 rows






