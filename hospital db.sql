create database hospital;
use hospital;

create table patients(patient_id int primary key, name varchar(20), age tinyint, gender varchar(10), disease varchar(30), doctor_id smallint);
create table doctors(doctor_id int primary key, doctor_name varchar(20), specialization varchar(20), department_id smallint);
create table departments(department_id int primary key, dept_name varchar(20));
create table appointments(appointment_id int primary key, patient_id int, doctor_id int, appointment_date date, fees int, foreign key(patient_id) references patients(patient_id), foreign key(doctor_id) references doctors(doctor_id));
create table medical_records(record_id int primary key, patient_id int, diagnosis varchar(15), bill_amount int, admission_date date);

#Q6. Alter the Patients table to add a new column phone_number.
alter table patients add phone_number bigint; 

#Q7. Modify the data type of doctor_name in Doctors table.
alter table doctors modify doctor_name varchar(30);

#Q8. Drop the column gender from Patients table.
alter table patients drop column gender;

#Q9. Rename the table Medical_Records to Patient_Records.
rename table medical_records to patient_records;

#Q10. Add a NOT NULL constraint to the disease column in Patients.
alter table patients modify column disease varchar(30) NOT NULL;

insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(1, "Rahul Sharma", 40, "Diabetes", 101, 7854129601),
(2, "Anushka Singh", 35, "Flu", 102, 7854120369),
(3, "Abhishek Raut", 65, "Heart Disease", 103, 9658743210),
(4, "Sayali Shinde", 35, "Migraine", 104, 7852369412),
(5, "Rohan Shinde", 28, "Diabetes", 101, 9654120356);

insert into doctors(doctor_id, doctor_name, specialization, department_id) values
(101, "Dr.Rakesh", 'Endocrinologist', 01),
(102, "Dr.Manisha", 'General Physician', 02),
(103, "Dr.Sanika", 'Cardiologist', 03),
(104, "Dr.Shubham", 'Neurologist', 04),
(105,"Dr.Neha", 'Orthopedic', 05);

insert into departments(department_id, dept_name) values 
(01, 'Endocrinology'),
(02, 'General Medicine'),
(03, 'Cardiology'),
(04, 'Neurology'),
(05, 'Orthopedics');

insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, fees) values
(1001, 1, 101, '2025-01-10', 500),
(1002, 2, 102, '2025-01-12', 300),
(1003, 3, 103, '2025-01-15', 700),
(1004, 4, 101, '2025-01-18', 450),
(1005, 5, 104, '2025-01-20', 600);

insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(1, 1, 'High blood sugar', 1500, '2025-11-05'),
(2, 2, 'Free Checkup', 100, '2025-11-08'),
(3, 3, 'Free Checkup', 100, '2025-11-11'),
(4, 4, 'Joint pain', 1200, '2025-11-14'),
(5, 5, 'migraines', 900, '2025-11-17');

#Q11. Insert one complete record into the Patients table
insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(10, "Shubhangi Deshpande", 25, "Fracture", 105, 7858520601);

#Q12. Insert three doctors into the Doctors table
insert into doctors(doctor_id, doctor_name, specialization, department_id) values
(106, "Dr.Amit", 'Dermatologist', 06),
(107, "Dr.Priya", 'Pediatrician', 07),
(108, "Dr.Rahul", 'Psychiatrist', 08);

#Q13. Insert a new department called ‘Radiology’.
insert into departments(department_id, dept_name) values (06, 'Radiology');

#Q14. Insert an appointment with today’s date and fees = 500.
insert into appointments(appointment_id, appointment_date, fees) values (1006, "2025-11-24", 500);

#Q15. Update the doctor_id of a patient whose patient_id = 3.
update patients
set doctor_id = 103
where patient_id = 3; 

#Q16. Update the fees of all appointments to increase them by 10%.
update appointments
set fees = fees * 1.10;

#Q17. Delete the patient whose name is ‘Rohan’
delete from patients
where name = "Rahul Sharma";

#Q18. Delete all appointments where fees are less than 300
delete from appointments
where fees < 300;

