V14.8.2 - complete package (V14.8.1 + local database configuration removed)
1. Back up your site folder, Database.config and the database.
2. Copy this package over the site, same paths. Database.config is NOT in the package, so your server's own is kept. (New server: use Database.config.template or open HybridSetup.aspx from the server itself.)
3. Create Secrets.config from Secrets.config.template (recovery hash, TotpEncryptionKey, optional read-only SQL login). Read RELEASE_NOTES_V14.8.2.txt first.
4. Build and smoke-test: Login (incl. two-step), Dashboard, Employees, Attendance, Payroll, Loans, Reports, Organizations, Backup, Setup, HybridSetup (Cloud A / Cloud B).
5. Run Tests\CalculatorTests.exe (build command is at the top of Tests\CalculatorTests.cs).
Not compiled/tested in the build environment.
