create database revenue_project;
use revenue_project;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50)
);


INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'Chennai', 'Tamil Nadu'),
(2, 'Priya Sharma', 'Bangalore', 'Karnataka'),
(3, 'Rahul Raj', 'Hyderabad', 'Telangana'),
(4, 'Divya S', 'Chennai', 'Tamil Nadu'),
(5, 'Karthik M', 'Coimbatore', 'Tamil Nadu'),
(6, 'Sneha R', 'Bangalore', 'Karnataka'),
(7, 'Vijay Kumar', 'Madurai', 'Tamil Nadu'),
(8, 'Anjali P', 'Hyderabad', 'Telangana'),
(9, 'Suresh B', 'Chennai', 'Tamil Nadu'),
(10, 'Meena K', 'Coimbatore', 'Tamil Nadu');

select * from customers;


CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 25000.00),
(103, 'Headphones', 'Accessories', 2500.00),
(104, 'Keyboard', 'Accessories', 1500.00),
(105, 'Monitor', 'Electronics', 18000.00),
(106, 'Smart Watch', 'Wearables', 7000.00),
(107, 'Tablet', 'Electronics', 22000.00),
(108, 'Mouse', 'Accessories', 900.00);

select * from products;


CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    quantity INT,
    total_amount DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);



INSERT INTO Sales VALUES
(1001, 1, 101, '2025-01-05', 2, 110000.00),
(1002, 2, 102, '2025-01-12', 3, 75000.00),
(1003, 3, 103, '2025-01-18', 5, 12500.00),
(1004, 4, 105, '2025-01-25', 2, 36000.00),

(1005, 5, 101, '2025-02-03', 3, 165000.00),
(1006, 6, 102, '2025-02-10', 4, 100000.00),
(1007, 7, 106, '2025-02-17', 5, 35000.00),
(1008, 8, 104, '2025-02-24', 8, 12000.00),

(1009, 9, 101, '2025-03-04', 4, 220000.00),
(1010, 10, 102, '2025-03-11', 5, 125000.00),
(1011, 1, 105, '2025-03-19', 3, 54000.00),
(1012, 2, 103, '2025-03-27', 10, 25000.00),

(1013, 3, 101, '2025-04-05', 5, 275000.00),
(1014, 4, 102, '2025-04-12', 6, 150000.00),
(1015, 5, 107, '2025-04-19', 4, 88000.00),
(1016, 6, 106, '2025-04-26', 6, 42000.00),

(1017, 7, 101, '2025-05-03', 6, 330000.00),
(1018, 8, 102, '2025-05-11', 7, 175000.00),
(1019, 9, 105, '2025-05-18', 4, 72000.00),
(1020, 10, 103, '2025-05-25', 15, 37500.00),

(1021, 1, 101, '2025-06-04', 7, 385000.00),
(1022, 2, 102, '2025-06-12', 8, 200000.00),
(1023, 3, 107, '2025-06-20', 5, 110000.00),
(1024, 4, 106, '2025-06-27', 8, 56000.00),

(1025, 5, 101, '2025-07-05', 8, 440000.00),
(1026, 6, 102, '2025-07-13', 9, 225000.00),
(1027, 7, 105, '2025-07-20', 5, 90000.00),
(1028, 8, 103, '2025-07-28', 20, 50000.00),

(1029, 9, 101, '2025-08-04', 9, 495000.00),
(1030, 10, 102, '2025-08-12', 10, 250000.00),
(1031, 1, 107, '2025-08-19', 6, 132000.00),
(1032, 2, 106, '2025-08-27', 10, 70000.00),

(1033, 3, 101, '2025-09-05', 10, 550000.00),
(1034, 4, 102, '2025-09-13', 11, 275000.00),
(1035, 5, 105, '2025-09-20', 6, 108000.00),
(1036, 6, 103, '2025-09-28', 25, 62500.00),

(1037, 7, 101, '2025-10-04', 11, 605000.00),
(1038, 8, 102, '2025-10-12', 12, 300000.00),
(1039, 9, 107, '2025-10-20', 7, 154000.00),
(1040, 10, 106, '2025-10-28', 12, 84000.00),

(1041, 1, 101, '2025-11-05', 12, 660000.00),
(1042, 2, 102, '2025-11-13', 13, 325000.00),
(1043, 3, 105, '2025-11-21', 8, 144000.00),
(1044, 4, 103, '2025-11-29', 30, 75000.00),

(1045, 5, 101, '2025-12-04', 14, 770000.00),
(1046, 6, 102, '2025-12-12', 15, 375000.00),
(1047, 7, 107, '2025-12-20', 9, 198000.00),
(1048, 8, 106, '2025-12-28', 15, 105000.00);



select * from sales;


CREATE TABLE Revenue_Forecast (
    forecast_id INT PRIMARY KEY,
    forecast_month DATE,
    predicted_revenue DECIMAL(12,2),
    actual_revenue DECIMAL(12,2),
    forecast_method VARCHAR(50)
);


INSERT INTO Revenue_Forecast VALUES
(1, '2026-01-01', 2050000.00, NULL, 'Moving Average'),
(2, '2026-02-01', 2180000.00, NULL, 'Moving Average'),
(3, '2026-03-01', 2310000.00, NULL, 'Moving Average'),
(4, '2026-04-01', 2450000.00, NULL, 'Moving Average'),
(5, '2026-05-01', 2590000.00, NULL, 'Moving Average'),
(6, '2026-06-01', 2730000.00, NULL, 'Moving Average');



SELECT * FROM Revenue_Forecast;


-- 1.total revenue overtake by the company:
select 
sum(total_amount) as total_revenue
from sales;

-- 2.monthwise revenune:
select date_format(sale_date,"%y-%m") as month_wise ,
sum(total_amount) as salary_per_month
from sales 
group by date_format(sale_date,"%y-%m")
order by month_wise;

-- 3. product wise revenue:
select p.product_name,sum(s.quantity) as product_quantity,sum(s.total_amount) as total
from products p
inner join sales s 
on p.product_id=s.product_id
group by product_name
order by product_quantity asc;

-- 4.customer wise revenue:
select c.customer_name,sum(s.total_amount) as total_revenue
from Customers c
inner join Sales s on c.customer_id = s.customer_id
group by  c.customer_name
order by total_revenue desc;

-- 5. highest revenue product:
select p.product_name,sum(s.quantity) as total_products,sum(s.total_amount) as total_amount from products p
inner join sales s on p.product_id=s.product_id
group by product_name
order by  total_amount desc
limit 1;


-- 6.monthlu historical revenue:
select date_format(sale_date, '%Y-%m') as month,Sum(total_amount)as monthly_revenue
from Sales
group by date_format(sale_date, '%Y-%m')
order by month;

-- 7.Forecast month-wise predicted revenue:
select forecast_month, predicted_revenue
from Revenue_Forecast
order by forecast_month;

-- 8.Total predicted revenue(Future months-ku company evlo revenue expect pannudhu):
select sum(predicted_revenue) as total_predicted_revenue
from Revenue_Forecast;

-- 9.Highest predicted revenue month:
select forecast_month,predicted_revenue
from Revenue_Forecast
order by  predicted_revenue desc
limit 1;


