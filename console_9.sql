create schema QUANLISINHVIEN;
CREATE TABLE STUDENTS(
    id bigserial primary key,
    name varchar(50) not null,
    age integer not null,
    major varchar(50) not null,
    gpa decimal(3,2) not null
);

INSERT INTO STUDENTS(name, age, major, gpa)
VALUES ('An', 20, 'CNTT', 3.5 ),
       ('Bình', 21, 'Toán', 3.2),
       ('Cường', 22, 'CNTT', 3.8),
       ('Dương', 20, 'Vật lý', 3.0),
       ('Em', 21, 'CNTT', 3.9);

INSERT INTO STUDENTS(name, age, major, gpa)
VALUES ('Hùng', 23, 'Hoá Học', 3.4);

Update STUDENTS
SET gpa = 3.6
where name = 'Bình';

select name, major from STUDENTS
order by gpa desc ;

select name from STUDENTS
where major = 'CNTT'
limit 1;

select id, name, age, major, gpa from STUDENTS
where gpa between 3.0 and 3.6;

select id, name, age, major, gpa from STUDENTS
where name like 'C%';

select * from STUDENTS
limit 3 offset 1;