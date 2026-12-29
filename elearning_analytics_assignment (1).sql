-- ============================================================
-- Data Analytics Module-End Assignment
-- Analyzing E-Learning Platform Purchases using MySQL
-- ============================================================

DROP DATABASE IF EXISTS elearning_analytics;
CREATE DATABASE elearning_analytics;
USE elearning_analytics;

-- 1. TABLE CREATION
CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    country VARCHAR(60) NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT NOT NULL,
    course_id INT NOT NULL,
    quantity INT NOT NULL,
    purchase_date DATE NOT NULL,
    CONSTRAINT fk_purchase_learner
        FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    CONSTRAINT fk_purchase_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT chk_quantity CHECK (quantity > 0)
);

-- 2. SAMPLE DATA
INSERT INTO learners (learner_id, full_name, country) VALUES
(1, 'Arun Kumar', 'India'),
(2, 'Priya Sharma', 'India'),
(3, 'Daniel Smith', 'USA'),
(4, 'Emma Wilson', 'UK'),
(5, 'Ravi Kumar', 'India');

INSERT INTO courses (course_id, course_name, category, unit_price) VALUES
(101, 'Python Basics', 'Programming', 150.00),
(102, 'SQL Mastery', 'Database', 200.00),
(103, 'Data Visualization', 'Data Analytics', 180.00),
(104, 'Digital Marketing', 'Marketing', 120.00),
(105, 'UI/UX Design', 'Design', 160.00);

INSERT INTO purchases
(purchase_id, learner_id, course_id, quantity, purchase_date) VALUES
(1, 1, 101, 2, '2026-01-05'),
(2, 1, 102, 1, '2026-01-10'),
(3, 2, 102, 2, '2026-01-12'),
(4, 2, 104, 1, '2026-01-15'),
(5, 3, 103, 3, '2026-01-18'),
(6, 4, 101, 2, '2026-01-20'),
(7, 4, 104, 2, '2026-01-22'),
(8, 5, 102, 1, '2026-01-25');

-- ============================================================
-- 3. DATA EXPLORATION USING JOINS
-- ============================================================

-- INNER JOIN: combine learner, purchase and course data
SELECT
    l.learner_id,
    l.full_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM learners AS l
INNER JOIN purchases AS p ON l.learner_id = p.learner_id
INNER JOIN courses AS c ON p.course_id = c.course_id
ORDER BY l.full_name, p.purchase_date;

-- LEFT JOIN: show every learner, including learners with no purchases
SELECT
    l.learner_id,
    l.full_name,
    l.country,
    c.course_name,
    c.category,
    COALESCE(p.quantity, 0) AS quantity,
    FORMAT(COALESCE(p.quantity * c.unit_price, 0), 2) AS total_amount,
    p.purchase_date
FROM learners AS l
LEFT JOIN purchases AS p ON l.learner_id = p.learner_id
LEFT JOIN courses AS c ON p.course_id = c.course_id
ORDER BY l.learner_id, p.purchase_date;

-- RIGHT JOIN: show every course, including courses never purchased
SELECT
    c.course_id,
    c.course_name,
    c.category,
    COALESCE(p.quantity, 0) AS quantity,
    FORMAT(COALESCE(p.quantity * c.unit_price, 0), 2) AS total_amount
FROM purchases AS p
RIGHT JOIN courses AS c ON p.course_id = c.course_id
ORDER BY c.course_id;

-- ============================================================
-- 4. ANALYTICAL QUERIES Q1 - Q5
-- ============================================================

-- Q1. Display each learner's total spending and country
SELECT
    l.learner_id,
    l.full_name,
    l.country,
    FORMAT(SUM(p.quantity * c.unit_price), 2) AS total_spending
FROM learners AS l
INNER JOIN purchases AS p ON l.learner_id = p.learner_id
INNER JOIN courses AS c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY SUM(p.quantity * c.unit_price) DESC;

-- Q2. Top 3 most purchased courses based on total quantity sold
SELECT
    c.course_id,
    c.course_name,
    SUM(p.quantity) AS total_quantity_sold,
    FORMAT(SUM(p.quantity * c.unit_price), 2) AS total_revenue
FROM courses AS c
INNER JOIN purchases AS p ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_quantity_sold DESC, SUM(p.quantity * c.unit_price) DESC
LIMIT 3;

-- Q3. Each course category's total revenue and unique learners
SELECT
    c.category,
    FORMAT(COALESCE(SUM(p.quantity * c.unit_price), 0), 2) AS total_revenue,
    COUNT(DISTINCT p.learner_id) AS unique_learners
FROM courses AS c
LEFT JOIN purchases AS p ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY SUM(COALESCE(p.quantity * c.unit_price, 0)) DESC;

-- Q4. Learners who purchased courses from more than one category
SELECT
    l.learner_id,
    l.full_name,
    COUNT(DISTINCT c.category) AS category_count
FROM learners AS l
INNER JOIN purchases AS p ON l.learner_id = p.learner_id
INNER JOIN courses AS c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1
ORDER BY category_count DESC, l.full_name;

-- Q5. Courses that have not been purchased at all
SELECT
    c.course_id,
    c.course_name,
    c.category,
    FORMAT(c.unit_price, 2) AS unit_price
FROM courses AS c
LEFT JOIN purchases AS p ON c.course_id = p.course_id
WHERE p.course_id IS NULL
ORDER BY c.course_id;

-- ============================================================
-- OPTIONAL CHECK QUERIES
-- ============================================================

SELECT COUNT(*) AS total_learners FROM learners;
SELECT COUNT(*) AS total_courses FROM courses;
SELECT COUNT(*) AS total_purchase_records FROM purchases;

-- End of assignment script
