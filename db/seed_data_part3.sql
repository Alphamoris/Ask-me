-- ============================================================
-- Seed Data Part 3 – Attendance Records, Assessments, Scores,
--                     Concepts, Assessment-Concept Mapping
-- Run AFTER seed_data_part2.sql
-- ============================================================

SET search_path TO learning_analytics, public;

-- =============================================
-- ATTENDANCE RECORDS for DS offering 8
-- Students 6-13, 29, 30, 36 across 20 sessions
-- Varied attendance: some good, some bad
-- =============================================

-- Helper: generate records for each student for each DS session (1-20)
-- Student 6 (Ishaan): GOOD attendance ~90%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,6,'present'),(2,6,'present'),(3,6,'present'),(4,6,'present'),(5,6,'present'),
(6,6,'present'),(7,6,'absent'),(8,6,'present'),(9,6,'present'),(10,6,'present'),
(11,6,'present'),(12,6,'present'),(13,6,'present'),(14,6,'present'),(15,6,'present'),
(16,6,'present'),(17,6,'present'),(18,6,'absent'),(19,6,'present'),(20,6,'present');

-- Student 7 (Saanvi): BAD attendance ~55%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,7,'present'),(2,7,'absent'),(3,7,'absent'),(4,7,'present'),(5,7,'absent'),
(6,7,'absent'),(7,7,'present'),(8,7,'absent'),(9,7,'absent'),(10,7,'present'),
(11,7,'absent'),(12,7,'present'),(13,7,'absent'),(14,7,'present'),(15,7,'present'),
(16,7,'absent'),(17,7,'absent'),(18,7,'present'),(19,7,'absent'),(20,7,'present');

-- Student 8 (Reyansh): MODERATE attendance ~70%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,8,'present'),(2,8,'present'),(3,8,'absent'),(4,8,'present'),(5,8,'present'),
(6,8,'absent'),(7,8,'present'),(8,8,'present'),(9,8,'absent'),(10,8,'present'),
(11,8,'absent'),(12,8,'present'),(13,8,'present'),(14,8,'absent'),(15,8,'present'),
(16,8,'present'),(17,8,'absent'),(18,8,'present'),(19,8,'absent'),(20,8,'present');

-- Student 9 (Myra): BAD attendance ~50%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,9,'present'),(2,9,'absent'),(3,9,'absent'),(4,9,'present'),(5,9,'absent'),
(6,9,'absent'),(7,9,'absent'),(8,9,'present'),(9,9,'absent'),(10,9,'present'),
(11,9,'absent'),(12,9,'absent'),(13,9,'present'),(14,9,'absent'),(15,9,'present'),
(16,9,'absent'),(17,9,'absent'),(18,9,'present'),(19,9,'absent'),(20,9,'present');

-- Student 10 (Advait): GOOD attendance ~85%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,10,'present'),(2,10,'present'),(3,10,'present'),(4,10,'present'),(5,10,'present'),
(6,10,'present'),(7,10,'present'),(8,10,'absent'),(9,10,'present'),(10,10,'present'),
(11,10,'present'),(12,10,'absent'),(13,10,'present'),(14,10,'present'),(15,10,'present'),
(16,10,'absent'),(17,10,'present'),(18,10,'present'),(19,10,'present'),(20,10,'present');

-- Student 11 (Anika): GOOD attendance ~80%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,11,'present'),(2,11,'present'),(3,11,'present'),(4,11,'absent'),(5,11,'present'),
(6,11,'present'),(7,11,'present'),(8,11,'present'),(9,11,'absent'),(10,11,'present'),
(11,11,'absent'),(12,11,'present'),(13,11,'present'),(14,11,'present'),(15,11,'absent'),
(16,11,'present'),(17,11,'present'),(18,11,'present'),(19,11,'present'),(20,11,'present');