#Q19. Insert a medical record for patient_id = 2 with diagnosis = ‘Flu’.
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(6, 2, 'Flu', 1500, "2025-11-20");

#Q20. Update bill_amount to 0 for all records where diagnosis = ‘Free Checkup’.
update patient_records
set bill_amount = 0
where diagnosis = 'Free Checkup';

#Q21. Create a new user named hospital_admin.
create user 'hospital_admin@localhost' identified by 'hospital123';

#Q22. Grant SELECT and INSERT privileges on Patients table to hospital_admin.
grant select on patients to 'hospital_admin@localhost';
grant insert on patients to 'hospital_admin@localhost';

#Q23. Grant UPDATE privilege on Doctors table to hospital_admin.
grant update on doctors to 'hospital_admin@localhost';

#Q24. Revoke INSERT privilege on Patients from hospital_admin.
revoke insert on patients from 'hospital_admin@localhost';

#Q25. Grant ALL privileges on Appointments table to hospital_admin.
grant all on appointments to 'hospital_admin@localhost';

#Q26. Start a transaction and insert two new patient records.
insert into patients(patient_id, name, age, disease, doctor_id, phone_number) values
(7, "Mansi pol", 25, "Malaria ", 102, 9554029601),
(8, "Anushka patil", 35, "Diabetes ", 101, 8554120569);

#Q27. Update the fees of appointment_id = 5, then rollback.
update appointments
set fees = 200
where appointment_id = 1005;
rollback;

#Q28. Delete a doctor record inside a transaction and then commit.
delete from doctors
where doctor_id = 101;
commit;

#Q29. Insert a medical record and save the change using SAVEPOINT.
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(7, 3, 'Free Checkup', 200, "2025-11-22");
savepoint save_patient_record;
insert into patient_records(record_id, patient_id, diagnosis, bill_amount, admission_date) values
(11, 10, 'Fracture', 800, "2025-11-25");

#Q30. Undo the last operation after SAVEPOINT using ROLLBACK TO.
rollback to save_patient_record;

#Q31. Display all patients whose age > 50.
select * from patients where age > 50;

#Q32. List all doctors whose specialization = ‘Cardiology’.
select * from doctors where specialization = 'Cardiology';

#Q33. Show all appointments where fees > 1000.
select * from appointments where fees > 1000;

#Q34. Show patient name and disease where disease = ‘Diabetes’.
select name,disease from patients where disease = 'Diabetes ';

#Q35. Display all departments with department_id > 2.
select * from departments where department_id > 1002;

#Q36. Show details of appointments done on a specific date.
select * from appointments where appointment_date = "2025-11-24";

#Q37. List all medical records where bill_amount > 5000.
select * from patient_records where bill_amount > 500;

#Q38. Show all patients assigned to doctor_id = 4.
select name from patients where doctor_id = 104;

#Q39. Display appointments for patient_id = 10.
select appointment_date,patient_id from appointments where patient_id = 4;

#Q40. Show all records where diagnosis = ‘Fracture’.
select * from patient_records where diagnosis = 'Fracture';

#ASSIGNMENT 2

ALTER TABLE patients
ADD city VARCHAR(20);

update patients set city="pune" where patient_id = 2;
update patients set city="nagar" where patient_id = 1;
update patients set city="nashik" where patient_id = 4;
update patients set city="mumbai" where patient_id = 5;
update patients set city="supe" where patient_id= 3;

select * from appointments;

# Que 1. Display the distinct list of patient cities from the Patients table..
SELECT DISTINCT city
FROM Patients;

#	Que 2. Find all distinct doctor specializations.
Select distinct specialization
from doctors;

# Que 3. Show distinct appointment statuses.
alter table appointments
ADD status varchar(20);
update appointments set status = "cancelled" where patient_id = 1;
update appointments set status = "cancelled" where patient_id = 1;
update appointments set status = "pending" where patient_id = 2;
update appointments set status = "cancelled" where patient_id = 3;
update appointments set status = "Scheduled" where patient_id = 4;
update appointments set status = "ReScheduled" where patient_id = 5;

SELECT DISTINCT status
FROM Appointments;

