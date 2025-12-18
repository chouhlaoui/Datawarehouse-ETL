
CREATE DATABASE IF NOT EXISTS dw_sales;
USE dw_sales;

CREATE TABLE IF NOT EXISTS date_dim (
  month_id INT PRIMARY KEY,       
  year SMALLINT NOT NULL,
  month TINYINT NOT NULL,              
  UNIQUE KEY uq_year_month (year, month)
);


CREATE TABLE IF NOT EXISTS customer_dim (
  customer_id VARCHAR(50) PRIMARY KEY,
  contact_name VARCHAR(100) NOT NULL,
  phone VARCHAR(100),
  city VARCHAR(50),
  country VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS employee_dim (
  employee_id VARCHAR(50) PRIMARY KEY,       
  contact_name VARCHAR(100) NOT NULL,
  phone VARCHAR(100),
  jobtitle VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS product_dim (
  product_id VARCHAR(50) PRIMARY KEY,       
  product_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS fact_sales (
  month_id INT NOT NULL,
  customer_id VARCHAR(50) NOT NULL,
  product_id VARCHAR(50) NOT NULL,
  employee_id VARCHAR(50) NOT NULL,
  
  quantity INT NOT NULL,
  amount_eur DECIMAL(12,2) NOT NULL,        
  discount DECIMAL(12,2) DEFAULT 0.00,     
  
  dataSRC enum('northwind','classicmodels') NOT NULL,

  PRIMARY KEY (month_id, customer_id, product_id,employee_id),
  
  CONSTRAINT fk_fact_date     FOREIGN KEY (month_id)   REFERENCES date_dim(month_id),
  CONSTRAINT fk_fact_customer FOREIGN KEY (customer_id) REFERENCES customer_dim(customer_id),
  CONSTRAINT fk_fact_employee FOREIGN KEY (employee_id) REFERENCES employee_dim(employee_id),
  CONSTRAINT fk_fact_product  FOREIGN KEY (product_id)  REFERENCES product_dim(product_id)
 );