-- Student 12 (Kabir): LOW attendance ~45%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,12,'absent'),(2,12,'present'),(3,12,'absent'),(4,12,'absent'),(5,12,'present'),
(6,12,'absent'),(7,12,'absent'),(8,12,'present'),(9,12,'absent'),(10,12,'absent'),
(11,12,'present'),(12,12,'absent'),(13,12,'absent'),(14,12,'present'),(15,12,'absent'),
(16,12,'absent'),(17,12,'present'),(18,12,'absent'),(19,12,'absent'),(20,12,'present');

-- Student 13 (Riya): MODERATE ~75% exactly
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,13,'present'),(2,13,'present'),(3,13,'present'),(4,13,'absent'),(5,13,'present'),
(6,13,'present'),(7,13,'absent'),(8,13,'present'),(9,13,'present'),(10,13,'absent'),
(11,13,'present'),(12,13,'present'),(13,13,'present'),(14,13,'absent'),(15,13,'present'),
(16,13,'present'),(17,13,'absent'),(18,13,'present'),(19,13,'present'),(20,13,'present');

-- Student 29 (Arnav): LOW ~60%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,29,'present'),(2,29,'absent'),(3,29,'present'),(4,29,'absent'),(5,29,'present'),
(6,29,'absent'),(7,29,'absent'),(8,29,'present'),(9,29,'absent'),(10,29,'present'),
(11,29,'absent'),(12,29,'absent'),(13,29,'present'),(14,29,'absent'),(15,29,'present'),
(16,29,'present'),(17,29,'absent'),(18,29,'absent'),(19,29,'present'),(20,29,'absent');

-- Student 30 (Pooja): GOOD ~85%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,30,'present'),(2,30,'present'),(3,30,'present'),(4,30,'present'),(5,30,'absent'),
(6,30,'present'),(7,30,'present'),(8,30,'present'),(9,30,'absent'),(10,30,'present'),
(11,30,'present'),(12,30,'present'),(13,30,'absent'),(14,30,'present'),(15,30,'present'),
(16,30,'present'),(17,30,'present'),(18,30,'present'),(19,30,'present'),(20,30,'present');

-- Student 36 (Simran): MODERATE ~65%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(1,36,'present'),(2,36,'absent'),(3,36,'present'),(4,36,'present'),(5,36,'absent'),
(6,36,'absent'),(7,36,'present'),(8,36,'absent'),(9,36,'present'),(10,36,'absent'),
(11,36,'present'),(12,36,'absent'),(13,36,'present'),(14,36,'present'),(15,36,'absent'),
(16,36,'present'),(17,36,'absent'),(18,36,'absent'),(19,36,'present'),(20,36,'present');

-- =============================================
-- ATTENDANCE for Algorithms offering 9 (sessions 21-35)
-- Students 1-5, 27, 28, 35, 40
-- =============================================

-- Student 1 (Aarav): GOOD ~87%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,1,'present'),(22,1,'present'),(23,1,'present'),(24,1,'absent'),(25,1,'present'),
(26,1,'present'),(27,1,'present'),(28,1,'present'),(29,1,'absent'),(30,1,'present'),
(31,1,'present'),(32,1,'present'),(33,1,'present'),(34,1,'present'),(35,1,'present');

-- Student 2 (Diya): LOW ~53%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,2,'present'),(22,2,'absent'),(23,2,'absent'),(24,2,'present'),(25,2,'absent'),
(26,2,'present'),(27,2,'absent'),(28,2,'absent'),(29,2,'present'),(30,2,'absent'),
(31,2,'absent'),(32,2,'present'),(33,2,'absent'),(34,2,'present'),(35,2,'present');

-- Student 3 (Vihaan): MODERATE ~73%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,3,'present'),(22,3,'present'),(23,3,'absent'),(24,3,'present'),(25,3,'present'),
(26,3,'absent'),(27,3,'present'),(28,3,'present'),(29,3,'present'),(30,3,'absent'),
(31,3,'present'),(32,3,'absent'),(33,3,'present'),(34,3,'present'),(35,3,'present');

-- Student 4 (Ananya): GOOD ~93%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,4,'present'),(22,4,'present'),(23,4,'present'),(24,4,'present'),(25,4,'present'),
(26,4,'present'),(27,4,'absent'),(28,4,'present'),(29,4,'present'),(30,4,'present'),
(31,4,'present'),(32,4,'present'),(33,4,'present'),(34,4,'present'),(35,4,'present');

