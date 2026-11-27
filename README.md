# Ecommerce-Dataset
Cleaning and analysing E-commerce dataset- SQL

The dataset is from Kaggle representing an E-commerce business with messy and uncleaned dataset of all the products purchased online.

1) Dataset Description
The dataset consist of 13 columns the Order_ID, Customer_ID, Product_Category, Order_Date, Product_Name, Quantity, Unit_Price_USD, Discount_Percentage, Payment_Method, Shipping_City, Country, Order_State, Customer_Rating. Some these columns needs to be cleaned and transformed such the following columns. The Order_Date column has inconsistent date-formats, the Quantity column has missing values and fields with -1, Discount_Percentage column has missing values as well, the Payment_Method column has inconsistent text formats as well as the Shipping and Country columns, the Customer_Rating column has missing values.

2) Data Cleaning Tool
SQL server management studio is the tool utilized to clean and transform the dataset that will be later used for analysis. All the missing values are filled with the Update and Set statement. The Order_Date column is corrected using the Covert Date format to standardize it correctly. The Country and Shipping_City column has missing values which you can not guess or find using the Average() or Mode() to fill in, the missing values must be filled with 'Unknown' field using the Coalesce statement. Then the missing Customer_Rating values is left empty for statistical purposes, filling the missing values with the average number or zero as results will be inflated when analysed. 