# Que 4. Display patients whose age is between 30 and 50.
select * from patients
where age between 30 and 50;

# Que  5. Display bills where total_amount is between 5000 and 15000.
select * from patient_records 
where bill_amount between 5000 and 15000;

# Que  6. Select doctors whose experience is not between 5 and 15 years.
alter table doctors 
ADD experience varchar(30);

update doctors set experience = "ten_year" where department_id = 1;
update doctors set experience = "fifty_year" where department_id = 2;
update doctors set experience = "ten_year" where department_id = 3;
update doctors set experience = "six_year" where department_id = 4;
update doctors set experience = "five_year" where department_id = 5;
update doctors set experience = "two_year" where department_id = 6;
update doctors set experience = "six_year" where department_id = 7;
update doctors set experience = "two_year" where department_id = 8;

select * from doctors
where experience  not between 'five_year'  and 'fifty_year' ;

# Que  7. Show appointments scheduled between '2024-01-01' and '2024-02-01'.
select * from appointments
where appointment_date between '2024-01-01' and '2024-02-01';

# Que  8. Display patients whose city is IN ('Pune','Mumbai','Delhi').
SELECT *FROM Patients
WHERE city IN ('Pune', 'Mumbai', 'Delhi');

# Que  9. Display doctors whose specialization is IN ('Cardiology','Neurology').
select * from doctors
where specialization IN ('Cardiology','Neurology');
select*from doctors;

# Que  10. Show appointments where status is NOT IN ('Cancelled','Rescheduled').
select * from appointments
where status  NOT IN ('Cancelled','Rescheduled');

# Que  11. Show departments where department_name is NOT IN ('ICU','Emergency').
select * from departments
where dept_name  NOT IN ('ICU','Emergency');

# Que  12. Display all patients ordered by age ascending.
select * from patients
ORDER BY age ASC;

# Que  13. Display all doctors ordered by experience descending.
select * from doctors
ORDER BY experience desc;

#Que  14. Show appointments ordered by appointment_date descending.
select * from appointments
ORDER BY appointment_date desc;

# Que  15. Display billing records ordered by total_amount ascending.
select * from patient_records
ORDER BY bill_amount asc;

# Que  16. Count the number of patients in each city.
SELECT city, COUNT(*) patient_id
FROM Patients
GROUP BY city;

#Que  17. Show number of doctors in each specialization.
SELECT specialization, COUNT(*) doctor_id
from doctors
group by specialization ;

# QUE 18. Show total billing amount generated by each patient.
select record_id, sum(bill_amount)
from Patient_Records
group by record_id;
 
 # QUE  19. Show number of appointments per doctor.
select doctor_id, sum(appointment_id)
from Appointments
group by doctor_id;

# Que  20. Show departments where the number of doctors > 5.
SELECT DEPARTMENT_ID, COUNT(DOCTOR_ID)
FROM DOCTORS
GROUP BY DEPARTMENT_ID
HAVING COUNT(DOCTOR_ID) > 5;

# Que 21. Show cities where patient count is greater than 10.
SELECT city, COUNT(*) AS patient_id
FROM Patients
GROUP BY city
HAVING COUNT(*) > 10;

#Que22. Show doctors grouped by specialization where average experience is more than 7 years.
select specialization, avg(experience) 
from doctors
group by specialization
having avg(experience) > 7;

# Que 23. Display the first 5 patients from the Patients table.
select * from patients limit 5;

# Que 24. Display the first 10 appointments.
select * from appointments limit 10;

# Que 25. Display 5 patients after skipping first 5.
select * from patients limit 5 offset 5;

# Que 26. Display 10 billing records after skipping first 2.
select * from patient_records limit 10 offset 2;

# Que 27. Show the top 5 highest bill amounts.
select * from patient_records 
order by bill_amount desc
limit 5 ;

# Que 28. Display doctor list with 10 records after skipping first 10.
select * from doctors limit 3 offset 2;

# Que 29. Show appointments for doctors with specialization IN ('Orthopedic','Dermatology') ordered by appointment_date.
alter table appointments add specialization varchar(20);

