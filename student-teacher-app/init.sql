-- Create tables for school management system

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'teacher', 'student')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Students table
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    full_name VARCHAR(100) NOT NULL,
    roll_number VARCHAR(20) UNIQUE NOT NULL,
    class VARCHAR(50),
    section VARCHAR(10),
    phone VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Teachers table
CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    full_name VARCHAR(100) NOT NULL,
    employee_id VARCHAR(20) UNIQUE NOT NULL,
    department VARCHAR(100),
    qualification VARCHAR(200),
    phone VARCHAR(20),
    email VARCHAR(100),
    joining_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Projects table
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    teacher_id INTEGER REFERENCES teachers(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Quizzes table
CREATE TABLE quizzes (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    teacher_id INTEGER REFERENCES teachers(id),
    subject VARCHAR(100),
    total_marks INTEGER,
    time_limit_minutes INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Quiz assignments
CREATE TABLE quiz_assignments (
    id SERIAL PRIMARY KEY,
    quiz_id INTEGER REFERENCES quizzes(id),
    student_id INTEGER REFERENCES students(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    completed_date TIMESTAMP,
    score INTEGER,
    status VARCHAR(20) DEFAULT 'assigned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Project assignments
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    student_id INTEGER REFERENCES students(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    submission_date DATE,
    marks_awarded INTEGER,
    feedback TEXT,
    status VARCHAR(20) DEFAULT 'assigned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample admin user (password: admin123)
INSERT INTO users (username, email, password_hash, role) 
VALUES ('admin', 'admin@school.com', '$2b$12$LQv3c1yqBWVHx6R6pFq4CuL6vW7cB5d5p5p5p5p5p5p5p5p5p5p5p5', 'admin');

-- Insert sample data
INSERT INTO users (username, email, password_hash, role) VALUES
('teacher1', 'teacher1@school.com', 'hashed_password', 'teacher'),
('student1', 'student1@school.com', 'hashed_password', 'student');

INSERT INTO teachers (user_id, full_name, employee_id, department) VALUES
(2, 'John Smith', 'T001', 'Mathematics');

INSERT INTO students (user_id, full_name, roll_number, class, section) VALUES
(3, 'Alice Johnson', 'S001', '10', 'A');