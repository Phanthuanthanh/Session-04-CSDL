create database B1;
use B1;

create table student (
    student_id varchar(10) primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    email varchar(100) unique
);

insert into student (student_id, full_name, date_of_birth, email)
values
('SV01', 'Phan Thuan Thanh', '2006-11-11', 'thanh@gmail.com'),
('SV02', 'Nguyen Dinh Son', '2006-11-12', 'son@gmail.com'),
('SV03', 'Nguyen Duc Anh', '2006-11-13', 'anh@gmail.com');

select * from student;

select student_id, full_name
from student;
