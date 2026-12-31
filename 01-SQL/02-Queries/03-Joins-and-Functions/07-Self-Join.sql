
-- ============================================
-- SELF JOIN
-- ============================================

SELECT
    E.EmployeeID,
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM JoinEmployees AS E
LEFT JOIN JoinEmployees AS M
    ON E.ManagerID = M.EmployeeID;
