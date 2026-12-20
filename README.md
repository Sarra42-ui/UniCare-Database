# UniCare | Dormitory service database

Ten InnoDB tables, eleven foreign keys and four fictional service requests. The database stores the current state of a report. It does not enforce read permissions.

## MySQL 8.0.46 and Workbench

Use a disposable local instance only. The setup and dump both drop tables. Back up existing work. Do not run them against a live service.

1. Run UniCare_Course_10_Table_Setup.sql. Alternatively, on an empty test instance create and select unicare_course_db and import UniCare_Database_Dump.sql in that schema. The dump preserves the original timestamps. Use one route.
2. Run 02_sensitive_reports.sql after loading. This adds two triggers to reject standard confidentiality for sensitive categories. Reapply after resetting the schema. Changing a category flag does not rewrite existing cases.
3. Run UniCare_Course_10_Table_Verification.sql for the eight original checks. Expect 10 tables and 46 rows total. The joined queue has 4 references including UC-2026-0003 with no assigned staff.
4. In a clean session run 04_testing.sql. Requires trigger and routine permissions for the extension and test procedure. Expect 11 foreign keys, 2 triggers, zero category conflicts and seven flags equal to 1. The procedure rolls back test changes. DDL commits and attempted inserts may advance auto-increment. Test only on the original fixture.

A separate MySQL 8.0.46 test schema ran the same trigger bodies and procedure checks on 20 December 2026. All seven flags were 1. The four sample reports had zero confidentiality conflicts. The original dump predates the triggers. No application credentials are included.

## Independent test

From this folder run `python test_model.py` with Python 3.10+ and assertions enabled. Use only with the supplied SQL files. The script translates this specific fixture into SQLite in memory, runs queries 4–8 and checks six expected failures. It measures a separate synthetic student history query at three sizes. See results.txt for one recorded run. This does not measure MySQL server speed or test its trigger syntax.
