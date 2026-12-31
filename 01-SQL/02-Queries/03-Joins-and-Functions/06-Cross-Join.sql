
-- ============================================
-- CROSS JOIN
-- ============================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
CROSS JOIN JoinDepartments AS D;
