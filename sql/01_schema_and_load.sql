DROP TABLE IF EXISTS campus_recruitment;
DROP TABLE IF EXISTS nirf_placement_stats;

CREATE TABLE campus_recruitment (
    sl_no           INTEGER PRIMARY KEY,
    gender          VARCHAR(1) NOT NULL,
    ssc_p           NUMERIC(5, 2) NOT NULL,
    ssc_b           VARCHAR(20) NOT NULL,
    hsc_p           NUMERIC(5, 2) NOT NULL,
    hsc_b           VARCHAR(20) NOT NULL,
    hsc_s           VARCHAR(20) NOT NULL,
    degree_p        NUMERIC(5, 2) NOT NULL,
    degree_t        VARCHAR(30) NOT NULL,
    workex          VARCHAR(3) NOT NULL,
    etest_p         NUMERIC(5, 2) NOT NULL,
    specialisation  VARCHAR(20) NOT NULL,
    mba_p           NUMERIC(5, 2) NOT NULL,
    status          VARCHAR(15) NOT NULL,
    salary          NUMERIC(12, 2)
);

CREATE TABLE nirf_placement_stats (
    institute_name      VARCHAR(100) NOT NULL,
    nirf_rank_band      VARCHAR(20) NOT NULL,
    academic_year       VARCHAR(10) NOT NULL,
    graduating_students INTEGER NOT NULL,
    placed_students     INTEGER NOT NULL,
    median_salary_lpa   NUMERIC(6, 2) NOT NULL
);

COPY campus_recruitment
FROM '/data/campus_recruitment.csv'
WITH (FORMAT csv, HEADER true, NULL '');

COPY nirf_placement_stats
FROM '/data/nirf_placement_stats.csv'
WITH (FORMAT csv, HEADER true, NULL '');
