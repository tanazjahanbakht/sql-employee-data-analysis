Select *
from employee_demographics;

-- select
select first_name, 
last_name, 
birth_date,
(age + 10) *8
from employee_demographics
;

-- distinct. looking for unique 
select distinct first_name, gender
from employee_demographics
;

-- where caluse
select *
from employee_salary
where first_name = 'leslie'
;


select *
from employee_salary
where salary <= 50000
;

select *
from employee_demographics
where gender != 'female'
;


-- and or not -- logical operators

select *
from employee_demographics
where birth_date > '1985-01-01'
or not gender = 'male'
;

-- looking for exact match

select *
from employee_demographics
where (first_name = 'leslie' and age = 44) or age > 55
;

-- like statement. for looking for a pattern
-- % and __ % yani harchizi, _ yani be tedade un underline
select *
from employee_demographics
where birth_date like '%_07_%'
;

-- group by , order by

select gender, avg(age)
from employee_demographics
group by gender
;


select occupation, salary
from employee_salary
group by occupation, salary
;

select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender
;

-- order by
select *
from employee_demographics
order by gender, age desc
;

-- we can use column number instead of column name however it is not recomended

-- having vs where. having comes after group by

select gender, avg(age)
from employee_demographics
group by gender
having avg(age) < 40
;


select occupation, avg(salary)
from employee_salary
where occupation like '%manager%'
group by occupation
having avg(salary) > 75000
;


select occupation, avg(salary)
from employee_salary
group by occupation
having avg(salary) > 50000
;

-- limits , ailiasing
select *
from employee_demographics
order by age desc
limit 5, 1
;

-- ailiasing is for changing the column names

select gender, avg(age) as avggg
from employee_demographics
group by gender
having avggg> 40
;

-- joins. we want to join two tables which have one mutual column 
-- even if the column name is not the same in both tables but the data is the same
select *
from employee_demographics;

select *
from employee_salary;

-- inner join
select *
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;


select dem.employee_id, age, occupation
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
;


-- outer join. left join or right join 
-- for left join takes everything form left table (first table)
-- for right join takes everything from right table (second table)
-- age chizi toye table aval nabashe vali tu dovomi bashe vaghti right join mikonim
-- toye table join shode miad vali dar table aval null neshoun mide chon har radif ye match mikhad
select *
from employee_demographics as dem
right join employee_salary as sal
	on dem.employee_id = sal.employee_id
;

-- self join
-- it a join where you tie the table to itself

-- secret santa table
select emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_name,
emp2.first_name as first_name,
emp2.last_name as last_name
from employee_salary emp1
join employee_salary emp2
	on emp1.employee_id + 1 = emp2.employee_id
;

-- joining multiple tables toghether
-- dem oun column employee_id ro nadare pas nmitunim ba pd joinesh konim
select *
from parks_departments
;

select *
from employee_demographics as dem
right join employee_salary as sal
	on dem.employee_id = sal.employee_id
inner join parks_departments pd
	on sal.dept_id = pd.department_id
;

-- unions




