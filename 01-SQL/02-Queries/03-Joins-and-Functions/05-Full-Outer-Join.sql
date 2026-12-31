
-- ============================================
-- FULL OUTER JOIN
-- ============================================

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentID,
    D.DepartmentName
FROM JoinEmployees AS E
FULL OUTER JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;
