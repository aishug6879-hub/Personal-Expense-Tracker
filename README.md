# Personal Expense Tracker (Java Desktop GUI)

A beginner-friendly desktop application built with Java Swing. It supports adding, viewing, editing, deleting, searching and filtering expenses. It also shows total expenses, transaction count and current-month spending.

## Requirements
- JDK 17 or newer (JDK 21 recommended)
- Visual Studio Code
- VS Code Extension Pack for Java (recommended)

No database or third-party libraries are required. Expense records are saved automatically in `data/expenses.csv`.

## Run on Windows
1. Extract `PersonalExpenseTracker.zip` to a normal folder (for example, Desktop).
2. Open VS Code.
3. Select **File > Open Folder** and choose the extracted `PersonalExpenseTracker` folder.
4. Open the VS Code terminal: **Terminal > New Terminal**.
5. Check Java is installed by running `java -version` and `javac -version`.
6. Run the application using:
   ```bat
   run.bat
   ```
   Or compile and run manually:
   ```bat
   mkdir out
   javac -encoding UTF-8 -d out src\*.java
   java -cp out PersonalExpenseTracker
   ```

## Run tests
In the VS Code terminal, run:
```bat
test.bat
```
Expected result: `ALL TESTS PASSED`.

## How to use
- Click **+ Add Expense**, enter a date as `YYYY-MM-DD`, choose a category, enter a positive amount and an optional description, then press OK.
- Select a row and click **Edit Selected** to update it.
- Select a row and click **Delete Selected** to remove it.
- Use the search box to search category/description, or use the category dropdown to filter.
- Click **Clear Filter** to show all records again.
- The summary cards always show totals for all saved records, not just filtered rows.

## Project structure
```
PersonalExpenseTracker/
  src/
    Expense.java
    ExpenseStore.java
    PersonalExpenseTracker.java
  tests/
    ExpenseStoreTest.java
  run.bat
  test.bat
  README.md
```

## Notes
- The app creates the `data` folder and CSV file automatically when the first expense is saved.
- Keep the `data` folder if you want to retain your records. Do not edit the CSV manually while the app is open.
- Currency is displayed as Indian Rupees (₹); amounts are stored as decimal numbers.
