
CREATE DATABASE IF NOT EXISTS course_platform;
USE course_platform;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    expertise VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    instructor_id INT,
    category VARCHAR(50),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Instructors (name, expertise) VALUES
('Alice Smith', 'Python'),
('John Doe', 'Data Science'),
('Meera Patel', 'Web Development');

INSERT INTO Students (name, email) VALUES
('Sonal Duttaluri', 'sonal@example.com'),
('Rahul Mehra', 'rahul@example.com'),
('Anjali Sharma', 'anjali@example.com');

INSERT INTO Courses (title, instructor_id, category) VALUES
('Intro to Python', 1, 'Programming'),
('Data Science Basics', 2, 'Data Science'),
('Full Stack Web Dev', 3, 'Web Development');

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-08-01'),
(1, 2, '2025-08-03'),
(2, 2, '2025-08-05'),
(3, 3, '2025-08-07');

INSERT INTO Feedback (student_id, course_id, rating, comment) VALUES
(1, 1, 5, 'Great introduction!'),
(1, 2, 4, 'Very helpful'),
(2, 2, 3, 'Good, but needs improvement'),
(3, 3, 5, 'Excellent course!');