select *from appointments;
ALTER TABLE appointments ADD specialization varchar(50);

update appointments set specialization = 'orthopedic';
update appointments set specialization = 'Dermatology';


select *from appointments where specialization IN ('Orthopedic','Dermatology')
ORDER BY appointment_date;
select * from appointments;

# Que 30. Group bills by payment_status and display groups having total count > 3. 
alter table patient_records add payment_status varchar(20);

update patient_records set payment_status = "Paid" where record_id = 1;
update patient_records set payment_status = "Paid" where record_id = 2;
update patient_records set payment_status = "Paid" where record_id = 3;
update patient_records set payment_status = "Pending" where record_id = 4;
update patient_records set payment_status = "Pending" where record_id = 5;
update patient_records set payment_status = "Paid" where record_id = 6;
update patient_records set payment_status = "Pending" where record_id = 7;

select payment_status,count(record_id)
from patient_records
group by payment_status
having count(record_id) > 3;

# Que 31. Show cities with patient count between 5 and 15.
select city, count(patient_id)
 from patients
 group by city 
 having count(patient_id) between 1 and 15;

# Que 32. Display top 3 patients who have the highest total billing amount.
select * from patient_records 
order by bill_amount desc
limit 3;

# Que 33. Show departments ordered alphabetically, skip first 2 and display next 4.
select * from departments
order by dept_name
limit 4 offset 2;

# Que 34. Display all appointments where appointment_time is NOT BETWEEN '10:00' and '17:00', ordered by appointment_time
alter table appointments add appointment_time time;

update appointments set appointment_time = "10:00:00" where appointment_id = 1001;
update appointments set appointment_time = "12:00:00" where appointment_id = 1002;
update appointments set appointment_time = "08:00:00" where appointment_id = 1003;
update appointments set appointment_time = "05:00:00" where appointment_id = 1004;
update appointments set appointment_time = "13:00:00" where appointment_id = 1005;
update appointments set appointment_time = "15:00:00" where appointment_id = 1006;

select * from appointments where appointment_time not between '10:00' and '17:00'
order by appointment_time;

# Que 35. Display the distinct cities of patients, ordered alphabetically, only first 3.
select distinct city from patients 
order by city asc
limit 3;

#ASSIGNMENT 3
use hospital;
# Que 1. Display the distinct list of cities where patients live.
select distinct city 
from patients;

 # Que 2. Show distinct specializations of doctors ordered alphabetically.
 select distinct specialization
 from doctors
 order by specialization asc;
 
 # Que 3. Display distinct appointment statuses sorted in descending order.
 select distinct status 
 from appointments
 order by status desc;
 
 # Que 4. Find patients whose age is between 25 and 55.
 select name,age
 from patients
 where age  between 25 and 55;
 
 # Que 5. Display billing records where total_amount is between 7000 and 20000
select * from patient_records
where bill_amount between 7000 and 20000;

# Que 6. Show doctors whose experience is NOT BETWEEN 3 and 12 years.
select doctor_name from doctors
where experience NOT BETWEEN three_year and twelve_years;
select* from doctors;

 # Que 7. Display appointments scheduled between '2024-03-01' and '2024-04-01'.
 select * from appointments 
 where status between '2024-03-01' and '2024-04-01';
 
 # Que 8. Show patients whose city is IN ('Pune','Chennai','Bangalore').
 select name,city
 from patients
 where city  IN ('Pune','Chennai','Bangalore');
 
 # Que 9. Show doctors whose specialization is IN ('Orthopedic','Dermatology','Cardiology')
 select doctor_name,specialization
 from doctors
 where specialization IN ('Orthopedic','Dermatology','Cardiology');
 
# Que  10. Display appointments where status is NOT IN ('Cancelled','No Show').
select status from appointments
where status  NOT IN ('Cancelled','No Show');

# Que  11. Show departments where department_name is NOT IN ('ICU','Emergency','Radiology').
select dept_name
from departments
where dept_name NOT IN ('ICU','Emergency','Radiology');

#Que  12. Display all patients ordered by age descending.
select * from patients
order by age desc;

