use b5;  

insert into student (student_id, full_name, email)
values ('s04', 'Nguyen Viet Trung', 'trung@gmail.com');

insert into enrollment (student_id, subject_id, enroll_date)
values
('s04', 'sub01', '2025-12-29'),
('s04', 'sub03', '2025-12-29');

insert into score (student_id, subject_id, mid_score, final_score)
values
('s04', 'sub01', 7.0, 8.0),
('s04', 'sub03', 6.5, 7.5);

update score
set final_score = 9.0
where student_id = 's04' and subject_id = 'sub03';

delete from enrollment
where student_id = 's02' and subject_id = 'sub03';

select student.student_id, student.full_name, score.subject_id, score.mid_score, score.final_score
from student
left join score on student.student_id = score.student_id
order by student.student_id, score.subject_id;

