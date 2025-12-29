create database b5;
use b5;

create table subjects (
    subjects_id varchar(10) primary key,
    subjects_name varchar(100) not null,
    credit int check(credit>0)
);

insert into subjects (subjects_id, subjects_name, credit)
values
('sub01', 'front-end', 3),
('sub02', 'back-end', 4),
('sub03', 'data structure', 3);

create table student (
    student_id varchar(10) primary key,
    full_name varchar(100) not null,
    email varchar(100)
);

insert into student (student_id, full_name, email)
values
('s01', 'phan thuan thanh', 'thanh@gmail.com'),
('s02', 'nguyen dinh son', 'son@gmail.com'),
('s03', 'nguyen duc anh', 'anh@gmail.com');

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

create table score (
    student_id varchar(10),
    subject_id varchar(10),
    mid_score decimal(4,2) check(mid_score >=0 and mid_score <=10),
    final_score decimal(4,2) check(final_score >=0 and final_score <=10),
    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id) on delete cascade,
    foreign key (subject_id) references subjects(subjects_id) on delete cascade
);

insert into score (student_id, subject_id, mid_score, final_score)
values
('s01', 'sub01', 9.5, 8.0),
('s01', 'sub02', 8.0, 7.0),
('s02', 'sub01', 8.0, 9.0),
('s02', 'sub03', 5.5, 6.5);


update score
set final_score = 10
where student_id = 's01' and subject_id = 'sub02';

select student_id, subject_id, mid_score, final_score
from score;

select student_id, subject_id, mid_score, final_score
from score
where final_score >= 8;
