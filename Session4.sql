create database session04;
use session04;
create table Student(
student_id varchar(10) primary key,
full_name varchar(50) not null,
date_of_birth date,
email varchar(50) unique
);
create table Teacher(
teacher_id varchar(10) primary key,
full_name varchar(50) not null,
date_of_birth date,
email varchar(50) not null
);

create table course (
course_id varchar(10) primary key,
course_name varchar(50) not null,
course_description varchar(500) not null,
total_date int not null,
teacher_id varchar(10),
FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);


create table Enrollment (
	student_id varchar(10),
    course_id varchar(10),
    enroll_date date,
    Primary key (Student_id,Course_id),
    Foreign Key(Student_id) references Student(Student_id),
Foreign Key(course_id) references course(course_id)
);

Create table Score (
	student_id varchar(10),
    course_id varchar(10),
    mid_score decimal(4,2) not null check(mid_score between 0 and 10),
    final_score decimal(4,2) not null check(final_score between 0 and 10),
	Primary key (Student_id,course_id),
    Foreign Key(Student_id) references Student(Student_id),
	Foreign Key(course_id) references course(course_id)
);

insert into Student values
('SV01','Vu Duc Huy Hoang','2006-01-10','a@gmail.com'),
('SV02','Cao Chi Thien','2006-05-20','b@gmail.com'),
('SV03','Do Duc Manh','2006-09-15','c@gmail.com'),
('SV04','Dang Thanh Binh','2006-03-18','d@gmail.com'),
('SV05','Ngo Chung Chien','2006-12-01','e@gmail.com');

insert into Teacher values
('GV01','Thay Hai','1980-02-10','hai@gmail.com'),
('GV02','Thay Cuong','1985-06-20','cuong@gmail.com'),
('GV03','Thay Binh','1978-09-12','binh@gmail.com'),
('GV04','Thay An','1983-11-25','an@gmail.com'),
('GV05','Thay Quang','1975-07-08','quang@gmail.com');


insert into Course values
('KH01','SQL Co Ban','Hoc SQL tu can ban',30,'GV01'),
('KH02','Java Core','Lap trinh Java',40,'GV02'),
('KH03','Web HTML CSS','Thiet ke web',25,'GV03'),
('KH04','Python','Lap trinh Python',35,'GV04'),
('KH05','C++','Lap trinh C++',45,'GV05');

insert into Enrollment values
('SV01','KH01','2024-01-01'),
('SV01','KH02','2024-01-02'),
('SV02','KH01','2024-01-03'),
('SV03','KH03','2024-01-04'),
('SV04','KH04','2024-01-05');

insert into Score values
('SV01','KH01',8.5,9.0),
('SV01','KH02',7.0,8.0),
('SV02','KH01',6.5,7.5),
('SV03','KH03',9.0,9.5),
('SV04','KH04',8.0,8.5);
-- Thêm 
UPDATE Student
SET email = 'duhoang1611@gmail.com'
WHERE student_id = 'SV01';

UPDATE Course
SET course_description = 'Hoc co so du lieu'
WHERE course_id = 'KH01';

UPDATE Score
SET final_score = 9.5
WHERE student_id = 'SV01' and course_id = 'KH01';

-- Xóa
DELETE FROM Enrollment
WHERE student_id = 'SV04' and course_id = 'KH04';

DELETE FROM Score
WHERE student_id = 'SV04' and course_id = 'KH04';

-- Truy vấn
SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM enrollment;

SELECT * FROM Score;



