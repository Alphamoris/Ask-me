-- ============================================================
-- Seed Data Part 2 – Registrations, Attendance, Assessments
-- Run AFTER seed_data.sql
-- ============================================================

SET search_path TO learning_analytics, public;

-- ── Course Registrations ───────────────────────────────────
-- CSE sem-3 students (6-13, 29, 30, 36) → offering 8 (DS 2025-2026 Odd)
INSERT INTO course_registrations (student_id, course_offering_id, registered_on, status) VALUES
( 6, 8, '2025-07-10', 'enrolled'),
( 7, 8, '2025-07-10', 'enrolled'),
( 8, 8, '2025-07-10', 'enrolled'),
( 9, 8, '2025-07-10', 'enrolled'),
(10, 8, '2025-07-10', 'enrolled'),
(11, 8, '2025-07-10', 'enrolled'),
(12, 8, '2025-07-10', 'enrolled'),
(13, 8, '2025-07-10', 'enrolled'),
(29, 8, '2025-07-10', 'enrolled'),
(30, 8, '2025-07-10', 'enrolled'),
(36, 8, '2025-07-10', 'enrolled');

-- CSE sem-5 students (1-5, 27, 28, 35, 40) → offering 9 (Algorithms 2025-2026 Odd)
INSERT INTO course_registrations (student_id, course_offering_id, registered_on, status) VALUES
( 1, 9, '2025-07-10', 'enrolled'),
( 2, 9, '2025-07-10', 'enrolled'),
( 3, 9, '2025-07-10', 'enrolled'),
( 4, 9, '2025-07-10', 'enrolled'),
( 5, 9, '2025-07-10', 'enrolled'),
(27, 9, '2025-07-10', 'enrolled'),
(28, 9, '2025-07-10', 'enrolled'),
(35, 9, '2025-07-10', 'enrolled'),
(40, 9, '2025-07-10', 'enrolled');

-- CSE sem-5 students → offering 10 (DBMS 2025-2026 Odd)
INSERT INTO course_registrations (student_id, course_offering_id, registered_on, status) VALUES
( 1, 10, '2025-07-10', 'enrolled'),
( 2, 10, '2025-07-10', 'enrolled'),
( 3, 10, '2025-07-10', 'enrolled'),
( 4, 10, '2025-07-10', 'enrolled'),
( 5, 10, '2025-07-10', 'enrolled'),
(27, 10, '2025-07-10', 'enrolled'),
(28, 10, '2025-07-10', 'enrolled'),
(35, 10, '2025-07-10', 'dropped'),
(40, 10, '2025-07-10', 'enrolled');

-- Past offerings (2024-2025 Odd) registrations
INSERT INTO course_registrations (student_id, course_offering_id, registered_on, status) VALUES
( 6, 1, '2024-07-10', 'completed'),( 7, 1, '2024-07-10', 'completed'),
( 8, 1, '2024-07-10', 'completed'),( 9, 1, '2024-07-10', 'completed'),
(10, 1, '2024-07-10', 'completed'),(11, 1, '2024-07-10', 'completed'),
(12, 1, '2024-07-10', 'failed'),  (13, 1, '2024-07-10', 'completed'),
( 1, 2, '2024-07-10', 'completed'),( 2, 2, '2024-07-10', 'completed'),
( 3, 2, '2024-07-10', 'completed'),( 4, 2, '2024-07-10', 'completed'),
( 5, 2, '2024-07-10', 'completed'),(27, 2, '2024-07-10', 'completed'),
( 1, 3, '2024-07-10', 'completed'),( 2, 3, '2024-07-10', 'completed'),
( 3, 3, '2024-07-10', 'completed'),( 4, 3, '2024-07-10', 'completed'),
( 5, 3, '2024-07-10', 'completed');

-- ECE registrations
INSERT INTO course_registrations (student_id, course_offering_id, registered_on, status) VALUES
(22, 6, '2024-07-10', 'completed'),(23, 6, '2024-07-10', 'completed'),
(24, 6, '2024-07-10', 'completed'),(25, 6, '2024-07-10', 'completed'),
(26, 6, '2024-07-10', 'completed');

