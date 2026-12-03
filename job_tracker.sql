create database job_tracker;

use job_tracker;

create table companies(
company_id int primary key auto_increment,
company_name varchar(50) not null,
city varchar(50)
);

create table job_applications(
app_id int primary key auto_increment,
company_id  int,
role_title varchar(50) not null,
status varchar(30),
check (status in ('applied','interview','offer','rejected')),
applied_date date not null,
interview_date date null,
check (interview_date >= applied_date),
foreign key(company_id) references companies(company_id)
);

show create  table companies;
show create table job_applications;
 
insert into companies(company_name) values
('microsoft'),('google'),('apple');

update companies set city = 'washington'
where (company_id ='1');
update companies set city = 'california'
where (company_id ='2');
update companies set city = 'washington'
where (company_id ='3');

insert into job_applications(company_id,status,role_title,applied_date,interview_date) values
('2','interview','software engineer','2026-12-1','2026-12-5'),
('3','offer','data analyst','2026-11-25','2026-11-30'),
('2','applied','ai engineer','2026-12-2','2026-12-4'),
('1','rejected','senior engineer','2026-12-9',null);

update job_applications set company_id = 'null'
where (app_id='7');
update job_applications set company_id = '2'
where (app_id='7');

describe companies;
describe job_applications;

select* from companies;
select* from job_applications;

select role_title,status,applied_date
from job_applications 
where applied_date between '2026-12-1' and '2026-12-10';

select distinct applied_date from job_applications;
 
select * from companies 
inner join job_applications on job_applications.company_id=companies.company_id;

select status,
count(*)
from companies
inner join job_applications on companies.company_id=job_applications.company_id 
group by status
order by count(*) desc ;

select companies.company_name,city, job_applications.role_title,status
from companies
inner join job_applications on companies.company_id=job_applications.company_id
where status in ('interview' , 'offer');

select company_name,city,role_title,status
from companies
left join job_applications on 
companies.company_id=job_applications.company_id
order by company_name asc;

select company_name,role_title,status,applied_date
from companies
right join job_applications on
companies.company_id=job_applications.company_id
order by applied_date asc;

-- Query 1: Applications without a scheduled interview date
select companies.company_name,job_applications.role_title,status,applied_date
from companies
inner join job_applications on 
companies.company_id=job_applications.company_id
where interview_date is null;

-- Query 2: Applications submitted in december 2026 (newest first)
select companies.company_name,job_applications.role_title,status,applied_date
from companies
inner join job_applications on 
companies.company_id=job_applications.company_id
where applied_date  between '2026-12-01' and '2026-12-31'
order by applied_date desc;

-- Query 3: Companies with more than 1 job application
select company_name,
count(app_id) as total_applications
from job_applications
inner join companies on 
companies.company_id=job_applications.company_id
group by company_name
having total_applications>1
order by total_applications desc;

-- Query 4: Earliest and latest application date per company
select company_name,
min(applied_date) as first_applied_date,
max(applied_date) as last_applied_date
from companies
inner join job_applications on
companies.company_id=job_applications.company_id
group by company_name
order by company_name asc;

-- Query 5: Total number of applications grouped by status
select status,
count(*) as status_count
from job_applications
group by status
order by status_count desc;

-- Query 6: Applications for companies location in washington
select company_name,role_title,status,applied_date,city
from job_applications
inner join companies on
job_applications.company_id=companies.company_id
where city='washington'
order by applied_date asc;

-- Query 7: Applications with a scheduled interview date (earliest first)
select company_name,role_title,status,applied_date,interview_date
from job_applications 
left join companies on
companies.company_id=job_applications.company_id
where interview_date is not null
order by interview_date asc;

-- Query 8: Scheduled interview for applications submitted after 2026-11-26
select company_name,role_title,status,applied_date,interview_date
from job_applications 
left join companies on
companies.company_id=job_applications.company_id
where interview_date is not null
and  applied_date>'2026-11-26'
order by applied_date desc;

-- Query 9: Count of scheduled interviews per company (including companies with 0)
select company_name,
count(interview_date) as scheduled_interview_dates
from companies 
left join job_applications on
job_applications.company_id=companies.company_id
group by company_name
order by scheduled_interview_dates desc;

-- Query 10: Active pipeline count ('interview' or 'offer') per company and city
select companies.company_name,companies.city,
count(job_applications.app_id) as active_pipeline_count
from companies
left join job_applications on 
job_applications.company_id=companies.company_id
and job_applications.status in ('interview','offer')
group by companies.company_name,companies.city
order by  active_pipeline_count desc,company_name asc ;















