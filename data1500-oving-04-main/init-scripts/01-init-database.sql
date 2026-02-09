-- ============================================================================
-- DATA1500 - Oppgavesett 1.5: Databasemodellering og implementasjon
-- Initialiserings-skript for PostgreSQL
-- ============================================================================


-- Vis at initialisering er fullført
SELECT 'Database initialisert!' as status;-
DROP TABLE IF EXISTS posts CASCADE;
DROP TABLE IF EXISTS messages CASCADE;
DROP TABLE IF EXISTS group_classroom CASCADE;
DROP TABLE IF EXISTS group_user CASCADE;
DROP TABLE IF EXISTS classrooms CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS teachers CASCADE;
DROP TABLE IF EXISTS groups CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 1. USERS
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('student','teacher'))
);

-- 2. STUDENTS
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3. TEACHERS
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_teacher_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 4. CLASSROOMS
CREATE TABLE classrooms (
    classroom_id SERIAL PRIMARY KEY,
    code VARCHAR(20) NOT NULL,
    name VARCHAR(100) NOT NULL,
    teacher_id INT NOT NULL,
    CONSTRAINT fk_classroom_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- 5. GROUPS
CREATE TABLE groups (
    group_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- 6. GROUP_USER
CREATE TABLE group_user (
    group_id INT NOT NULL,
    user_id INT NOT NULL,
    PRIMARY KEY (group_id, user_id),
    CONSTRAINT fk_gu_group
        FOREIGN KEY (group_id) REFERENCES groups(group_id),
    CONSTRAINT fk_gu_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 7. GROUP_CLASSROOM
CREATE TABLE group_classroom (
    group_id INT NOT NULL,
    classroom_id INT NOT NULL,
    PRIMARY KEY (group_id, classroom_id),
    CONSTRAINT fk_gc_group
        FOREIGN KEY (group_id) REFERENCES groups(group_id),
    CONSTRAINT fk_gc_classroom
        FOREIGN KEY (classroom_id) REFERENCES classrooms(classroom_id)
);

-- 8. MESSAGES
CREATE TABLE messages (
    message_id SERIAL PRIMARY KEY,
    classroom_id INT NOT NULL,
    sender_id INT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    CONSTRAINT fk_message_classroom
        FOREIGN KEY (classroom_id) REFERENCES classrooms(classroom_id),
    CONSTRAINT fk_message_sender
        FOREIGN KEY (sender_id) REFERENCES users(user_id)
);

-- 9. POSTS
CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    classroom_id INT NOT NULL,
    author_id INT NOT NULL,
    parent_post_id INT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    title VARCHAR(100),
    content TEXT NOT NULL,
    CONSTRAINT fk_post_classroom
        FOREIGN KEY (classroom_id) REFERENCES classrooms(classroom_id),
    CONSTRAINT fk_post_author
        FOREIGN KEY (author_id) REFERENCES users(user_id),
    CONSTRAINT fk_post_parent
        FOREIGN KEY (parent_post_id) REFERENCES posts(post_id)
);

-- insert data
INSERT INTO users (username, password, role) VALUES
('student1','pass123','student'),
('student2','pass123','student'),
('teacher1','pass123','teacher');

INSERT INTO students (user_id) VALUES (1),(2);
INSERT INTO teachers (user_id) VALUES (3);

INSERT INTO groups (name) VALUES ('Group A');

INSERT INTO group_user (group_id, user_id) VALUES (1,1),(1,2);

INSERT INTO classrooms (code, name, teacher_id) VALUES ('sS101',' Databases',1);

INSERT INTO group_classroom (group_id, classroom_id) VALUES (1,1);

INSERT INTO messages (classroom_id, sender_id, title, content) VALUES
(1,3,'Welcome','Welcome !'),
(1,3,'hi','Please help me.');

INSERT INTO posts (classroom_id, author_id, title, content) VALUES
(1,1,'Question about database','Can someonehelp me?');

INSERT INTO posts (classroom_id, author_id, parent_post_id, content) VALUES
(1,3,1,'yes!i can...');