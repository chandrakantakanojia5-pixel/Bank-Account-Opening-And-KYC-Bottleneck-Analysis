create database Banking_project;
show databases;
use Banking_project;
select * from applications;
select * from branches;
select * from customers;
select count(*) from document_submissions;
select count(*) from kyc_history_stage;
select count(*) from officers;
describe applications;
describe branches;
describe customers;
describe document_submissions;
describe kyc_history_stage;
describe officers;

#### 1)Which branches receive the highest number of account-opening applications, and how does their workload compare with monthly capacity?
select applications.branch_id,count(application_id) as total_applications ,monthly_application_capacity 
from applications inner join branches on branches.branch_id=applications.branch_id
group by applications.branch_id,monthly_application_capacity order by total_applications desc;


select applications.branch_id,count(application_id) as total_applications ,monthly_application_capacity ,
ROUND(COUNT(application_id)*100/monthly_application_capacity,0) as capacity_utilization_percentage
from applications inner join branches on branches.branch_id=applications.branch_id
group by applications.branch_id,monthly_application_capacity order by total_applications desc limit 10;


##### 2)Which branches have the longest average application-processing time?
select applications.branch_id,branch_name, round(avg(total_processing_days),0) from applications 
join branches on applications.branch_id=branches.branch_id 
group by applications.branch_id,branch_name  order by round(avg(total_processing_days),0) desc ;


### 3)what is the application status of each branch
select applications.branch_id ,branch_name, application_status,count(application_id)
from applications inner join branches on branches.branch_id=applications.branch_id group by applications.branch_id,branch_name,application_status
order by applications.branch_id desc;

#### 4) how many pending applications each branch have
select applications.branch_id,branch_name,count(application_id) as total_pending_applications
from applications inner join branches on applications.branch_id=branches.branch_id
where application_status="pending" group by applications.branch_id,branch_name order by total_pending_applications desc limit 10;

###5) officers who have pending applications from each branch 
select officer_name,applications.branch_id,branch_name,count(application_id)as total_pending_applications
from applications inner join branches on applications.branch_id=branches.branch_id
inner join officers on applications.assigned_officer_id=officers.officer_id where application_status="pending" and active_flag="y"
group by officer_name,applications.branch_id,branch_name order by total_pending_applications desc;

#### can we say officers who have more no. of applications to handle are taking longer processing days?

select assigned_officer_id, count(application_id)as total_applications,
round(avg(total_processing_days),0)as average_processing_days,max(total_processing_days)as maximum_processing_days,
count(total_processing_days)as total_processing_days
from applications group by assigned_officer_id order by total_applications desc
limit 5;

#### 6)officers with  high workload also have a large pending backlog, and whether their pending percentage is high.
select assigned_officer_id ,count(application_id)as total_applications,
 sum(case when application_status='pending' then 1
else 0 end)as pending_applications, round(sum(case when application_status='pending' then 1
else 0 end)*100/count(application_id),0)as total_pending_percentage from applications
group by assigned_officer_id order by total_applications desc;

###Which officers have the highest pending percentage despite low workloads?
select assigned_officer_id ,count(application_id)as total_applications,
 sum(case when application_status='pending' then 1
else 0 end)as pending_applications, round(sum(case when application_status='pending' then 1
else 0 end)*100/count(application_id),0)as total_pending_percentage from applications
group by assigned_officer_id order by total_applications limit 10 ;


 
 

 
 #### 7)how many KYC STAGES ARE THERE IN ACCOUNT OPENING PROCESS
 select distinct stage_name,stage_sequence from kyc_history_stage;
 
 
 #### 8)total applications in each kyc stages
 select stage_name,stage_sequence, count(applications.application_id) as pending_application
 from kyc_history_stage join applications on applications.application_id=kyc_history_stage.application_id
 where application_status="pending" group by stage_name ,stage_sequence order by pending_application desc;
 
#### 9)the average and maximum duration recorded for each KYC stage:
SELECT
    stage_name,
    stage_sequence,
    round(AVG(stage_duration_days),0) AS avg_days,
    MAX(stage_duration_days) AS max_days
FROM kyc_history_stage
GROUP BY stage_name, stage_sequence
ORDER BY stage_sequence;


#### Find stages taking longer than the overall average
select round(avg(stage_duration_days),0) from kyc_history_stage;
select stage_name,stage_sequence,round(avg(stage_duration_days),0)as average_days from
kyc_history_stage group by stage_name,stage_sequence having round(avg(stage_duration_days),0)
 >(select round(avg(stage_duration_days),0) from kyc_history_stage);


#####Does application risk level relate to longer processing time?
select round(avg(total_processing_days),0) from applications;
select  risk_category, round(avg(total_processing_days),0) from applications group by risk_category 
having round(avg(total_processing_days),0)
>(select round(avg(total_processing_days),0) from applications);




### 10)customers submit documents and whats the reason behind the document get rejected by reviewing officer

select distinct document_type
 from document_submissions;

####11) which is the most common reason for documents get rejected by bank;
select rejection_reason,count(application_id)as rejected_documents from document_submissions
where document_status='rejected' group by rejection_reason order by rejected_documents desc;


#### 12)Which customer type has given highest application and their digital literacy band
select customer_type,digital_literacy_band,application_channel,count(applications.application_id)as total_applications
from applications join customers on customers.customer_id=applications.customer_id where existing_customer_flag="y"
group by customer_type,digital_literacy_band,application_channel order by total_applications desc;

#### 13)Which customer types have the highest number of rejected account-opening applications?
select customer_type,digital_literacy_band,application_channel,count(applications.application_id)as rejected_total_applications
from applications join customers on customers.customer_id=applications.customer_id where application_status='rejected' and existing_customer_flag='y'
group by customer_type,digital_literacy_band,application_channel order by rejected_total_applications desc;

#### can we say application priority levels have the largest backlog?
select priority_level, count(application_id)total_applications, sum(case when application_status='pending' then 1
else 0 end) as total_pending_applications ,
round(sum(case when application_status='pending' then 1
else 0 end)*100/count(application_id),0)as total_pending_percentage from applications 
group by priority_level order by total_pending_applications; 


###14) which branches has maximum rejection rate 
select applications.branch_id,branch_name, count(application_id) ,
sum(case when application_status='rejected' then 1
else 0 end)as rejected_applications ,
round(sum(case when application_status='rejected' then 1
else 0 end) *100 /count(application_id),2) as rejected_percentage
from applications join branches on branches.branch_id=applications.branch_id
group by branch_id,branch_name  order by rejected_percentage desc;





