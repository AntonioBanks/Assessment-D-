<<<<<<< HEAD


- **Project:** Task 1 — CSV cleaning
- **Created:** 2025-11-21
- **Author:** Antonio Banks


This log records the cleaning steps applied to `data/raw.csv` and the rationale. The cleaning script should produce `data/clean.csv` and `data/export.json` as required by the task README.

fix headers Converted header names to consistent format 

// changed number strings to integers where necessary, formatted columns to be uniform


 


  // Wrote cleaned CSV to `data/clean.csv`.
  //Wrote JSON export to `data/export.json` (array of cleaned objects, with types preserved).


=======
# Data Cleaning Log

This file documents the cleaning performed by `Task1-runner.js`.

- Fixed headers: trimmed whitespace, lowercased, replaced spaces with underscores, removed non-alphanumeric characters.
- Normalized types: converted numeric-looking strings to numbers, converted `true`/`false` to booleans.
- Handled nulls: empty strings, `null`, and `n/a` are converted to JSON `null`.
- Exports: cleaned CSV at `data/clean.csv` and JSON at `data/export.json`.

Notes:
- The script is a scaffold; review the header mapping logic if your dataset has nested or complex headers.
- Place your raw CSV at `data/raw.csv` before running the script.

Usage:

```bash
node Task1-runner.js
```
>>>>>>> 0e9bc9423d2110eb45d83597402f8a2e7e4c76f0
