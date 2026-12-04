/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 * Author:  nurna
 * Created: Dec 4, 2026
 */

-- Database Name: StudentProfilesDB
-- Database Management System: Apache Derby

-- Create Profile table
CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100),
    programme VARCHAR(100),
    email VARCHAR(100),
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);

-- Insert sample student profiles

-- Student 1
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000001',
    'Nurul Aina Binti Abdullah',
    'Bachelor of Information Technology (Hons.)',
    'aina@example.com',
    'Reading, Travelling, Photography',
    'I am an Information Technology student who enjoys learning about web development and exploring new technologies.'
);

-- Student 2
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000002',
    'Ahmad Hakimi Bin Azman',
    'Bachelor of Computer Science (Hons.)',
    'hakimi@example.com',
    'Gaming, Coding, Football',
    'I am passionate about programming and software development. I enjoy solving problems and learning new programming languages.'
);

-- Student 3
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000003',
    'Siti Aisyah Binti Rahman',
    'Bachelor of Information Systems (Hons.)',
    'aisyah@example.com',
    'Cooking, Reading, Baking',
    'I am interested in business information systems and data management. I enjoy cooking and reading during my free time.'
);

-- Student 4
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000004',
    'Muhammad Danish Bin Ismail',
    'Bachelor of Information Technology (Hons.)',
    'danish@example.com',
    'Gaming, Football, Travelling',
    'I am an IT student interested in mobile application development and cybersecurity. I enjoy playing football with my friends.'
);

-- Student 5
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000005',
    'Nur Amira Binti Hassan',
    'Bachelor of Computer Science (Hons.)',
    'amira@example.com',
    'Drawing, Reading, Coding',
    'I enjoy combining creativity and technology. I am interested in user interface design and developing user-friendly applications.'
);

-- Student 6
INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES (
    '2026000006',
    'Farah Izzati Binti Zainal',
    'Bachelor of Information Systems (Hons.)',
    'farah@example.com',
    'Photography, Travelling, Listening to Music',
    'I am interested in data analysis and digital business solutions. I enjoy travelling and capturing memorable moments through photography.'
);

