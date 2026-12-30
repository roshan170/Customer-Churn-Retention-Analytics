create database customer_churn_db;
use customer_churn_db;
create table customers(
customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);

select * from customers;

-- dispaly 10 records
select * from customers limit 10;

-- check total customer records
select count(*) as total_customers from customers;

-- check cutomer distribution 
select count(*) as total_customers,churn from customers group by churn;

-- calculate churn percentage
select count(*) as total_customer,
round(count(*) * 100/(select count(*) from customers),2)as percentage 
from customers 
group by churn;

-- Find the total number of customers. Business question: How many customers are registered with the company?
select count(*) as total_customers
from customers;

-- Find the total number of customers who left the company.
select count(*) as total_customers
from customers where churn="yes";

-- Find customers who have monthly charges greater than 70
select customerid,monthlycharges, churn from customers
where monthlycharges > 70;

-- Find the average monthly charges of customers.
select round(avg(monthlycharges),2) as avg_monthcharges
from customers;

-- Find the maximum and minimum monthly charges.
select max(monthlycharges)as max_monthlycharges,min(monthlycharges)As min_monthlycharges
from customers;

-- Find the number of customers in each gender.
select count(customerid) as count,gender
from customers
group by gender;

-- Find churn count based on contract type.
select count(*) as count , contract,churn
from customers 
group by contract,churn;

-- Calculate the churn percentage for each contract type.
select contract,count(*) as total_customers,sum(case 	
when churn='yes' then 1 else 0 end) as churned_customers,
round(sum(case when churn='yes' then 1 else 0  end)/count(*),2)*100 as churned_percentage
from customers
group by contract;

-- Find the number of customers who churned under each payment method.
select paymentmethod,churn,count(*) as total_customer
from customers
group by paymentmethod,churn
order by customer_count  asc;

-- Calculate the churn percentage for each payment method.
select paymentmethod,count(*) as customer_count,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*),2) *100 as churned_percentage
from customers 
group by paymentmethod
order by churned_customer asc;

-- Write a SQL query to calculate the number of customers in each tenure group.
select 
case
when tenure < 12 then 'new customer'
when tenure <= 36 then 'regular customer'
else 'loyal customer'
end as customer_category,
count(*) as total_customer
from customers 
group by customer_category;

-- Find how many customers churned in each tenure group and calculate their churn percentage.
select 
case 
when tenure < 12 then 'new customers'
when tenure <= 36 then 'regular customers'
else 'loyal customers'
end as customer_category,
count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end) /count(*) ,2) *100 as churn_percentage
from customers
group by customer_category;

-- Find the average monthly charges for each contract type.
select contract,round(avg(monthlycharges),2) as monthly_average_charges
from customers 
group by contract;

-- Find the average total amount paid by customers under each contract type.
select contract,round(avg(totalcharges)) as total_charges
from customers
group by contract;

-- Let's identify customers whose monthly charges are higher than the overall average monthly charges.
select * from customers 
where monthlycharges >
(select avg(monthlycharges) from customers);

-- How many customers have monthly charges higher than the overall average?
select count(*) from customers
where monthlycharges >
(select avg(monthlycharges) from customers);

-- Identify the top 10 customers who have paid the highest total charges.
select customerid,totalcharges
from customers 
order by totalcharges desc limit 10;

-- Calculate the total number of customers and churned customers in one summary.
with cte as(
select count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customers
from customers)
select * from cte;


-- Calculate the overall churn percentage using a CTE.
with cte as (
select count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churned_percentage
from customers)
select * from cte;

-- Find the top 10 customers based on MonthlyCharges and assign a rank to each customer.
select customerid,monthlycharges,
rank() over(order by monthlycharges desc)as customer_rank
from customers  
limit 10;

-- Compare each customer's monthly charges with the previous customer's monthly.
select customerid,monthlycharges,
lag (monthlycharges)over( order by monthlycharges ) as previous_charges
from customers;

-- Compare each customer's monthly charges with the after customer's monthly.
select customerid,monthlycharges,
lead(monthlycharges) over (order by monthlycharges asc) as after_charges
from customers;

-- Find the top 10 customers with the highest MonthlyCharges, using ROW_NUMBER().
select customerid,monthlycharges,
row_number() over (order by monthlycharges desc) as 'row_number'
from customers
limit 10;


-- Rank customers by contract type.
select customerid,monthlycharges,contract,
rank() over (partition by contract order by monthlycharges desc) as monthly_rank
from customers
limit 20;

