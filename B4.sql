create database B4;
use B4;

create table subjects (
    subjects_id varchar(10) primary key,
    subjects_name varchar(100) not null,
    credit int check(credit>0)
);

insert into subjects (subjects_id, subjects_name, credit)
values
('sub01', 'Front-end', 3),
('sub02', 'Back-end', 4),
('sub03', 'Data structure', 3);

create table student (
    student_id varchar(10) primary key,
    full_name varchar(100) not null,
    email varchar(100)
);

insert into student (student_id, full_name, email)
values
('s01', 'Phan Thuan Thanh', 'thanh@gmail.com'),
('s02', 'Nguyen Dinh Son', 'son@gmail.com'),
('s03', 'Nguyen Duc Anh', 'anh@gmail.com');

create table enrollment (
    student_id varchar(10),
    subject_id varchar(10),
    enroll_date date,
    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id) on delete cascade,
    foreign key (subject_id) references subjects(subjects_id) on delete cascade
);

insert into enrollment (student_id, subject_id, enroll_date)
values
('s01', 'sub01', '2025-12-29'),
('s01', 'sub02', '2025-12-29'),
('s02', 'sub01', '2025-12-29'),
('s02', 'sub03', '2025-12-29'),
('s03', 'sub02', '2025-12-29');
select student_id, subject_id, enroll_date
from enrollment;

select student_id, subject_id, enroll_date
from enrollment
where student_id = 's01';

