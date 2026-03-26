-- ============================================================
-- Learning Analytics Explorer – Seed Data
-- Run AFTER schema.sql
-- ============================================================

SET search_path TO learning_analytics, public;

-- ── Programs ───────────────────────────────────────────────
INSERT INTO programs (id, name, department, degree_level, duration_semesters) VALUES
(1, 'B.Tech Computer Science and Engineering', 'CSE', 'Undergraduate', 8),
(2, 'B.Tech Electronics and Communication Engineering', 'ECE', 'Undergraduate', 8),
(3, 'M.Tech Computer Science', 'CSE', 'Postgraduate', 4);

-- ── Instructors ────────────────────────────────────────────
INSERT INTO instructors (id, name, email, department) VALUES
(1, 'Dr. Ananya Sharma',   'ananya.sharma@univ.edu',   'CSE'),
(2, 'Dr. Rajesh Kumar',    'rajesh.kumar@univ.edu',    'CSE'),
(3, 'Dr. Priya Menon',     'priya.menon@univ.edu',     'CSE'),
(4, 'Dr. Sunil Reddy',     'sunil.reddy@univ.edu',     'ECE'),
(5, 'Dr. Kavitha Iyer',    'kavitha.iyer@univ.edu',    'ECE');

-- ── Courses ────────────────────────────────────────────────
INSERT INTO courses (id, code, title, credits, department, level, is_elective) VALUES
(1, 'CS201', 'Data Structures',                3, 'CSE', '1st year', FALSE),
(2, 'CS301', 'Algorithms',                     4, 'CSE', '2nd year', FALSE),
(3, 'CS302', 'Database Systems',               3, 'CSE', '2nd year', FALSE),
(4, 'CS401', 'Operating Systems',              3, 'CSE', '2nd year', FALSE),
(5, 'CS402', 'Machine Learning',               3, 'CSE', '3rd year', TRUE),
(6, 'EC201', 'Signals and Systems',            3, 'ECE', '1st year', FALSE),
(7, 'EC301', 'Digital Communication',           3, 'ECE', '2nd year', FALSE),
(8, 'CS501', 'Advanced Database Systems',      3, 'CSE', '3rd year', TRUE);

-- ── Course Offerings (2024-2025 Odd + Even terms) ──────────
INSERT INTO course_offerings (id, course_id, instructor_id, academic_year, term, section, start_date, end_date) VALUES
(1,  1, 1, '2024-2025', 'Odd',  'A', '2024-07-15', '2024-11-30'),
(2,  2, 2, '2024-2025', 'Odd',  'A', '2024-07-15', '2024-11-30'),
(3,  3, 3, '2024-2025', 'Odd',  'A', '2024-07-15', '2024-11-30'),
(4,  4, 1, '2024-2025', 'Even', 'A', '2025-01-10', '2025-05-20'),
(5,  5, 2, '2024-2025', 'Even', 'A', '2025-01-10', '2025-05-20'),
(6,  6, 4, '2024-2025', 'Odd',  'A', '2024-07-15', '2024-11-30'),
(7,  7, 5, '2024-2025', 'Even', 'A', '2025-01-10', '2025-05-20'),
(8,  1, 1, '2025-2026', 'Odd',  'A', '2025-07-14', '2025-11-28'),
(9,  2, 2, '2025-2026', 'Odd',  'A', '2025-07-14', '2025-11-28'),
(10, 3, 3, '2025-2026', 'Odd',  'A', '2025-07-14', '2025-11-28');