-- Write a SQL query to display: find the running total
select customerid,monthlycharges,
sum(monthlycharges)over(order by monthlycharges) as running_total
from customers; 

-- identify customers who are more likely to leave the service.
select customerid,contract,monthlycharges,tenure,churn
from customers
where churn='yes' and contract='month-to-month' and monthlycharges >
(select avg(monthlycharges)
from customers);


-- Find internet service-wise customer distribution.
select count(*) as count_customers,
internetservice
from customers
group by internetservice;

-- Churn Analysis by Internet Service: which internet service category has the highest customer churn.
select internetservice,count(*) as total_customer,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churned_percentage
from customers
group by internetservice
order by churned_percentage desc;

-- Revenue Analysis by Churn Status:the accumulated customer charges between customers who stayed and customers who left.
select churn,count(*) as total_customer,
sum(totalcharges)as total_charges,
round(avg(monthlycharges),2) as average_monthly_charges,
round(avg(tenure),2) as average_tenue
from customers
group by churn;

-- Customer Risk Analysis: The company wants to identify customers who are at risk of leaving.
select customerid,tenure,monthlycharges,contract,churn
from customers
where churn='yes' and tenure < 12 and monthlycharges >70
order by monthlycharges desc;

-- Churn Rate by Tenure Group-The company wants to understand which customer tenure group has the highest churn rate.
select 
case
when tenure < 12 then 'new customer'
when tenure <= 36 then 'regular customer'
else 'loyal customer'
end as customer_category,
count(*) as total_customer,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end) /count(*)*100,2) as churn_percentage
from customers 
group by customer_category;

-- Customer Revenue Contribution: The company wants to identify which contract type contributes the highest total revenue.
select contract,count(*) as total_customer,
sum(totalcharges) as total_revenue,
avg(totalcharges) as average_revenue,
avg(tenure) as average_tenure
from customers 
group by contract; 

-- Identify High-Value Customers: The company wants to identify its top 10 customers based on total spending.
select customerid,contract,tenure,monthlycharges,totalcharges
from customers
where totalcharges >3000
order by totalcharges desc
limit 10;

-- Customer Segmentation by Spending: The company wants to classify customers based on their total spending.
select
case
when totalcharges > 5000 then 'high spender'
when totalcharges >=2000 then 'medium spender'
else 'low spender'
end 
as spending_category,
count(*) as total_customer,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churn_percentage
from customers
group by spending_category;

-- Churn Analysis by Internet Service and Contract: Business scenario: The company wants to understand which combination of internet service and contract type has the highest churn.
select internetservice,contract,
count(*) as total_customer,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churn_percentage
from customers
group by internetservice,contract
order by churn_percentage desc;

-- Find Customers Who Pay Above Their Contract's Average
select customerid,contract,monthlycharges,
avg(monthlycharges) over (partition by contract) as above_average_customers
from customers;

-- Customers with High Charges and Short Tenure.
select customerid,tenure,monthlycharges,contract,internetservice
from customers
where tenure <12 and monthlycharges > 80 and churn='no'
order by monthlycharges desc;

-- Churn Rate by Payment Method: which payment methods are associated with higher customer churn.
select paymentmethod,count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churn_percentage
from customers
group by paymentmethod
order by churn_percentage desc;

-- Customer Retention Analysis:how many customers remain with the company at different tenure stages.
select 
case 
when tenure <12 then 'new'
when tenure <=36 then 'medium'
else 'long-term'
end
as tenure_category,
count(*) as total_customers,
sum(case when churn='no' then 1 else 0 end) as retained_churn,
round(sum(case when churn='no' then 1 else 0 end)/count(*)*100,2) as rention_percentage
from customers
group by tenure_category;

-- the top 3 highest-paying customers within each contract type.
with cte as(
select customerid,contract,monthlycharges,
row_number() over(partition by contract order by monthlycharges desc) as customer_rank
from customers)
select * from cte
where customer_rank <=3;

-- Find the churn percentage for customers grouped by both:- InternetService- SeniorCitizen
select internetservice,seniorcitizen,count(*) as total_customer,
sum(case when churn='yes' then 1 else 0 end) as churned_customer,
round(sum(case when churn='yes' then 1 else 0 end)/count(*)*100,2) as churn_percentage
from customers
group by internetservice,seniorcitizen
order by churn_percentage desc;