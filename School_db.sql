create table students(
student_id serial primary key,
name varchar(30) not null
);

insert into students(name) values
('prema'),
('karthik'),
('anjali');

create table student_profiles(
student_id int primary key,
address text,
age int,
phone varchar(10)
);

insert into student_profiles(student_id,address,age,phone) values
(1,'Secunderabad India',19,'3784238934'),
(2,'Hyderbad India',20,'1234567892'),
(3,'Secunderabad India',21,'9701289677');

alter table student_profiles
add constraint fk_student_id
foreign key (student_id) references students(student_id);

select
s.student_id,
s.name,
sp.address,
sp.age,
sp.phone
from students s
join student_profiles sp
on s.student_id = sp.student_id;


