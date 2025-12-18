-- NIKITHA THOTA
--Q1.Find the patients who have a billing charge over $1000 or a billing charge under $10. How many patients are there?
SELECT PatientKey
FROM Phys.Billing
WHERE BillingCharge >1000 
UNION
SELECT PatientKey
FROM Phys.Billing 
 WHERE BillingCharge < 10;
-- RETURNED 16044  ROWS

--Q2.Find the patients who have both a billing charge over $1000 and a billing charge under $10. How many patients are there?
SELECT Patientkey
FROM Phys.Billing
WHERE BillingCharge > 1000
INTERSECT
SELECT PatientKey
FROM Phys.Billing
WHERE BillingCharge < 10;
-- RETURNED 3659 rows 

--Q3.Find the patients who have both a billing charge over $1000 and a billing charge under $10. How many patients are there?
SELECT PatientKey
FROM Phys.Billing
WHERE BillingCharge > 1000
EXCEPT
SELECT PatientKey
FROM Phys.Billing
WHERE BillingCharge < 10;
-- RETURNED 3671 ROWS 

--Q4.  Write a query that lists every patient who has at least one A1c result that is higher than the average A1c results for 
--each patient's PCP.  Use temp.PhysicianAverageA1c for this.  Don't list patients more than once. 
-- Note that temp.PhysicianAverageA1c already exists.  You won't create it.  You'll join it in your query.
SELECT DISTINCT p.PatientKey FROM Phys.Patient AS p
	JOIN Phys.LaboratoryTests AS lt  ON p.patientkey = lt.patientkey
	JOIN temp.PhysicianAverageA1c AS pac ON p.PCPPhysicianKey = pac.PCPPhysicianKey
	WHERE Description = 'Hemoglobin A1c' AND Value > AverageA1cByPCP;
-- RETURNED 1330 rows. 

SELECT PCPPhysicianKey, AVG(VALUE) AS  AverageA1cByPCP FROM Phys.Patient AS p
	JOIN Phys.LaboratoryTests AS lt ON lt.PatientKey = p.PatientKey
	WHERE Description = 'Hemoglobin A1c' GROUP BY PCPPhysicianKey ORDER BY PCPPhysicianKey;
-- RETURNED 20 rows.


SELECT DISTINCT p.PatientKey FROM Phys.Patient AS p
	JOIN Phys.LaboratoryTests AS lt  ON p.patientkey = lt.patientkey
	JOIN (
		SELECT PCPPhysicianKey, AVG(VALUE) AS  AverageA1cByPCP FROM Phys.Patient AS p
			JOIN Phys.LaboratoryTests AS lt ON lt.PatientKey = p.PatientKey
			WHERE Description = 'Hemoglobin A1c' GROUP BY PCPPhysicianKey) AS pac
	ON p.PCPPhysicianKey = pac.PCPPhysicianKey
	WHERE Description = 'Hemoglobin A1c' AND Value > AverageA1cByPCP;
-- Returned 1330 rows.

