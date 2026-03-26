-- ============================================================
-- Learning Analytics Explorer – Database Schema (DDL)
-- Target: AlloyDB for PostgreSQL (PostgreSQL-compatible)
-- ============================================================

-- Create the schema
CREATE SCHEMA IF NOT EXISTS learning_analytics;
SET search_path TO learning_analytics, public;

-- ── 1. Programs / Degrees ──────────────────────────────────

CREATE TABLE programs (
    id              SERIAL PRIMARY KEY,
    name            VARCHAR(200)  NOT NULL,
    department      VARCHAR(100)  NOT NULL,
    degree_level    VARCHAR(50)   NOT NULL DEFAULT 'Undergraduate',
    duration_semesters INTEGER    NOT NULL DEFAULT 8
);

COMMENT ON TABLE  programs IS 'Academic degree programs offered by the university.';
COMMENT ON COLUMN programs.name IS 'Full name of the program, e.g. B.Tech Computer Science and Engineering.';
COMMENT ON COLUMN programs.department IS 'Department code or name, e.g. CSE, ECE.';
COMMENT ON COLUMN programs.degree_level IS 'Undergraduate, Postgraduate, or Doctoral.';
COMMENT ON COLUMN programs.duration_semesters IS 'Total number of semesters to complete the program.';

-- ── 2. Students ────────────────────────────────────────────

CREATE TABLE students (
    id                  SERIAL PRIMARY KEY,
    college_roll_number VARCHAR(30)   NOT NULL UNIQUE,
    first_name          VARCHAR(100)  NOT NULL,
    last_name           VARCHAR(100)  NOT NULL,
    email               VARCHAR(200)  UNIQUE,
    phone               VARCHAR(20),
    date_of_birth       DATE,
    gender              VARCHAR(20),
    admission_year      INTEGER       NOT NULL,
    program_id          INTEGER       NOT NULL REFERENCES programs(id) ON DELETE RESTRICT,
    current_semester    INTEGER       NOT NULL DEFAULT 1,
    status              VARCHAR(20)   NOT NULL DEFAULT 'active'
                        CHECK (status IN ('active', 'graduated', 'dropped', 'suspended'))
);

COMMENT ON TABLE  students IS 'Enrolled students in the university.';
COMMENT ON COLUMN students.college_roll_number IS 'Unique roll number assigned by the college.';
COMMENT ON COLUMN students.current_semester IS 'The semester the student is currently in (1-based).';
COMMENT ON COLUMN students.status IS 'Enrollment status: active, graduated, dropped, or suspended.';
COMMENT ON COLUMN students.program_id IS 'Foreign key to the academic program the student is enrolled in.';

-- ── 3. Instructors / Faculty ───────────────────────────────

CREATE TABLE instructors (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(200) NOT NULL,
    email       VARCHAR(200) UNIQUE,
    department  VARCHAR(100) NOT NULL
);

COMMENT ON TABLE  instructors IS 'Faculty members who teach courses.';
COMMENT ON COLUMN instructors.department IS 'Department the instructor belongs to.';

-- ── 4. Courses ─────────────────────────────────────────────

CREATE TABLE courses (
    id          SERIAL PRIMARY KEY,
    code        VARCHAR(20)   NOT NULL UNIQUE,
    title       VARCHAR(200)  NOT NULL,
    credits     INTEGER       NOT NULL DEFAULT 3,
    department  VARCHAR(100)  NOT NULL,
    level       VARCHAR(30)   NOT NULL DEFAULT '1st year',
    is_elective BOOLEAN       NOT NULL DEFAULT FALSE
);

COMMENT ON TABLE  courses IS 'Catalog of academic courses.';
COMMENT ON COLUMN courses.code IS 'Course code, e.g. CS201, EC301.';
COMMENT ON COLUMN courses.title IS 'Full title of the course, e.g. Data Structures and Algorithms.';
COMMENT ON COLUMN courses.level IS 'Year level: 1st year, 2nd year, 3rd year, 4th year.';
COMMENT ON COLUMN courses.is_elective IS 'Whether the course is an elective (true) or core (false).';

-- ── 5. Course Offerings ────────────────────────────────────

CREATE TABLE course_offerings (
    id              SERIAL PRIMARY KEY,
    course_id       INTEGER      NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    instructor_id   INTEGER      NOT NULL REFERENCES instructors(id) ON DELETE SET NULL,
    academic_year   VARCHAR(20)  NOT NULL,
    term            VARCHAR(20)  NOT NULL DEFAULT 'Odd',
    section         VARCHAR(10)  NOT NULL DEFAULT 'A',
    start_date      DATE,
    end_date        DATE
);

COMMENT ON TABLE  course_offerings IS 'A specific offering of a course in a given academic year and term, taught by an instructor.';
COMMENT ON COLUMN course_offerings.academic_year IS 'Academic year, e.g. 2024-2025.';
COMMENT ON COLUMN course_offerings.term IS 'Semester or term: Odd (Fall/Monsoon) or Even (Spring).';
COMMENT ON COLUMN course_offerings.section IS 'Section label, e.g. A, B.';

-- ── 6. Course Registrations / Enrollments ──────────────────

CREATE TABLE course_registrations (
    id                  SERIAL PRIMARY KEY,
    student_id          INTEGER     NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    course_offering_id  INTEGER     NOT NULL REFERENCES course_offerings(id) ON DELETE CASCADE,
    registered_on       DATE        NOT NULL DEFAULT CURRENT_DATE,
    status              VARCHAR(20) NOT NULL DEFAULT 'enrolled'
                        CHECK (status IN ('enrolled', 'dropped', 'completed', 'failed')),
    UNIQUE (student_id, course_offering_id)
);

