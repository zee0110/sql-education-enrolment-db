-- =====================================================================
-- NSW Education Enrolment Database — Schema (standard SQL)
-- Runs on MySQL / SQL Server / PostgreSQL / SQLite (ANSI-compatible)
-- A normalised relational design: schools, years, and an enrolment fact.
-- =====================================================================

CREATE TABLE region (
    region_id     INTEGER PRIMARY KEY,
    region_name   VARCHAR(80) NOT NULL,
    remoteness    VARCHAR(40) NOT NULL
);

CREATE TABLE school (
    school_id     INTEGER PRIMARY KEY,
    school_name   VARCHAR(120) NOT NULL,
    school_type   VARCHAR(40)  NOT NULL,   -- Primary / Secondary / Central
    region_id     INTEGER NOT NULL,
    capacity      INTEGER NOT NULL,
    FOREIGN KEY (region_id) REFERENCES region(region_id)
);

CREATE TABLE enrolment (
    enrolment_id  INTEGER PRIMARY KEY,
    school_id     INTEGER NOT NULL,
    school_year   INTEGER NOT NULL,
    enrolments    INTEGER NOT NULL,
    FOREIGN KEY (school_id) REFERENCES school(school_id)
);
