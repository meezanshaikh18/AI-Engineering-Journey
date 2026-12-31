
-- ============================================
-- LEFT JOIN
-- ============================================

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
LEFT JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;
