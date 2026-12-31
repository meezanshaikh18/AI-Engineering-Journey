
/*
=========================================================
SQL PRACTICAL: EXCEPTION HANDLING
=========================================================

Database: IBM
Table: dbo.TransactionAccounts

Topics:
01. TRY...CATCH
02. ERROR_MESSAGE()
03. ERROR_NUMBER()
04. ERROR_LINE()
05. ERROR_SEVERITY()
06. ERROR_PROCEDURE()
07. THROW
08. Rethrowing an Existing Error

=========================================================
*/

USE IBM;
GO


-- =======================================================
-- QUERY 01: TRY...CATCH
-- Demonstrate handling a division-by-zero error.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    PRINT 'An error occurred.';

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- =======================================================
-- QUERY 02: ERROR_MESSAGE()
-- Display the error description.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- =======================================================
-- QUERY 03: ERROR_NUMBER()
-- Display the SQL Server error number.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber;

END CATCH;
GO


-- =======================================================
-- QUERY 04: ERROR_LINE()
-- Display the line number where the error occurred.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_LINE() AS ErrorLine;

END CATCH;
GO


-- =======================================================
-- QUERY 05: ERROR_SEVERITY()
-- Display the error severity.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_SEVERITY() AS ErrorSeverity;

END CATCH;
GO


-- =======================================================
-- QUERY 06: ERROR_PROCEDURE()
-- Display the procedure name when applicable.
-- Here the error occurs directly in a batch.
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_PROCEDURE() AS ErrorProcedure;

END CATCH;
GO


-- =======================================================
-- QUERY 07: DISPLAY MULTIPLE ERROR DETAILS
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE() AS ErrorLine,
        ERROR_SEVERITY() AS ErrorSeverity,
        ERROR_PROCEDURE() AS ErrorProcedure;

END CATCH;
GO


-- =======================================================
-- QUERY 08: THROW
-- Generate a custom error.
-- =======================================================

BEGIN TRY

    THROW 50001, 'This is a custom SQL error.', 1;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_STATE() AS ErrorState;

END CATCH;
GO


-- =======================================================
-- QUERY 09: RETHROW AN EXISTING ERROR
-- =======================================================

BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    PRINT 'An error occurred. Rethrowing the original error.';

    THROW;

END CATCH;
GO


/*
=========================================================
END OF EXCEPTION HANDLING PRACTICAL
=========================================================
*/
