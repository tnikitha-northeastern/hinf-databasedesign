-- Nikitha Thota
-- Q1. Find the practices with patients named Carlson with Diabetes and a Hemoglobin A1c value greater than 5 and less than 9.
-- How many practices are there in the results?  (Each patient has a PCP, each PCP is assigned to zero or more practices.)
SELECT DISTINCT PhysicianPracticeKey FROM 
		Phys.Patient JOIN Phys.PatientCondition ON Phys.Patient.PatientKey = Phys.PatientCondition.PatientKey 
					 JOIN Phys.LaboratoryTests ON Phys.Patient.PatientKey = Phys.LaboratoryTests.PatientKey
					 JOIN Phys.PhysicianAssignedToPractice ON Phys.Patient.PCPPhysicianKey = Phys.PhysicianAssignedToPractice.PhysicianKey
					 JOIN Phys.OfficeVisit ON Phys.Patient.PatientKey = Phys.OfficeVisit.PatientKey
		WHERE LastName = 'Carlson' AND PCondition = 'Diabetes' AND Description = 'Hemoglobin A1c' 
		AND DateOfVisit > EffectiveStartDate 
		AND (EffectiveEndDate is NULL OR DateOfVisit < EffectiveEndDate)
		AND Value BETWEEN 5 AND 9;
-- Returned 2 rows.

-- Q2.  Find the office visits for those patients (the patients from question 1).  How many office visits are there in the results?
SELECT DISTINCT Phys.Patient.PatientKey, DateOfVisit FROM 
		Phys.Patient JOIN Phys.PatientCondition ON Phys.Patient.PatientKey = Phys.PatientCondition.PatientKey 
					 JOIN Phys.LaboratoryTests ON Phys.Patient.PatientKey = Phys.LaboratoryTests.PatientKey
					 JOIN Phys.OfficeVisit ON Phys.Patient.PatientKey = Phys.OfficeVisit.PatientKey
		WHERE LastName = 'Carlson' AND PCondition = 'Diabetes' AND Description = 'Hemoglobin A1c' AND Value BETWEEN 5 AND 9;
-- 18 visits. 2 patients. 

-- Q3. Find all of the lab results (not just A1c) for those patients
-- (the patients from question 1: Carlsons with Diabetes and an A1c >5 and  <9).  How many lab results are there in the results?  (Hint:  self-join)
CREATE VIEW Phys.FirstView AS
SELECT DISTINCT t3.PatientKey, t3.Description, t3.Value, t3.OrderDate FROM Phys.Patient
 					 JOIN Phys.PatientCondition ON Phys.Patient.PatientKey = Phys.PatientCondition.PatientKey 
					 JOIN Phys.LaboratoryTests t2 ON Phys.Patient.PatientKey = t2.PatientKey
					 JOIN Phys.LaboratoryTests t3 ON Phys.Patient.PatientKey = t3.PatientKey
		WHERE LastName = 'Carlson' AND PCondition = 'Diabetes' AND t2.Description = 'Hemoglobin A1c' AND t2.Value BETWEEN 5 AND 9;
-- 11 lab reports.
					 
-- Q4.Find the patients who are older than their PCP.  How many patients are there in the results? 
-- We're not looking at just Carlsons with certain A1c values for this question.)
SELECT  PatientKey FROM Phys.Patient P JOIN Phys.Physician Phy ON Phys.Patient.PCPPhysicianKey = Phys.Physician.PhysicianKey
		WHERE Phys.Patient.Birthdate < Phys.Physician.Birthdate;
-- Returned 9069 patients 

