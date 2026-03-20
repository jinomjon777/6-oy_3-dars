--1-topshriq
-- table yaratish 
CREATE TABLE customers (
    id       SERIAL PRIMARY KEY,
    name     VARCHAR(100) NOT NULL,
    telefon  VARCHAR(20) NOT NULL
);

CREATE TABLE products (
    id      SERIAL PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    narx    DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    id          SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id  INT REFERENCES products(id),
    miqdor      INT NOT NULL
);

INSERT INTO customers (name, telefon) VALUES('Farhod Toshmatov', '+998901234567'),('Malika Yusupova', '+998912345678'),('Sardor Rahimov', '+998923456789'),('Nilufar Hasanova', '+998934567890'),('Jasur Mirzayev', '+998945678901');

INSERT INTO products (name, narx) VALUES('Noutbuk', 8500000),('Telefon', 4200000),('Quloqchin', 350000),('Klaviatura', 450000),('Sichqoncha', 180000);

INSERT INTO orders (customer_id, product_id, miqdor) VALUES(1, 1, 1),(2, 2, 2),(3, 3, 1),(4, 4, 3),(5, 5, 2),(1, 3, 1),(2, 5, 1);

SELECT c.name, c.telefon, p.name AS mahsulot, o.miqdor FROM orders o JOIN customers c ON o.customer_id = c.id JOIN products p  ON o.product_id  = p.id;

-- har bir buyurtmada qaysi mijoz qaysi mahsulotni sotib olganligini ko'rsatish
SELECT c.name AS mijoz, p.name AS mahsulot, p.narx, o.miqdor FROM orders o JOIN customers c ON o.customer_id = c.id JOIN products p  ON o.product_id  = p.id ORDER BY c.name;

-- LEFT JOIN: mahsulotlari sotib olinmagan mahsulotlarni aniqlash
SELECT p.name AS mahsulot, o.id AS order_id FROM products p LEFT JOIN orders o ON p.id = o.product_id WHERE o.id IS NULL;

-- FULL JOIN: ikkita jadvalni birlashtirb barcha ma'lumotlarni ko'rsatish
SELECT c.name AS mijoz, p.name AS mahsulot FROM customers c FULL JOIN orders o   ON c.id = o.customer_id FULL JOIN products p ON o.product_id = p.id;


--2-topshiriq
-- table yaratish
CREATE TABLE students (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- oraliq jadval
CREATE TABLE enrollments (
    id         SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id  INT REFERENCES courses(id)
);

INSERT INTO students (name) VALUES('Farhod'),('Malika'),('Sardor'),('Nilufar'),('Jasur');

INSERT INTO courses (name) VALUES('Backend'),('Frontend'),('Flutter'),('SMM'),('UI/UX');

-- har bir talaba bir nechta kursga yozilgan
INSERT INTO enrollments (student_id, course_id) VALUES (1, 1), (1, 2), (2, 2), (2, 3), (3, 1), (3, 4), (4, 5), (5, 1), (5, 3), (5, 5);

-- har bir talabaning o'ziga tegishli kurslari
SELECT s.name AS talaba, c.name AS kurs FROM students s JOIN enrollments e ON s.id = e.student_id JOIN courses c ON e.course_id = c.id ORDER BY s.name;

-- kursga yozilmagan talabalar (LEFT JOIN + WHERE NULL)
SELECT s.name AS talaba FROM students s LEFT JOIN enrollments e ON s.id = e.student_id WHERE e.id IS NULL;

-- talabasi yo'q kurslar (LEFT JOIN + WHERE NULL)
SELECT c.name AS kurs FROM courses c LEFT JOIN enrollments e ON c.id = e.course_id WHERE e.id IS NULL;







-- amaliyot
create table admin (
  admin_id serial primary key,
  name varchar(100) not null
);

create table groups (
  group_id serial primary key,
  group_name varchar(100) not null,
  admin_id int references admin(admin_id)
);

create table teachers (
  teacher_id serial primary key,
  name varchar(100) not null
);

create table students (
  student_id serial primary key,
  name varchar(100) not null
);

create table group_teachers (
  id serial primary key,
  group_id int references groups(group_id) on delete cascade,
  teacher_id int references teachers(teacher_id) on delete cascade
);

create table group_students (
  id serial primary key,
  group_id int references groups(group_id) on delete cascade,
  student_id int references students(student_id) on delete cascade
);

insert into admin(name) values ('Ali');

insert into groups(group_name, admin_id) values ('Backend', 1),('Frontend', 1);

insert into teachers(name) values ('Teacher backend'),('Teacher frontend');

insert into students(name) values ('Farhod'),('Inomjon');

insert into group_teachers(group_id, teacher_id) values(1, 1), (2, 1), (2, 2); 

insert into group_students(group_id, student_id) values(1, 1), (2, 1), (2, 2); 