-- ── Students (40 students) ─────────────────────────────────
INSERT INTO students (id, college_roll_number, first_name, last_name, email, phone, date_of_birth, gender, admission_year, program_id, current_semester, status) VALUES
( 1, 'CSE2022001', 'Aarav',    'Patel',     'aarav.p@univ.edu',    '9800000001', '2004-03-15', 'Male',   2022, 1, 5, 'active'),
( 2, 'CSE2022002', 'Diya',     'Singh',     'diya.s@univ.edu',     '9800000002', '2004-06-22', 'Female', 2022, 1, 5, 'active'),
( 3, 'CSE2022003', 'Vihaan',   'Gupta',     'vihaan.g@univ.edu',   '9800000003', '2004-01-10', 'Male',   2022, 1, 5, 'active'),
( 4, 'CSE2022004', 'Ananya',   'Reddy',     'ananya.r@univ.edu',   '9800000004', '2004-09-05', 'Female', 2022, 1, 5, 'active'),
( 5, 'CSE2022005', 'Arjun',    'Mehta',     'arjun.m@univ.edu',    '9800000005', '2004-11-30', 'Male',   2022, 1, 5, 'active'),
( 6, 'CSE2023001', 'Ishaan',   'Nair',      'ishaan.n@univ.edu',   '9800000006', '2005-02-18', 'Male',   2023, 1, 3, 'active'),
( 7, 'CSE2023002', 'Saanvi',   'Joshi',     'saanvi.j@univ.edu',   '9800000007', '2005-05-12', 'Female', 2023, 1, 3, 'active'),
( 8, 'CSE2023003', 'Reyansh',  'Verma',     'reyansh.v@univ.edu',  '9800000008', '2005-08-25', 'Male',   2023, 1, 3, 'active'),
( 9, 'CSE2023004', 'Myra',     'Choudhury', 'myra.c@univ.edu',     '9800000009', '2005-04-14', 'Female', 2023, 1, 3, 'active'),
(10, 'CSE2023005', 'Advait',   'Das',       'advait.d@univ.edu',   '9800000010', '2005-07-03', 'Male',   2023, 1, 3, 'active'),
(11, 'CSE2023006', 'Anika',    'Bhat',      'anika.b@univ.edu',    '9800000011', '2005-10-20', 'Female', 2023, 1, 3, 'active'),
(12, 'CSE2023007', 'Kabir',    'Roy',       'kabir.r@univ.edu',    '9800000012', '2005-12-01', 'Male',   2023, 1, 3, 'active'),
(13, 'CSE2023008', 'Riya',     'Chatterjee','riya.ch@univ.edu',    '9800000013', '2005-03-09', 'Female', 2023, 1, 3, 'active'),
(14, 'CSE2024001', 'Vivaan',   'Pillai',    'vivaan.p@univ.edu',   '9800000014', '2006-01-15', 'Male',   2024, 1, 1, 'active'),
(15, 'CSE2024002', 'Tara',     'Saxena',    'tara.s@univ.edu',     '9800000015', '2006-06-28', 'Female', 2024, 1, 1, 'active'),
(16, 'CSE2024003', 'Dhruv',    'Kapoor',    'dhruv.k@univ.edu',    '9800000016', '2006-09-10', 'Male',   2024, 1, 1, 'active'),
(17, 'CSE2024004', 'Kiara',    'Malhotra',  'kiara.m@univ.edu',    '9800000017', '2006-04-05', 'Female', 2024, 1, 1, 'active'),
(18, 'CSE2024005', 'Aadi',     'Sinha',     'aadi.s@univ.edu',     '9800000018', '2006-11-22', 'Male',   2024, 1, 1, 'active'),
(19, 'ECE2022001', 'Rohan',    'Tiwari',    'rohan.t@univ.edu',    '9800000019', '2004-02-28', 'Male',   2022, 2, 5, 'active'),
(20, 'ECE2022002', 'Shreya',   'Mishra',    'shreya.m@univ.edu',   '9800000020', '2004-07-16', 'Female', 2022, 2, 5, 'active'),
(21, 'ECE2022003', 'Karthik',  'Rao',       'karthik.r@univ.edu',  '9800000021', '2004-12-03', 'Male',   2022, 2, 5, 'active'),
(22, 'ECE2023001', 'Neha',     'Pandey',    'neha.p@univ.edu',     '9800000022', '2005-01-30', 'Female', 2023, 2, 3, 'active'),
(23, 'ECE2023002', 'Arun',     'Bhatt',     'arun.b@univ.edu',     '9800000023', '2005-06-18', 'Male',   2023, 2, 3, 'active'),
(24, 'ECE2023003', 'Kavya',    'Kulkarni',  'kavya.k@univ.edu',    '9800000024', '2005-09-07', 'Female', 2023, 2, 3, 'active'),
(25, 'ECE2023004', 'Siddharth','Hegde',     'siddharth.h@univ.edu','9800000025', '2005-03-24', 'Male',   2023, 2, 3, 'active'),
(26, 'ECE2023005', 'Divya',    'Nambiar',   'divya.n@univ.edu',    '9800000026', '2005-08-11', 'Female', 2023, 2, 3, 'active'),
(27, 'CSE2022006', 'Pranav',   'Agarwal',   'pranav.a@univ.edu',   '9800000027', '2004-05-20', 'Male',   2022, 1, 5, 'active'),
(28, 'CSE2022007', 'Meera',    'Iyer',      'meera.i@univ.edu',    '9800000028', '2004-08-14', 'Female', 2022, 1, 5, 'active'),
(29, 'CSE2023009', 'Arnav',    'Deshmukh',  'arnav.d@univ.edu',    '9800000029', '2005-11-06', 'Male',   2023, 1, 3, 'active'),
(30, 'CSE2023010', 'Pooja',    'Sundaram',  'pooja.su@univ.edu',   '9800000030', '2005-02-27', 'Female', 2023, 1, 3, 'active'),
(31, 'CSE2021001', 'Rahul',    'Sharma',    'rahul.sh@univ.edu',   '9800000031', '2003-04-10', 'Male',   2021, 1, 7, 'active'),
(32, 'CSE2021002', 'Sneha',    'Nair',      'sneha.n@univ.edu',    '9800000032', '2003-09-19', 'Female', 2021, 1, 7, 'active'),
(33, 'MTech2024001','Amit',    'Banerjee',  'amit.b@univ.edu',     '9800000033', '2000-06-15', 'Male',   2024, 3, 1, 'active'),
(34, 'MTech2024002','Lakshmi', 'Venkat',    'lakshmi.v@univ.edu',  '9800000034', '2000-10-22', 'Female', 2024, 3, 1, 'active'),
(35, 'CSE2022008', 'Nikhil',   'Dubey',    'nikhil.d@univ.edu',   '9800000035', '2004-07-30', 'Male',   2022, 1, 5, 'active'),
(36, 'CSE2023011', 'Simran',   'Kaur',     'simran.k@univ.edu',   '9800000036', '2005-01-12', 'Female', 2023, 1, 3, 'active'),
(37, 'ECE2024001', 'Varun',    'Gowda',    'varun.g@univ.edu',    '9800000037', '2006-03-08', 'Male',   2024, 2, 1, 'active'),
(38, 'ECE2024002', 'Anjali',   'Prasad',   'anjali.p@univ.edu',   '9800000038', '2006-05-25', 'Female', 2024, 2, 1, 'active'),
(39, 'CSE2021003', 'Vikram',   'Chauhan',  'vikram.c@univ.edu',   '9800000039', '2003-12-17', 'Male',   2021, 1, 8, 'graduated'),
(40, 'CSE2022009', 'Fatima',   'Khan',     'fatima.k@univ.edu',   '9800000040', '2004-10-06', 'Female', 2022, 1, 5, 'active');
