-- Q1
SELECT p.PatientName, w.WardName
FROM Patients p
INNER JOIN Wards w ON p.WardId = w.WardId;

-- Q2
SELECT da.AdministrationId, p.PatientName, da.DrugCode
FROM DrugAdministrations da
INNER JOIN Patients p ON da.PatientId = p.PatientId;

-- Q3
SELECT p.PatientName, c.ConsultantName
FROM Patients p
INNER JOIN Consultants c ON p.ConsultantId = c.ConsultantId;

-- Q4
SELECT p.PatientName, w.WardName
FROM Patients p
LEFT JOIN Wards w ON p.WardId = w.WardId;

-- Q5
SELECT w.WardName, p.PatientName
FROM Wards w
LEFT JOIN Patients p ON w.WardId = p.WardId;

-- Q6
SELECT c.ConsultantName, p.PatientName
FROM Consultants c
LEFT JOIN Patients p ON c.ConsultantId = p.ConsultantId;

-- Q7
SELECT w.WardName, p.PatientName
FROM Wards w
LEFT JOIN Patients p ON w.WardId = p.WardId;

-- Q8
SELECT c.ConsultantName, pa.AssignmentId
FROM Consultants c
LEFT JOIN PatientAssignments pa ON c.ConsultantId = pa.ConsultantId;

-- Q9
SELECT p.PatientName, w.WardName
FROM Patients p
FULL OUTER JOIN Wards w ON p.WardId = w.WardId;

-- Q10
SELECT c.ConsultantName, pa.AssignmentId
FROM Consultants c
FULL OUTER JOIN PatientAssignments pa ON c.ConsultantId = pa.ConsultantId;

-- Q11
SELECT n.NurseName, m.NurseName AS ManagerName
FROM Nurses n
LEFT JOIN Nurses m ON n.ManagerId = m.NurseId;

-- Q12
SELECT n.NurseName, m.NurseName AS ManagerName
FROM Nurses n
INNER JOIN Nurses m ON n.ManagerId = m.NurseId;

-- Q13
SELECT m.NurseName AS ManagerName, n.NurseName AS NurseName
FROM Nurses m
LEFT JOIN Nurses n ON m.NurseId = n.ManagerId;

-- Q14
SELECT p.PatientName, c.ConsultantName
FROM Patients p
CROSS JOIN Consultants c;

-- Q15
SELECT w.WardName, c.ConsultantName
FROM Wards w
CROSS JOIN Consultants c;

-- Q16
SELECT p.PatientName, w.WardName, c.ConsultantName
FROM Patients p
LEFT JOIN Wards w ON p.WardId = w.WardId
LEFT JOIN Consultants c ON p.ConsultantId = c.ConsultantId;

-- Q17
SELECT p.PatientName, n.NurseName, da.DrugCode
FROM DrugAdministrations da
INNER JOIN Patients p ON da.PatientId = p.PatientId
INNER JOIN Nurses n ON da.NurseId = n.NurseId;

-- Q18
SELECT p.PatientName, w.WardName, n.NurseName, da.Dosage
FROM DrugAdministrations da
INNER JOIN Patients p ON da.PatientId = p.PatientId
LEFT JOIN Wards w ON p.WardId = w.WardId
INNER JOIN Nurses n ON da.NurseId = n.NurseId;

-- Q19
SELECT p.PatientName, c.ConsultantName, w.WardName
FROM Patients p
INNER JOIN Consultants c ON p.ConsultantId = c.ConsultantId
LEFT JOIN Wards w ON p.WardId = w.WardId;

-- Q20
SELECT
    p.PatientName,
    n.NurseName,
    da.DrugCode,
    da.Dosage,
    CAST(da.AdministrationDateTime AS DATE) AS AdministrationDate,
    CAST(da.AdministrationDateTime AS TIME) AS AdministrationTime
FROM DrugAdministrations da
INNER JOIN Patients p ON da.PatientId = p.PatientId
INNER JOIN Nurses n ON da.NurseId = n.NurseId;

-- Q21
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum
FROM Consultants;

-- Q22
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary ASC) AS RowNum
FROM Consultants;

-- Q23
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC, ConsultantName ASC) AS RowNum
FROM Consultants;

-- Q24
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Consultants;

-- Q25
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    RANK() OVER (ORDER BY Salary ASC) AS SalaryRank
FROM Consultants;

-- Q26
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Consultants
ORDER BY Salary DESC;

-- Q27
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM Consultants;

-- Q28
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM Consultants
ORDER BY Salary DESC;

-- Q29
SELECT
    ConsultantName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS RankValue,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRankValue
FROM Consultants;

-- Q30
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    NTILE(2) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants;

-- Q31
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    NTILE(3) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants;

-- Q32
SELECT
    ConsultantId,
    ConsultantName,
    Salary,
    NTILE(4) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants
ORDER BY SalaryGroup ASC, Salary DESC;

-- Q33
SELECT
    NurseId,
    NurseName,
    WardId,
    Salary,
    RANK() OVER (PARTITION BY WardId ORDER BY Salary DESC) AS WardSalaryRank
FROM Nurses;

-- Q34
SELECT
    NurseId,
    NurseName,
    WardId,
    Salary,
    ROW_NUMBER() OVER (PARTITION BY WardId ORDER BY Salary DESC) AS WardRowNum
FROM Nurses;

-- Q35
SELECT
    NurseId,
    NurseName,
    WardId,
    Salary,
    DENSE_RANK() OVER (PARTITION BY WardId ORDER BY Salary DESC) AS WardDenseRank
FROM Nurses;

-- Q36
SELECT
    NurseId,
    NurseName,
    WardId,
    Salary,
    NTILE(2) OVER (PARTITION BY WardId ORDER BY Salary DESC) AS WardSalaryGroup
FROM Nurses;

-- Q37
SELECT
    n.NurseName,
    w.WardName,
    n.Salary,
    RANK() OVER (PARTITION BY n.WardId ORDER BY n.Salary DESC) AS WardSalaryRank
FROM Nurses n
LEFT JOIN Wards w ON n.WardId = w.WardId;

-- Q38
SELECT
    p.PatientName,
    w.WardName,
    c.ConsultantName,
    RANK() OVER (ORDER BY c.Salary DESC) AS ConsultantSalaryRank
FROM Patients p
LEFT JOIN Wards w ON p.WardId = w.WardId
LEFT JOIN Consultants c ON p.ConsultantId = c.ConsultantId;

-- Q39
SELECT
    p.PatientName,
    n.NurseName,
    da.Dosage,
    RANK() OVER (PARTITION BY n.WardId ORDER BY n.Salary DESC) AS NurseWardSalaryRank
FROM DrugAdministrations da
INNER JOIN Patients p ON da.PatientId = p.PatientId
INNER JOIN Nurses n ON da.NurseId = n.NurseId;
