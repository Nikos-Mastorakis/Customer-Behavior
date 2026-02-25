select * from [CustomerBehavior]
select * from Customer
--create dimensional table Customer
create table Customer (
CustomerID smallint PRIMARY KEY ,
Age tinyint,
Gender NVARCHAR(50),
Location NVARCHAR(50),
)
--insert values from fact table
INSERT Customer (CustomerID,Age,Gender,Location)
select [Customer_ID],[Age],[Gender],[Location]
from [dbo].[ShoppingBehavior]

-- add Constraint Foreign key 
ALTER TABLE ShoppingBehavior
ADD CONSTRAINT FK_Customer
FOREIGN KEY (Customer_ID) 
REFERENCES Customer(CustomerID)
------------------------------------
--create dimensional table for Item
create table Item (
ID INT IDENTITY(1,1),
    -- Concatenates 'P' with the ID, padded with zeros to 5 places
    ItemID AS ('P' + RIGHT('0000' + CAST(ID AS NVARCHAR(5)), 5)) PERSISTED PRIMARY KEY ,
Item NVARCHAR(50)  ,
Color NVARCHAR(50),
Size NVARCHAR(50),
Category NVARCHAR(50))
--insert values from fact table to Item table
INSERT Item (Item,Color,Size,Category)
select [Item_Purchased],[Color],[Size],[Category]
from [dbo].[ShoppingBehavior]

-- add Column in Fact table  
ALTER TABLE ShoppingBehavior
 ADD  ItemID NVARCHAR (6)
 --Update Values in Fact table ItemID
 UPDATE ShoppingBehavior
 SET ItemID='P' + RIGHT('0000' + CAST(Customer_ID AS NVARCHAR(5)), 5)

--Add constraint key in fact table 
ALTER TABLE ShoppingBehavior
ADD CONSTRAINT FK_ItemID
FOREIGN KEY (ItemID) 
REFERENCES Item(ItemID)

-- creating a dimensional table for Customer Pay Behavior with composite key
create table CustomerPayID (
PayID INT IDENTITY(1,1),
CustomerPayID AS ('Q' + RIGHT('0000' + CAST(PayID AS NVARCHAR(5)), 5)) PERSISTED PRIMARY KEY ,
PurchaseFrequency VARCHAR(50),
PaymentMethod NVARCHAR(50),
PreviousPurchases TINYINT,
Season NVARCHAR(50)
)
--insert values from fact table to CustomerPayID
INSERT CustomerPayID (PurchaseFrequency,PaymentMethod,PreviousPurchases,Season)
select [Frequency_of_Purchases],[Payment_Method],[Previous_Purchases],[Season]
from [dbo].[ShoppingBehavior]


-- add Column in Fact table for PayID  
ALTER TABLE ShoppingBehavior
 ADD  PayID NVARCHAR (6)
 --insert PayId to fact table column with inner join function 
UPDATE t1
SET t1.PayID = t2.CustomerPayID
from ShoppingBehavior t1
INNER JOIN CustomerPayID t2 ON t1.Customer_ID=t2.PayID
--Add constraint key in fact table 
ALTER TABLE ShoppingBehavior
ADD CONSTRAINT FK_PayID
FOREIGN KEY (PayID) 
REFERENCES CustomerPayID(CustomerPayID)
