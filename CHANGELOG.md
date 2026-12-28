## V14.8.2 - Local database configuration removed
- `HybridSetup.aspx` / `.cs`: removed the "Local SQL Server (client SSMS server)" option, Windows Authentication, and "create database if missing". Only Cloud A (somee.com) and Cloud B (bsite.net) remain, with SQL login.
- `Database.config.template`: local SQL Server examples removed.
- Package no longer contains the machine-encrypted `Database.config`; a copy-over upgrade keeps the server's own.
- Removed `VERSION_13.4_ThreeDatabaseConfigs.txt`; marked the local-path line in the V14.7 note as historical.
- No schema, data, Auth or payroll changes. Servers with an existing saved connection string keep working. See `VERSION_14.8.2_LOCAL_DATABASE_REMOVED.txt`.

## V14.8.1 - Security and payroll-correctness fixes (complete package)
**Security**
- Loans: edit/load/recalculate queries are now scoped to the signed-in tenant; the edit no longer rewrites TenantID (cross-tenant access fix).
- Global.asax: every .aspx/.ashx except Default, Login, Register, Signup, Setup and SuperAdminReset now requires a signed-in session, so a page that forgets `Auth.Require*()` is no longer open.
- Secrets moved out of Web.config into Secrets.config (see Secrets.config.template). Super User web recovery now ships OFF.
- TOTP secrets can be encrypted at rest (appSetting TotpEncryptionKey); legacy plaintext secrets are migrated at next sign-in.
- SQL console: optional SELECT-only connection (SqlConsoleReadOnlyConnection); read-only mode now runs in a transaction that is never committed.
- Application_Start no longer swallows a failure to register the database-backed statutory rules resolver; it is logged.
- Removed AdSense tags and the autoplay-music script from public pages.

**Payroll**
- ESI eligibility now tests full monthly gross wages against the 21,000 ceiling (was Basic); contribution is on earned wages and rounded up.
- PF and net pay round half-up instead of banker's rounding; wage bases are rounded to paise first.
- Default PF wage cap is now 15,000 (flat 1,800 above it) for NEW databases. Existing databases keep their seeded rows; change them on StatutoryRules.aspx.
- Leaves are limited to the month length; negative standard salary is treated as zero; PayrollResult.Warning flags negative net pay. Added EmployerPf.
- The 9-argument Calculate overload (rules chosen by today's date) is marked [Obsolete].
- Tests rewritten with hand-computed expectations plus invariant checks (the old grid only compared the calculator with its own previous formulas).

## V14.8 – New design (Fintech light + dark mode)
- New design system in `Content/site.css`; all existing class names kept, so every page is restyled without logic changes.
- Light/dark theme toggle (`Content/theme.js`), remembered per browser, follows the device setting on first visit; printing is always light.
- `Site.Master`: new top app bar, active-page highlight, Admin dropdown, mobile menu. Permission checks unchanged.
- Dashboard: KPI cards, take-home ring, deduction bars, quick actions (`Dashboard.aspx` + `BuildInsights()` in code-behind). NewUserDashboard: 3-step welcome.
- Standalone pages (Login, Register, Signup, SuperAdminReset, SuperAdminRecoveryKey, Setup, TwoStepSetup, LicenseAdmin, BackupRestore, HybridSetup) moved from inline styles to the shared stylesheet; slim header with dark-mode toggle on admin pages.
- Organizations status colours use theme variables.
- No database, Auth or payroll-calculation changes.

# Changelog

## V14.5 – Super Admin authenticator-protected recovery
**Recovery security**
- Web recovery remains enabled but now requires the existing PBKDF2 recovery key plus a valid authenticator TOTP code or one unused backup code for the selected Super User.
- Authenticator must be enrolled in advance through `TwoStepSetup.aspx` while signed in; the public recovery page cannot enroll a new device.
- Removed the public recovery option to disable two-step sign-in.
- Preserved the existing recovery-key hash, HTTPS gate, session/ViewState binding, and database-backed throttling; added account-specific recovery throttling.
- Cloud A and Cloud B remain separate databases; enroll and test each deployment independently.
- Existing TOTP secret storage format is unchanged (plaintext in the Users table); see `VERSION_14.5_SUPERADMIN_AUTHENTICATOR_RECOVERY.txt` for the limitation and deployment steps.
- Full .NET Framework compilation and live hosting tests were not available; static package checks passed.

## V14 – Security hardening and rule-driven payroll
**Security**
- DB-backed login throttling (`LoginThrottle.cs`, table `LoginAttempts`): 5 failures / 15 min locks a username; IP limit 20. Applied in `Login.aspx.cs`.
- Web.config: security headers (HSTS, nosniff, X-Frame-Options, Referrer-Policy, Permissions-Policy, report-only CSP), forms cookie `requireSSL`, version header off, 10 MB request cap. Optional HTTPS redirect included (commented).
- CSRF: `ViewStateUserKey` set in `Site.Master` for signed-in pages.
- Database Manager SQL console is SELECT-only by default (`SqlConsoleReadOnly`).
- Removed SQL login name from `VERSION_13.txt`.

**Recovery**
- `SuperAdminReset.aspx` rewritten for V14: database-backed throttling (`LoginThrottle`), `CompleteRequest` instead of `Response.End`, clears lockouts, optional "turn off two-step", expiry/IP/HTTPS gates kept. Ships disabled.
- `Offline_Tools/SuperAdminReset`: console tool rewritten with `build.bat`, `--disable-2fa`, automatic lockout clearing, tolerance for missing optional columns, safer connection-string handling.

**Payroll**
- New `StatutoryRules` table and admin page (`StatutoryRules.aspx`): PF, ESI, PT and Basic % are effective-dated and can be overridden per entity. Defaults equal the V13 hard-coded values, so results do not change until a rule is added.
- `PayrollCalculator` keeps its V13 signature; new overload accepts rules. `Payroll.aspx.cs` (processing and template build) now passes the selected payroll month, so past months use the rates in force at that time.
- `Tests/CalculatorTests.cs`: hand-verified cases plus a regression grid against the V13 formulas.

## V13.x and earlier
See the original `VERSION_*.txt` files.

## V14.8.1 – Music player removed
- Removed `Content/visit-music-continuous.js` (local music player, IndexedDB/localStorage audio data).
- Removed its script references from `Site.Master`, `Login.aspx`, `index.html`, `Default.aspx`.
- Removed `VisitMusicFile` setting and the `.mp3` MIME mapping from `Web.config`.