-- ── Attendance Sessions (Data Structures 2025-2026 Odd = offering 8) ──
INSERT INTO attendance_sessions (id, course_offering_id, session_date, start_time, end_time, topic, session_type) VALUES
(1,  8, '2025-07-15', '09:00', '10:00', 'Introduction to Data Structures',     'lecture'),
(2,  8, '2025-07-17', '09:00', '10:00', 'Arrays and Linked Lists',             'lecture'),
(3,  8, '2025-07-18', '14:00', '16:00', 'Array Implementation Lab',            'lab'),
(4,  8, '2025-07-22', '09:00', '10:00', 'Stacks and Queues',                   'lecture'),
(5,  8, '2025-07-24', '09:00', '10:00', 'Stack Applications',                  'lecture'),
(6,  8, '2025-07-25', '14:00', '16:00', 'Stack/Queue Lab',                     'lab'),
(7,  8, '2025-07-29', '09:00', '10:00', 'Trees – Introduction',               'lecture'),
(8,  8, '2025-07-31', '09:00', '10:00', 'Binary Search Trees',                'lecture'),
(9,  8, '2025-08-01', '14:00', '16:00', 'BST Implementation Lab',             'lab'),
(10, 8, '2025-08-05', '09:00', '10:00', 'AVL Trees',                          'lecture'),
(11, 8, '2025-08-07', '09:00', '10:00', 'Heaps and Priority Queues',          'lecture'),
(12, 8, '2025-08-08', '14:00', '16:00', 'Heaps Lab',                          'lab'),
(13, 8, '2025-08-12', '09:00', '10:00', 'Hashing',                            'lecture'),
(14, 8, '2025-08-14', '09:00', '10:00', 'Hash Table Collision Resolution',    'lecture'),
(15, 8, '2025-08-19', '09:00', '10:00', 'Graphs – Introduction',             'lecture'),
(16, 8, '2025-08-21', '09:00', '10:00', 'Graph Traversal – BFS, DFS',        'lecture'),
(17, 8, '2025-08-22', '14:00', '16:00', 'Graph Lab',                          'lab'),
(18, 8, '2025-08-26', '09:00', '10:00', 'Shortest Path Algorithms',          'lecture'),
(19, 8, '2025-08-28', '09:00', '10:00', 'Recursion and Backtracking',        'lecture'),
(20, 8, '2025-09-02', '09:00', '10:00', 'Sorting Algorithms',                'lecture');

-- Algorithms offering 9  – 15 sessions
INSERT INTO attendance_sessions (id, course_offering_id, session_date, start_time, end_time, topic, session_type) VALUES
(21, 9, '2025-07-15', '11:00', '12:00', 'Asymptotic Notation',       'lecture'),
(22, 9, '2025-07-17', '11:00', '12:00', 'Divide and Conquer',        'lecture'),
(23, 9, '2025-07-22', '11:00', '12:00', 'Merge Sort Analysis',       'lecture'),
(24, 9, '2025-07-24', '11:00', '12:00', 'Quick Sort',                'lecture'),
(25, 9, '2025-07-29', '11:00', '12:00', 'Dynamic Programming I',     'lecture'),
(26, 9, '2025-07-31', '11:00', '12:00', 'Dynamic Programming II',    'lecture'),
(27, 9, '2025-08-05', '11:00', '12:00', 'Greedy Algorithms',         'lecture'),
(28, 9, '2025-08-07', '11:00', '12:00', 'Graph Algorithms',          'lecture'),
(29, 9, '2025-08-12', '11:00', '12:00', 'NP-Completeness Intro',     'lecture'),
(30, 9, '2025-08-14', '11:00', '12:00', 'Amortised Analysis',        'lecture'),
(31, 9, '2025-08-19', '11:00', '12:00', 'String Matching',           'lecture'),
(32, 9, '2025-08-21', '11:00', '12:00', 'Randomised Algorithms',     'lecture'),
(33, 9, '2025-08-26', '11:00', '12:00', 'Approximation Algorithms',  'lecture'),
(34, 9, '2025-08-28', '11:00', '12:00', 'Network Flow',              'lecture'),
(35, 9, '2025-09-02', '11:00', '12:00', 'Review Session',            'tutorial');

-- DBMS offering 10 – 10 sessions
INSERT INTO attendance_sessions (id, course_offering_id, session_date, start_time, end_time, topic, session_type) VALUES
(36, 10, '2025-07-16', '14:00', '15:00', 'Relational Model',         'lecture'),
(37, 10, '2025-07-18', '14:00', '15:00', 'SQL Basics',               'lecture'),
(38, 10, '2025-07-23', '14:00', '15:00', 'Normalization',            'lecture'),
(39, 10, '2025-07-25', '14:00', '15:00', 'ER Modeling',              'lecture'),
(40, 10, '2025-07-30', '14:00', '15:00', 'Transactions',             'lecture'),
(41, 10, '2025-08-01', '14:00', '15:00', 'Concurrency Control',      'lecture'),
(42, 10, '2025-08-06', '14:00', '15:00', 'Indexing – B-Trees',       'lecture'),
(43, 10, '2025-08-08', '14:00', '15:00', 'Query Optimization',       'lecture'),
(44, 10, '2025-08-13', '14:00', '15:00', 'NoSQL Overview',           'lecture'),
(45, 10, '2025-08-15', '14:00', '15:00', 'Distributed Databases',    'lecture');