COMMENT ON TABLE  course_registrations IS 'Student enrollments in specific course offerings.';
COMMENT ON COLUMN course_registrations.status IS 'Registration status: enrolled, dropped, completed, or failed.';

-- ── 7. Attendance Sessions ─────────────────────────────────

CREATE TABLE attendance_sessions (
    id                  SERIAL PRIMARY KEY,
    course_offering_id  INTEGER      NOT NULL REFERENCES course_offerings(id) ON DELETE CASCADE,
    session_date        DATE         NOT NULL,
    start_time          TIME,
    end_time            TIME,
    topic               VARCHAR(300),
    session_type        VARCHAR(30)  NOT NULL DEFAULT 'lecture'
                        CHECK (session_type IN ('lecture', 'lab', 'tutorial'))
);

COMMENT ON TABLE  attendance_sessions IS 'Individual class sessions (lectures, labs, tutorials) for a course offering.';
COMMENT ON COLUMN attendance_sessions.topic IS 'Topic covered in this session.';

-- ── 8. Attendance Records ──────────────────────────────────

CREATE TABLE attendance_records (
    id                      SERIAL PRIMARY KEY,
    attendance_session_id   INTEGER      NOT NULL REFERENCES attendance_sessions(id) ON DELETE CASCADE,
    student_id              INTEGER      NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    status                  VARCHAR(20)  NOT NULL DEFAULT 'present'
                            CHECK (status IN ('present', 'absent', 'late', 'excused')),
    recorded_at             TIMESTAMP    NOT NULL DEFAULT NOW(),
    UNIQUE (attendance_session_id, student_id)
);

COMMENT ON TABLE  attendance_records IS 'Per-student attendance for each session.';
COMMENT ON COLUMN attendance_records.status IS 'Attendance status: present, absent, late, or excused.';

-- ── 9. Assessments ─────────────────────────────────────────

CREATE TABLE assessments (
    id                  SERIAL PRIMARY KEY,
    course_offering_id  INTEGER      NOT NULL REFERENCES course_offerings(id) ON DELETE CASCADE,
    name                VARCHAR(200) NOT NULL,
    type                VARCHAR(30)  NOT NULL DEFAULT 'quiz'
                        CHECK (type IN ('quiz', 'midterm', 'final', 'assignment', 'project')),
    max_score           NUMERIC(6,2) NOT NULL DEFAULT 100,
    weight_percentage   NUMERIC(5,2) NOT NULL DEFAULT 0
                        CHECK (weight_percentage BETWEEN 0 AND 100),
    due_date            DATE
);

COMMENT ON TABLE  assessments IS 'Assessments (quizzes, midterms, finals, assignments, projects) for a course offering.';
COMMENT ON COLUMN assessments.max_score IS 'Maximum possible score for this assessment.';
COMMENT ON COLUMN assessments.weight_percentage IS 'Weight of this assessment in the final grade (0-100).';

-- ── 10. Assessment Scores ──────────────────────────────────

CREATE TABLE assessment_scores (
    id              SERIAL PRIMARY KEY,
    assessment_id   INTEGER        NOT NULL REFERENCES assessments(id) ON DELETE CASCADE,
    student_id      INTEGER        NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    score           NUMERIC(6,2)   NOT NULL CHECK (score >= 0),
    submitted_at    TIMESTAMP      DEFAULT NOW(),
    UNIQUE (assessment_id, student_id)
);

COMMENT ON TABLE  assessment_scores IS 'Individual student scores on assessments.';
COMMENT ON COLUMN assessment_scores.score IS 'Score achieved by the student (must be >= 0 and ideally <= max_score of the assessment).';

-- ── 11. Concepts / Topics ──────────────────────────────────

CREATE TABLE concepts (
    id               SERIAL PRIMARY KEY,
    course_id        INTEGER      NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    name             VARCHAR(200) NOT NULL,
    description      TEXT,
    difficulty_level INTEGER      NOT NULL DEFAULT 3
                     CHECK (difficulty_level BETWEEN 1 AND 5)
);

COMMENT ON TABLE  concepts IS 'Key concepts or topics within a course (e.g. Recursion, B-trees).';
COMMENT ON COLUMN concepts.difficulty_level IS 'Difficulty from 1 (easy) to 5 (very hard).';

-- ── 12. Assessment–Concept Mapping ─────────────────────────

CREATE TABLE assessment_concepts (
    assessment_id   INTEGER NOT NULL REFERENCES assessments(id) ON DELETE CASCADE,
    concept_id      INTEGER NOT NULL REFERENCES concepts(id) ON DELETE CASCADE,
    PRIMARY KEY (assessment_id, concept_id)
);

COMMENT ON TABLE assessment_concepts IS 'Maps which concepts are tested by each assessment.';

-- ── Indexes for performance ────────────────────────────────

CREATE INDEX idx_students_program     ON students(program_id);
CREATE INDEX idx_students_semester    ON students(current_semester);
CREATE INDEX idx_co_course            ON course_offerings(course_id);
CREATE INDEX idx_co_term              ON course_offerings(academic_year, term);
CREATE INDEX idx_cr_student           ON course_registrations(student_id);
CREATE INDEX idx_cr_offering          ON course_registrations(course_offering_id);
CREATE INDEX idx_as_offering          ON attendance_sessions(course_offering_id);
CREATE INDEX idx_ar_session           ON attendance_records(attendance_session_id);
CREATE INDEX idx_ar_student           ON attendance_records(student_id);
CREATE INDEX idx_assess_offering      ON assessments(course_offering_id);
CREATE INDEX idx_ascore_assessment    ON assessment_scores(assessment_id);
CREATE INDEX idx_ascore_student       ON assessment_scores(student_id);
CREATE INDEX idx_concepts_course      ON concepts(course_id);
