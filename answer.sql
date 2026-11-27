 =====================================================================
-- Question 1: Creating a Complete Database Backup
-- =====================================================================
-- Command to run in system terminal:
mysqldump -u root -p sales > sales_backup.sql
--
-- Explanation:
-- This command uses mysqldump to create a complete backup (both table
-- structures and data) of the 'sales' database.
--   -u root       : Connects to MySQL as the 'root' user.
--   -p            : Prompts interactively for the password rather than
--                   exposing it in plain text on the command line.
--   sales         : Specifies the target database to export.
--   > sales_backup.sql : Redirects the SQL output into sales_backup.sql.
--
-- Why regular backups are important:
-- Regular backups protect against hardware failure, accidental data loss
-- (such as unintended DELETE or DROP statements), software bugs, and
-- corruption. They also provide a safe rollback point before major
-- schema or data changes, support migrations and testing environments,
-- and help maintain business continuity.


-- =====================================================================
-- Question 2: Backing Up All Databases
-- =====================================================================
-- Command to run in system terminal:
mysqldump -u root -p --all-databases > all_databases_backup.sql
--
-- Explanation:
-- This command exports every database on the MySQL server into a single
-- SQL dump file.
--   -u root          : Authenticates as 'root' to access all databases.
--   -p               : Prompts securely for the password.
--   --all-databases  : Dumps all databases on the server (including
--                      'sales', other application databases, and system
--                      schemas).
--   > all_databases_backup.sql : Saves the output to
--                                all_databases_backup.sql.
--
-- Why backing up all databases is important before server migration:
-- Backing up all databases captures the full server state rather than a
-- single schema, preserves cross-database relationships, shared lookup
-- data, routines, and permissions/system tables, reduces migration
-- downtime and risk, and gives you a complete recovery snapshot if an
-- issue occurs during migration.


-- =====================================================================
-- Question 3: Generating a Data-Only Database Backup
-- =====================================================================
-- Command to run in system terminal:
mysqldump -u root -p --no-create-info sales > sales_data_only.sql
--
-- Explanation:
-- This command exports only the row data (INSERT statements) from the
-- 'sales' database without CREATE TABLE statements.
--   -u root          : Connects as the 'root' user.
--   -p               : Prompts securely for the password.
--   --no-create-info : Omits DDL table-creation statements so only
--                      data rows are included.
--   sales            : Targets the 'sales' database.
--   > sales_data_only.sql : Writes the data-only SQL dump to
--                           sales_data_only.sql.
--
-- Why data-only backups are useful:
-- Data-only backups are ideal when the database schema and tables
-- already exist and you only want to populate or refresh rows, seed
-- test or staging environments without altering existing table
-- definitions, or recover data into intact tables.
