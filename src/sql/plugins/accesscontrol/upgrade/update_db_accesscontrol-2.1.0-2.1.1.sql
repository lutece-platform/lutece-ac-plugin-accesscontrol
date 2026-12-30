-- liquibase formatted sql
--
-- Brings a database of the released 2.1.0 to 2.1.1. These changes were first written in update_db_accesscontrol-2.0.2-2.1.0.sql, after
-- 2.1.0 was built: a database already at 2.1.0 never runs a script whose target is 2.1.0 or below. The guards mark a change that is
-- already there as ran.
--

-- changeset accesscontrol:update_db_accesscontrol-2.1.0-2.1.1-creation-date.sql dbms:mariadb,mysql
-- preconditions onFail:MARK_RAN onError:WARN
-- precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = database() AND table_name = 'accesscontrol_accesscontrol' AND column_name = 'creation_date' AND data_type = 'date'
-- comment formerly update_db_accesscontrol-2.0.2-2.1.0-creation-date.sql
-- comment: the create scripts of the v7 releases 1.0.0 to 1.0.4 declared creation_date as DATE, the TIMESTAMP of the current create script never reached their databases (the time of creation was lost)
ALTER TABLE accesscontrol_accesscontrol MODIFY COLUMN creation_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- changeset accesscontrol:update_db_accesscontrol-2.1.0-2.1.1-creation-date-postgresql.sql dbms:postgresql
-- preconditions onFail:MARK_RAN onError:WARN
-- precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = current_schema() AND table_name = 'accesscontrol_accesscontrol' AND column_name = 'creation_date' AND data_type = 'date'
-- comment formerly update_db_accesscontrol-2.0.2-2.1.0-creation-date-postgresql.sql
-- comment: PostgreSQL twin of the block above
ALTER TABLE accesscontrol_accesscontrol ALTER COLUMN creation_date TYPE TIMESTAMP USING creation_date::timestamp, ALTER COLUMN creation_date SET DEFAULT CURRENT_TIMESTAMP;
