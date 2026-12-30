USE universitydb;

-- Default demo password for all seeded accounts: Demo1234!
-- Total: 3 users (1 student, 2 lecturers)
INSERT IGNORE INTO users (id, name, role, email, password_hash, dept, office, subject) VALUES
('S1001', 'Aisyah Rahman',     'student',  'aisyah@student.uum.edu.my', '$2y$12$d3.jp4uUchMpdoPImwVRiuIzU5dr.lafCidYJFoLy75yp9VDy8owa', 'BSc Computer Science', NULL,                  NULL),
('L2001', 'Dr. Aminah Hassan', 'lecturer', 'aminah@uum.edu.my',         '$2y$12$d3.jp4uUchMpdoPImwVRiuIzU5dr.lafCidYJFoLy75yp9VDy8owa', 'Software Engineering', 'Block C, Room C3-12', 'Data Structures'),
('L2002', 'Prof. Lim Wei Jie', 'lecturer', 'limwj@uum.edu.my',          '$2y$12$d3.jp4uUchMpdoPImwVRiuIzU5dr.lafCidYJFoLy75yp9VDy8owa', 'Data Science',         'SOC Room 4.02',       'Database Systems');

-- Both lecturers opened 2 slots each: 1 Face-to-Face and 1 Online (4 slots total)
INSERT IGNORE INTO slots (id, type, lecturer_name, lecturer_id, subject, consultation_date, start_time, end_time, mode, status, room, meeting_link) VALUES
('s1', 'Lecturer', 'Dr. Aminah Hassan', 'L2001', 'Data Structures',  DATE_ADD(CURDATE(), INTERVAL 1 DAY), '09:00:00', '10:00:00', 'Face-to-Face', 'Booked', 'Block C, Room C3-12', NULL),
('s2', 'Lecturer', 'Dr. Aminah Hassan', 'L2001', 'Data Structures',  DATE_ADD(CURDATE(), INTERVAL 2 DAY), '14:00:00', '15:00:00', 'Online',       'Open',   NULL,                  'https://meet.google.com/ds-amh-101'),
('s3', 'Lecturer', 'Prof. Lim Wei Jie', 'L2002', 'Database Systems', DATE_ADD(CURDATE(), INTERVAL 3 DAY), '10:00:00', '11:00:00', 'Face-to-Face', 'Booked', 'SOC Room 4.02',       NULL),
('s4', 'Lecturer', 'Prof. Lim Wei Jie', 'L2002', 'Database Systems', DATE_ADD(CURDATE(), INTERVAL 4 DAY), '15:00:00', '16:00:00', 'Online',       'Open',   NULL,                  'https://meet.google.com/dbs-lim-202');

-- Student S1001 booked 3 slots across both lecturers: 1 Approved, 1 Pending, 1 Rejected
INSERT IGNORE INTO requests (id, slot_id, is_custom, student_id, student_name, lecturer_name, lecturer_id, target_type, request_date, start_time, end_time, mode, subject, topic, status, rejection_reason, created_at) VALUES
('r1', 's1', 0, 'S1001', 'Aisyah Rahman', 'Dr. Aminah Hassan', 'L2001', 'Lecturer', DATE_ADD(CURDATE(), INTERVAL 1 DAY), '09:00:00', '10:00:00', 'Face-to-Face', 'Data Structures',  'Binary tree traversal revision',         'Approved', NULL, DATE_SUB(NOW(), INTERVAL 20 HOUR)),
('r2', 's3', 0, 'S1001', 'Aisyah Rahman', 'Prof. Lim Wei Jie', 'L2002', 'Lecturer', DATE_ADD(CURDATE(), INTERVAL 3 DAY), '10:00:00', '11:00:00', 'Face-to-Face', 'Database Systems', 'Normalisation and ER diagram review',    'Pending',  NULL, DATE_SUB(NOW(), INTERVAL 2 HOUR)),
('r3', 's2', 0, 'S1001', 'Aisyah Rahman', 'Dr. Aminah Hassan', 'L2001', 'Lecturer', DATE_ADD(CURDATE(), INTERVAL 2 DAY), '14:00:00', '15:00:00', 'Online',       'Data Structures',  'Questions about assignment 2 recursion', 'Rejected', 'Sorry, I have an urgent faculty meeting during this time. Please choose another slot.', DATE_SUB(NOW(), INTERVAL 30 HOUR));

INSERT IGNORE INTO updates (id, update_type, update_key, parameters, is_read, created_at, user_id) VALUES
('u1', 'Approved', 'uApproved', JSON_OBJECT('n', 'Dr. Aminah Hassan', 's', 'Data Structures'), FALSE, DATE_SUB(NOW(), INTERVAL 18 HOUR), 'S1001'),
('u2', 'Rejected', 'uRejected', JSON_OBJECT('n', 'Dr. Aminah Hassan', 's', 'Data Structures'), TRUE,  DATE_SUB(NOW(), INTERVAL 26 HOUR), 'S1001');
