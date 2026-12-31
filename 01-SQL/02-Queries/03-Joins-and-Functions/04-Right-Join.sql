
-- ============================================
-- RIGHT JOIN
-- ============================================

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
RIGHT JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;
