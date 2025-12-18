-- Nikitha Thota.
Use StudentExperimentalDatabase

-- Q1.
CREATE TABLE ThotaPatient (
	PatientKey int NOT NULL,
	FirstName varchar(30) NOT NULL,
	LastName  varchar(30) NOT NULL,
	DateofBirth date NOT NULL,
	PhoneNumber varchar(30) NOT NULL,
	MiddleName  varchar(30) DEFAULT '',
	CONSTRAINT ThotaPatientPk PRIMARY KEY (PatientKey)
);

CREATE TABLE ThotaNurse (
	NurseId int NOT NULL,
	FirstName varchar(30) NOT NULL,
	LastName varchar(30) NOT NULL,
	StateLicensed varchar(30) NOT NULL,
	LicenseNumber int NOT NULL,
	PhoneNumber varchar(30) NOT NULL,
	CONSTRAINT ThotaNursePk PRIMARY KEY (NurseId),
);

CREATE TABLE ThotaVisit (
    VisitId int NOT NULL,
    NursingNotes varchar(30) NOT NULL,
    NurseId int NOT NULL,
    PatientKey int NOT NULL,
    VisitStarted DATETIME NOT NULL,
    VisitEnded DATETIME,
    CONSTRAINT ThotaVisitPk PRIMARY KEY (VisitId),
    CONSTRAINT ThotaVisitNurseKey FOREIGN KEY (NurseId) REFERENCES ThotaNurse(NurseId),
    CONSTRAINT ThotaVisitPatientKey FOREIGN KEY (PatientKey) REFERENCES ThotaPatient(PatientKey)
);
    
 --Q2.
INSERT INTO ThotaPatient (PatientKey, FirstName, LastName, DateofBirth, PhoneNumber)
 VALUES (1,'Nikitha','Gupta','2000-05-11','6698881212');
INSERT INTO ThotaPatient (PatientKey, FirstName, LastName, DateofBirth, PhoneNumber)
 VALUES (2,'Akhil','Shetty','1997-03-25','6698881313');
 INSERT INTO ThotaPatient (PatientKey, FirstName, LastName, DateofBirth, PhoneNumber)
 VALUES (3,'Rithish','Gampa','2001-09-03','6698881414');   
 SELECT * FROM ThotaPatient;
 
INSERT INTO ThotaNurse (NurseId, FirstName, LastName, StateLicensed, LicenseNumber, PhoneNumber)
  VALUES (1,'Antony','Joseph','California',1001,'6507772121');
INSERT INTO ThotaNurse (NurseId, FirstName, LastName, StateLicensed, LicenseNumber, PhoneNumber)
  VALUES (2,'Damodar','Rao','California',1002,'6507772222');
INSERT INTO ThotaNurse (NurseId, FirstName, LastName, StateLicensed, LicenseNumber, PhoneNumber)
  VALUES (3,'Manoj','Shetty','California',1003,'6507772323');

    
INSERT INTO ThotaVisit (VisitId, NursingNotes, NurseId, PatientKey, VisitStarted, VisitEnded)
  VALUES (1,'BP:135/85',1,1,'2024-05-12','2024-05-12');
INSERT INTO ThotaVisit (VisitId, NursingNotes, NurseId, PatientKey, VisitStarted, VisitEnded)
  VALUES (2,'BP:140/85',1,2,'2024-06-11','2024-06-11');
INSERT INTO ThotaVisit (VisitId, NursingNotes, NurseId, PatientKey, VisitStarted, VisitEnded)
  VALUES (3,'BP:145/90',2,2,'2024-07-13','2024-07-13');
  
  -- Q3. 
SELECT VisitId,NursingNotes,ThotaVisit.NurseId,ThotaNurse.FirstName AS NurseFirstName,ThotaNurse.LastName AS NurseLastName,
  		ThotaPatient.Patientkey, ThotaPatient.FirstName AS PatientFirstName, ThotaPatient.LastName AS PatientLastName
FROM ThotaVisit
     JOIN ThotaPatient ON ThotaVisit.PatientKey = ThotaPatient.PatientKey
     JOIN ThotaNurse ON ThotaVisit.NurseId = ThotaNurse.NurseId;
     