-- Student 5 (Arjun): MODERATE ~67%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,5,'present'),(22,5,'absent'),(23,5,'present'),(24,5,'absent'),(25,5,'present'),
(26,5,'absent'),(27,5,'present'),(28,5,'present'),(29,5,'absent'),(30,5,'present'),
(31,5,'absent'),(32,5,'present'),(33,5,'absent'),(34,5,'present'),(35,5,'present');

-- Student 27 (Pranav): GOOD ~80%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,27,'present'),(22,27,'present'),(23,27,'present'),(24,27,'absent'),(25,27,'present'),
(26,27,'present'),(27,27,'absent'),(28,27,'present'),(29,27,'present'),(30,27,'absent'),
(31,27,'present'),(32,27,'present'),(33,27,'present'),(34,27,'present'),(35,27,'present');

-- Student 28 (Meera): MODERATE ~67%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,28,'present'),(22,28,'absent'),(23,28,'present'),(24,28,'present'),(25,28,'absent'),
(26,28,'present'),(27,28,'absent'),(28,28,'present'),(29,28,'absent'),(30,28,'present'),
(31,28,'absent'),(32,28,'present'),(33,28,'present'),(34,28,'absent'),(35,28,'present');

-- Student 35 (Nikhil): LOW ~47%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,35,'absent'),(22,35,'present'),(23,35,'absent'),(24,35,'absent'),(25,35,'present'),
(26,35,'absent'),(27,35,'absent'),(28,35,'present'),(29,35,'absent'),(30,35,'present'),
(31,35,'absent'),(32,35,'absent'),(33,35,'present'),(34,35,'absent'),(35,35,'present');

-- Student 40 (Fatima): GOOD ~80%
INSERT INTO attendance_records (attendance_session_id, student_id, status) VALUES
(21,40,'present'),(22,40,'present'),(23,40,'present'),(24,40,'present'),(25,40,'absent'),
(26,40,'present'),(27,40,'present'),(28,40,'absent'),(29,40,'present'),(30,40,'present'),
(31,40,'present'),(32,40,'absent'),(33,40,'present'),(34,40,'present'),(35,40,'absent');


-- =============================================
-- ASSESSMENTS
-- =============================================

-- DS offering 8 assessments
INSERT INTO assessments (id, course_offering_id, name, type, max_score, weight_percentage, due_date) VALUES
(1,  8, 'DS Quiz 1',       'quiz',       50,  10, '2025-07-25'),
(2,  8, 'DS Midterm',      'midterm',   100,  25, '2025-08-15'),
(3,  8, 'DS Assignment 1', 'assignment', 50,  10, '2025-08-08'),
(4,  8, 'DS Quiz 2',       'quiz',       50,  10, '2025-08-29'),
(5,  8, 'DS Final Exam',   'final',     100,  35, '2025-11-20'),
(6,  8, 'DS Project',      'project',   100,  10, '2025-10-30');

-- Algorithms offering 9 assessments
INSERT INTO assessments (id, course_offering_id, name, type, max_score, weight_percentage, due_date) VALUES
(7,  9, 'Algo Quiz 1',       'quiz',       50,  10, '2025-07-25'),
(8,  9, 'Algo Midterm',      'midterm',   100,  30, '2025-08-15'),
(9,  9, 'Algo Assignment 1', 'assignment', 50,  10, '2025-08-08'),
(10, 9, 'Algo Quiz 2',       'quiz',       50,  10, '2025-08-29'),
(11, 9, 'Algo Final Exam',   'final',     100,  40, '2025-11-20');

