/****** Script for SelectTopNRows command from SSMS  ******/
Select * from dbo.ecommerce_retail_transactions
SELECT Order_Date, Convert(Date,Order_Date) FROM dbo.ecommerce_retail_transactions

---Standardize date_formate
Alter table dbo.ecommerce_retail_transactions
Add New_Order_Date Date;

Update dbo.ecommerce_retail_transactions
Set New_Order_Date = Convert(Date,Order_Date)

select * from dbo.ecommerce_retail_transactions
where Shipping_City is null

--Removing Duplicates
WITH RowNumCTE AS(
Select *, 
row_number() Over (
partition by Customer_ID,New_Order_Date,Product_Name, Shipping_City
Order by Order_ID
) row_num
from dbo.ecommerce_retail_transactions
)

Select * From RowNumCTE
where row_num > 1
order by Product_Name

---Delete unused columns
Alter table dbo.ecommerce_retail_transactions
Drop column Order_Date

---Fix inconsistent text
Update dbo.ecommerce_retail_transactions
Set Country = upper(left(TRIM(Country),1)) + Lower(substring(TRIM(Country),2, Len(TRIM(Country))));

Update dbo.ecommerce_retail_transactions
Set Payment_Method = 'UPI'
where Payment_Method in ('upi', 'U.P.I') 

Update dbo.ecommerce_retail_transactions
Set Payment_Method= 'Cash on Delivery'
where Payment_Method = 'COD' 

Update dbo.ecommerce_retail_transactions
Set Payment_Method = 'Net Banking'
Where Payment_Method in ('NetBanking')

Update dbo.ecommerce_retail_transactions
Set Payment_Method = 'Credit Card'
Where Payment_Method ='Credit_Card'

Update dbo.ecommerce_retail_transactions
SET Payment_Method = Upper(LEFT(TRIM(Payment_Method), 1)) 
+ LOWER(SUBSTRING(TRIM(Payment_Method), 2, 
LEN(TRIM (Payment_Method)))) 

---Clean discount column null values

Update dbo.ecommerce_retail_transactions
Set Discount_Percent = 0
Where Discount_Percent is null

Update dbo.ecommerce_retail_transactions
Set Quantity = 1
where Quantity = 0

--Clean to United Kingdom 
Update dbo.ecommerce_retail_transactions
Set Country = 'United Kingdom'
Where Country IN ('U.K.', 'uk', 'UK')

--Clean to United Arab Emirates\
Update dbo.ecommerce_retail_transactions
Set Country = 'United Arab Emirates'
Where Country IN ('U.A.E', 'uae', 'UAE')

Update dbo.ecommerce_retail_transactions
Set Country = 'Canada'
Where Country = 'CA'

Update dbo.ecommerce_retail_transactions
Set Country = 'India'
Where Country in('IN','india')

Update dbo.ecommerce_retail_transactions
Set Country = 'United States'
Where Country in ('US','United State')

Update dbo.ecommerce_retail_transactions
Set Country = 'Germany'
Where Country IN('DE', 'germany')

Update dbo.ecommerce_retail_transactions
Set Country = 'Australia'
Where Country = 'AU'

--Filling missing Shipping_City values
Update dbo.ecommerce_retail_transactions
Set Shipping_City = COALESCE(Shipping_City, 'Unknown')
where Shipping_City is null



