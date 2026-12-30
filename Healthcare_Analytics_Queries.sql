-- Q1. Retrieve the first 10 patients from Bengaluru with their basic details.

select patient_id,
       concat(first_name, ' ', last_name) as full_name,
       city,
       blood_group
from patients
where city = 'Bengaluru'
order by patient_id
limit 10;


-- Q2: Retrieve active doctors with more than 10 years of experience.

select *
from doctors
where status = 'Active'
  and experience_years > 10;


-- Q3: Find the total number of unique patients treated by each doctor.

select d.doctor_id,
       concat(d.first_name, ' ', d.last_name) as doctor_name,
       count(distinct a.patient_id) as patient_count
from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.doctor_id, d.first_name, d.last_name;


-- Q4: Find the number of paid bills and total net amount for each payment mode.

select payment_mode,
       count(*) as paid_bill_count,
       sum(net_amount) as total_net_amount
from bills
where payment_status = 'Paid'
group by payment_mode;


-- Q5: Find the top 5 departments with the highest total revenue.

select d.department_name,
       sum(b.net_amount) as total_revenue
from bills b
join appointments a
on b.appointment_id = a.appointment_id
join departments d
on a.department_id = d.department_id
group by d.department_id, d.department_name
order by total_revenue desc
limit 5;


-- Q6: Create a view to display each doctor's total revenue from paid bills.

create or replace view vw_doctor_revenue as
select d.doctor_id,
       concat(d.first_name, ' ', d.last_name) as doctor_name,
       sum(b.net_amount) as total_revenue
from doctors d
join bills b
on d.doctor_id = b.doctor_id
where b.payment_status = 'Paid'
group by d.doctor_id, d.first_name, d.last_name;

-- Display all doctor revenue records.

select *
from vw_doctor_revenue;

-- Display doctors with total revenue greater than 1000.

select *
from vw_doctor_revenue
where total_revenue > 1000;


-- Q7: Find the top 5 patients who have paid the highest total amount.

select concat(p.first_name, ' ', p.last_name) as patient_name,
       sum(b.net_amount) as total_amount_paid
from patients p
join bills b
on p.patient_id = b.patient_id
where b.payment_status = 'Paid'
group by p.patient_id, p.first_name, p.last_name
order by total_amount_paid desc
limit 5;


-- Q8: Retrieve medications prescribed by doctors belonging to departments
-- whose names contain 'ology'.

select distinct m.generic_name, m.brand_name
from medications m
join doctors d
on m.doctor_id = d.doctor_id
join departments dep
on d.department_id = dep.department_id
where dep.department_name like '%ology%';


-- Q9: Find the top 3 earning patients per city using a window function.

with patient_totals as (
    select p.patient_id,
           p.city,
           concat(p.first_name, ' ', p.last_name) as patient_name,
           sum(b.net_amount) as total_amount_paid
    from patients p
    join bills b
    on p.patient_id = b.patient_id
    where b.payment_status = 'Paid'
    group by p.patient_id, p.city, p.first_name, p.last_name
),

ranked_patients as (
    select *,
           dense_rank() over (
               partition by city
               order by total_amount_paid desc
           ) as ranks
    from patient_totals
)

select city,
       patient_name,
       total_amount_paid,
       ranks
from ranked_patients
where ranks <= 3
order by city, ranks;


-- Q10: Increase the discount by 5% for all pending bills.

-- Check the number of pending bills.

select count(*) as pending_bills
from bills
where payment_status = 'Pending';

-- Preview pending bills before updating.

select bill_id, payment_status, discount
from bills
where payment_status = 'Pending'
limit 5;

-- Increase the existing discount by 5%.

update bills
set discount = discount * 1.05
where payment_status = 'Pending';

-- Verify the updated discounts.

select bill_id, payment_status, discount
from bills
where payment_status = 'Pending'
limit 5;


-- Q11 Part A: Find doctors who have handled more than 8 appointments using a CTE.

with doctor_appointments as (
    select d.doctor_id,
           concat(d.first_name, ' ', d.last_name) as doctor_name,
           count(a.appointment_id) as appointment_count
    from doctors d
    join appointments a
    on d.doctor_id = a.doctor_id
    group by d.doctor_id, d.first_name, d.last_name
)

select doctor_id,
       doctor_name,
       appointment_count
from doctor_appointments
where appointment_count > 8;


-- Q11 Part B: Automatically set the discount to 10% of net_amount
-- when a new bill is inserted with a NULL discount.

drop trigger if exists trg_update_discount;

delimiter //

create trigger trg_update_discount
before insert on bills
for each row
begin
    if new.discount is null then
        set new.discount = new.net_amount * 0.10;
    end if;
end//

delimiter ;

-- Verify the trigger.

show triggers like 'bills';