-- DBMS offering 10 assessments
INSERT INTO assessments (id, course_offering_id, name, type, max_score, weight_percentage, due_date) VALUES
(12, 10, 'DBMS Quiz 1',       'quiz',       50,  10, '2025-07-28'),
(13, 10, 'DBMS Midterm',      'midterm',   100,  25, '2025-08-12'),
(14, 10, 'DBMS Assignment 1', 'assignment', 50,  15, '2025-08-06'),
(15, 10, 'DBMS Final Exam',   'final',     100,  40, '2025-11-22'),
(16, 10, 'DBMS Project',      'project',   100,  10, '2025-10-25');


-- =============================================
-- ASSESSMENT SCORES – DS offering 8
-- Students: 6,7,8,9,10,11,12,13,29,30,36
-- =============================================

-- DS Quiz 1 (id=1, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(1,6,42),(1,7,28),(1,8,35),(1,9,22),(1,10,45),(1,11,38),(1,12,18),(1,13,40),(1,29,30),(1,30,44),(1,36,33);

-- DS Midterm (id=2, max=100)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(2,6,78),(2,7,52),(2,8,65),(2,9,45),(2,10,88),(2,11,72),(2,12,35),(2,13,70),(2,29,55),(2,30,82),(2,36,60);

-- DS Assignment 1 (id=3, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(3,6,45),(3,7,30),(3,8,38),(3,9,25),(3,10,48),(3,11,42),(3,12,20),(3,13,40),(3,29,32),(3,30,46),(3,36,35);

-- DS Quiz 2 (id=4, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(4,6,40),(4,7,35),(4,8,32),(4,9,28),(4,10,46),(4,11,39),(4,12,22),(4,13,38),(4,29,34),(4,30,42),(4,36,30);


-- ALGO scores – Algo Quiz 1 (id=7, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(7,1,44),(7,2,38),(7,3,35),(7,4,48),(7,5,30),(7,27,42),(7,28,36),(7,35,25),(7,40,40);

-- Algo Midterm (id=8, max=100)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(8,1,85),(8,2,72),(8,3,68),(8,4,92),(8,5,55),(8,27,80),(8,28,65),(8,35,42),(8,40,78);

-- Algo Assignment 1 (id=9, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(9,1,46),(9,2,40),(9,3,38),(9,4,50),(9,5,32),(9,27,44),(9,28,35),(9,35,28),(9,40,42);

-- Algo Quiz 2 (id=10, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(10,1,42),(10,2,45),(10,3,36),(10,4,47),(10,5,38),(10,27,40),(10,28,38),(10,35,30),(10,40,43);


-- DBMS scores – DBMS Quiz 1 (id=12, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(12,1,40),(12,2,35),(12,3,42),(12,4,45),(12,5,28),(12,27,38),(12,28,32),(12,40,36);

-- DBMS Midterm (id=13, max=100)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(13,1,82),(13,2,65),(13,3,75),(13,4,90),(13,5,50),(13,27,72),(13,28,60),(13,40,68);

-- DBMS Assignment 1 (id=14, max=50)
INSERT INTO assessment_scores (assessment_id, student_id, score) VALUES
(14,1,44),(14,2,38),(14,3,42),(14,4,48),(14,5,30),(14,27,40),(14,28,35),(14,40,39);


-- =============================================
-- CONCEPTS
-- =============================================

-- DS concepts (course_id=1)
INSERT INTO concepts (id, course_id, name, description, difficulty_level) VALUES
(1,  1, 'Arrays',              'Linear data structure with indexed elements',   1),
(2,  1, 'Linked Lists',        'Dynamic linear data structure with pointers',   2),
(3,  1, 'Stacks',              'LIFO data structure',                           2),
(4,  1, 'Queues',              'FIFO data structure',                           2),
(5,  1, 'Binary Trees',        'Hierarchical data structure',                   3),
(6,  1, 'Binary Search Trees', 'Ordered binary tree for efficient search',      3),
(7,  1, 'Heaps',               'Complete binary tree satisfying heap property', 3),
(8,  1, 'Hashing',             'Key-to-index mapping via hash functions',       3),
(9,  1, 'Graphs',              'Non-linear data structure with vertices/edges', 4),
(10, 1, 'Recursion',           'Self-referential problem solving technique',    4);

-- Algorithms concepts (course_id=2)
INSERT INTO concepts (id, course_id, name, description, difficulty_level) VALUES
(11, 2, 'Asymptotic Analysis',   'Big-O, Theta, Omega notation',           2),
(12, 2, 'Divide and Conquer',    'Recursive problem decomposition',        3),
(13, 2, 'Dynamic Programming',   'Optimal substructure + overlapping subproblems', 4),
(14, 2, 'Greedy Algorithms',     'Locally optimal choices',                3),
(15, 2, 'Graph Algorithms',      'BFS, DFS, shortest paths, MST',         4),
(16, 2, 'NP-Completeness',       'Computational complexity classes',       5);

-- DBMS concepts (course_id=3)
INSERT INTO concepts (id, course_id, name, description, difficulty_level) VALUES
(17, 3, 'Relational Model',     'Tables, tuples, attributes, keys',       2),
(18, 3, 'SQL',                  'Structured Query Language fundamentals',  2),
(19, 3, 'Normalization',        'Reducing redundancy: 1NF through BCNF',  3),
(20, 3, 'ER Modeling',          'Entity-relationship diagrams',            2),
(21, 3, 'Transactions',         'ACID properties and transaction management', 4),
(22, 3, 'Concurrency Control',  'Locking, MVCC, isolation levels',         4),
(23, 3, 'B-Trees / Indexing',   'Index structures for efficient queries',   4),
(24, 3, 'Query Optimization',   'Cost-based query plan selection',          5);


-- =============================================
-- ASSESSMENT–CONCEPT MAPPING
-- =============================================

-- DS Quiz 1 → Arrays, Linked Lists, Stacks
INSERT INTO assessment_concepts VALUES (1,1),(1,2),(1,3);
-- DS Midterm → Arrays through BST
INSERT INTO assessment_concepts VALUES (2,1),(2,2),(2,3),(2,4),(2,5),(2,6);
-- DS Assignment 1 → Linked Lists, Stacks, Queues
INSERT INTO assessment_concepts VALUES (3,2),(3,3),(3,4);
-- DS Quiz 2 → Heaps, Hashing, Graphs
INSERT INTO assessment_concepts VALUES (4,7),(4,8),(4,9);
-- DS Project → Graphs, Recursion
INSERT INTO assessment_concepts VALUES (6,9),(6,10);

-- Algo Quiz 1 → Asymptotic, Divide-and-Conquer
INSERT INTO assessment_concepts VALUES (7,11),(7,12);
-- Algo Midterm → Divide-and-Conquer, DP, Greedy
INSERT INTO assessment_concepts VALUES (8,12),(8,13),(8,14);
-- Algo Assignment 1 → DP
INSERT INTO assessment_concepts VALUES (9,13);
-- Algo Quiz 2 → Graph Algorithms, NP
INSERT INTO assessment_concepts VALUES (10,15),(10,16);

-- DBMS Quiz 1 → Relational Model, SQL
INSERT INTO assessment_concepts VALUES (12,17),(12,18);
-- DBMS Midterm → Normalization, ER, Transactions
INSERT INTO assessment_concepts VALUES (13,19),(13,20),(13,21);
-- DBMS Assignment 1 → SQL, Normalization
INSERT INTO assessment_concepts VALUES (14,18),(14,19);


-- ── Reset sequences ────────────────────────────────────────
SELECT setval('programs_id_seq',           (SELECT MAX(id) FROM programs));
SELECT setval('students_id_seq',           (SELECT MAX(id) FROM students));
SELECT setval('instructors_id_seq',        (SELECT MAX(id) FROM instructors));
SELECT setval('courses_id_seq',            (SELECT MAX(id) FROM courses));
SELECT setval('course_offerings_id_seq',   (SELECT MAX(id) FROM course_offerings));
SELECT setval('attendance_sessions_id_seq',(SELECT MAX(id) FROM attendance_sessions));
SELECT setval('assessments_id_seq',        (SELECT MAX(id) FROM assessments));
SELECT setval('concepts_id_seq',           (SELECT MAX(id) FROM concepts));