# Que  13. Show all doctors ordered by experience ascending.
select doctor_name,experience
from doctors
order by experience asc;

# Que  14. Display appointments ordered by appointment_date and appointment_time.
select appointment_date , appointment_time
from appointments
order by appointment_date , appointment_time;

# Que  15. Display billing records ordered by total_amount descending.
select * from patient_records
order by bill_amount desc;

# Que  16. Count number of patients in each city.
select city,count(patient_id)
from patients
group by city;

# Que  17. Count number of doctors in each specialization.
select doctor_name,count(specialization)
from doctors
group by doctor_name;

# Que  18. Show number of appointments for each status.
select appointment_id , count(*)status 
from appointments
group by appointment_id;

# Que  19. Show payment_status and total number of bills for each status.
select status,count(*) fees
from appointments
group by status;

# Que  20. Show specializations where average experience is more than 8 years.
select specialization,avg(experience)
from doctors
group by specialization
having avg(experience) > 8;

# Que  21. Display cities where patient count is greater than 20.
select city,count(*)patient_id
from patients
group by city
having patient_id > 20;

# Que  22. Show departments where the number of doctors is greater than 4.
select department_id,count(*)doctor_id
from doctors
group by department_id
having doctor_id > 4;

# Que  23. Show patients aged NOT BETWEEN 30 and 60.
select name,age
from patients
where age NOT BETWEEN 30 and 60;

# Que  24. Display the first 10 registered patients.
select * from patients
order by patient_id
limit 10;

# Que  25. Display the first 5 billing records with highest amounts.
select bill_amount from patient_records
order by bill_amount desc
limit 5;

# Que  26. Display 8 appointments after skipping the first 5.
select * from appointments
limit 8 offset 5;
select * from appointments;

# Que  27. Display 6 doctors after skipping the first 3.
select * from doctors
limit 6
offset 3;

# Que  28. Display top 3 patients with the highest age values.
SELECT *
FROM patients
ORDER BY age DESC
LIMIT 3;

# Que  29. Display the top 10 appointments with the earliest dates.
select * from appointments
order by appointment_date asc
limit 10;

# Que  30. Show 5 unique patient cities sorted in alphabetical order.
select name,city
from patients
order by city asc
limit 5;

# Que  31. Display cities where patient count is BETWEEN 5 and 15.
select city,count(*)patient_id
from patients
group by city
having patient_id BETWEEN 5 and 15;
 
# Que 32. Show statuses of appointments that appear more than 10 times.
select status, count(*)
from Appointments
group by status
having count(*) > 10;

# Que  33. Display specializations of doctors that appear more than 5 times.
SELECT specialization, COUNT(*) doctor_id
FROM doctors
GROUP BY specialization
HAVING COUNT(*) > 5;

# Que  34. Show the appointment_date values that occur more than once.
select status, count(*)
from Appointments 
group by status
having count(*) > 1 

#Que  35. Show floor numbers in departments that appear more than 2 times.
alter table departments add floor tinyint;
update departments set floor = 1 where department_id = 01;
update departments set floor = 1 where department_id = 02;
update departments set floor = 1 where department_id = 03;
update departments set floor = 2 where department_id = 04;
update departments set floor = 2 where department_id = 05;
update departments set floor = 3 where department_id = 06;
update departments set floor = 4 where department_id = 07;
update departments set floor = 6 where department_id = 08;

select floor,count(*)
from departments
group by floor
having count(*) > 2;

# Que  36. Display gender groups where patient count is greater than 25.
select patient_id , count(*)
from patients
group by patient_id
having count(*)>25;

# Que  37. Show patients whose admission_date is NOT BETWEEN '2024-01-01' and '2024-02-01'.
select * from patient_records
where admission_date not between '2024-01-01' and '2024-02-01';

#38. Display departments located on floors IN (1, 2, 4, 6).
select * from departments 
where floor in (1,2,4,6); 

#39. Show the top 12 bills ordered by bill_date descending.
select * from patient_records
order by bill_date asc
limit 12;

# Que 40. Display cities of patients older than 60 and limit the result to 5.o
select city,age from patients
where age > 60
limit 5;