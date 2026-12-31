
-- ============================================
-- INNER JOIN
-- ============================================

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
INNER JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;
