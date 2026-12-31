# Exception Handling and Transactions — Exercises

## Objective

Practice SQL Server transactions and exception handling using `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVE TRANSACTION`, `TRY...CATCH`, and `THROW`.

**Database:** IBM  
**Table:** `dbo.TransactionAccounts`

---

## Part A: Transactions

1. Start a transaction and increase the balance of AccountID 101 by 2,000. Display the updated balance and roll back the transaction.
2. Start a transaction and decrease the balance of AccountID 102 by 1,000. Commit the transaction.
3. Update the balances of AccountID 101 and 102 in one transaction, then roll back both updates.
4. Create a savepoint after updating AccountID 103. Update AccountID 104, roll back to the savepoint, and commit the remaining transaction.
5. Transfer 5,000 from AccountID 101 to AccountID 102 using a transaction. Check that the sender has sufficient balance.
6. Display the total balance of all accounts.
7. Use `XACT_STATE()` to check the transaction state.
8. Demonstrate the difference between `COMMIT` and `ROLLBACK`.

## Part B: Exception Handling

1. Write a TRY...CATCH block that handles a division-by-zero error.
2. Display the error message using `ERROR_MESSAGE()`.
3. Display the error number using `ERROR_NUMBER()`.
4. Display the error line using `ERROR_LINE()`.
5. Use `THROW` to generate a custom error when an account does not exist.
6. Handle an insufficient-balance error when withdrawing money.
7. Display the error message, number, severity, and state in a CATCH block.
8. Use `THROW` inside a CATCH block to rethrow an error.

---

## Practice Guidelines

- Execute each question separately.
- Observe the output and understand why it occurs.
- Use `ROLLBACK` for demonstrations that should not permanently change your sample data.
- Check the account balances before and after transaction exercises.
- Do not copy Markdown code fences into SSMS.

## Completion Checklist

- [ ] Completed all Transactions exercises.
- [ ] Completed all Exception Handling exercises.
- [ ] Executed and checked the SQL queries.
- [ ] Saved the exercise files.
