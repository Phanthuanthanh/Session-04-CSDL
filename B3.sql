create database B3;
use B3;
DROP database B3;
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

update subjects
set credit = 5
where credit = 3;

update subjects
set subjects_name = 'CSDL'
where subjects_name = 'Data structure';