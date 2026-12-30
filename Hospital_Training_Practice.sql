-- Q12 Create a new database named ‘Hospital_Training_DB’ and inside it create two tables:
-- test_doctors and test_patients.

create database hospital_training_db; 
use hospital_training_db;

-- create test_doctors Table
create table test_doctors ( 
doctor_id int primary key auto_increment, 
firstname varchar(50) not null, 
lastname varchar(50) not null, 
specialization varchar(100), 
experience_years int
);

-- create test_patients Table 
create table test_patients ( 
patient_id int primary key auto_increment, 
firstname varchar(50) not null, 
lastname varchar(50) not null, 
doctor_id int, 
city varchar(100), 
foreign key (doctor_id) 
	references test_doctors(doctor_id) 
);

insert into test_doctors(firstname, lastname, specialization, experience_years)
values
('Amit', 'Sharma', 'Cardiology', 12),
('Priya', 'Patel', 'Neurology', 8);

 insert into test_patients(firstname, lastname, doctor_id, city)
 values 
('Rahul', 'Verma', 1, 'Mumbai'),
('Neha', 'Singh', 2, 'Pune');

select * from test_doctors;
select * from test_patients;

select p.patient_id, concat(p.firstname, ' ', p.lastname) as patient_name, p.city, 
d.doctor_id, concat(d.firstname, ' ', d.lastname) as doctor_name, d.specialization
from test_patients p
inner join test_doctors d
on p.doctor_id = d.doctor_id;