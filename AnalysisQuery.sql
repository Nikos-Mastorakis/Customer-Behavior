--1. List of the Total Sales of each Color for every Season

WITH SeasonColorSales AS (
    SELECT 
        c.Season,
        i.Color,
        SUM(s.Price) AS TotalPrice 
    FROM [dbo].[Item] i
    INNER JOIN [dbo].[ShoppingBehavior] s 
        ON CAST(i.ItemID AS NVARCHAR(50)) = CAST(s.ItemID AS NVARCHAR(50))
    INNER JOIN [dbo].[CustomerPayID] c 
        ON CAST(c.CustomerPayID AS NVARCHAR(50)) = CAST(s.PayID AS NVARCHAR(50))
    GROUP BY c.Season, i.Color
)

SELECT * 
FROM SeasonColorSales
ORDER BY Season DESC, Color DESC
  
--2. List of Total Sales  per Age (grouped into decades)

 SELECT 
        SUM(CASE WHEN Age BETWEEN 18 AND 30 THEN Price ELSE 0 END) AS [18-30],
        SUM(CASE WHEN Age BETWEEN 30 AND 40 THEN Price ELSE 0 END) AS [30-40],
        SUM(CASE WHEN Age BETWEEN 40 AND 50 THEN Price ELSE 0 END) AS [40-50],
        SUM(CASE WHEN Age BETWEEN 50 AND 60 THEN Price ELSE 0 END) AS [50-60],
        SUM(CASE WHEN Age BETWEEN 60 AND 70 THEN Price ELSE 0 END) AS [60-70]
 FROM [dbo].[Customer] c
 INNER JOIN [dbo].[ShoppingBehavior] s ON c.[CustomerID]=s.[Customer_ID]

--3. List of Top 10 Item with Promo Codes
select TOP 10 
i.Item,Count(i.Item) AS PromotionCodesActivated
FROM [dbo].[Item] i
 INNER JOIN [dbo].[ShoppingBehavior] s ON i.[ItemID]=s.[ItemID] 
 WHERE Promo_Code_Used = 'Yes' 
 GROUP BY i.Item
 Order BY 'PromotionCodesActivated' DESC
 
--5. List of Top payment method per Age 

WITH CategorizedData AS (
    SELECT 
        cp.PaymentMethod,
        s.Price,
        CASE 
            WHEN c.Age BETWEEN 18 AND 30 THEN '[18-30]'
            WHEN c.Age > 30 AND c.Age <= 40 THEN '[30-40]'
            WHEN c.Age > 40 AND c.Age <= 50 THEN '[40-50]'
            WHEN c.Age > 50 AND c.Age <= 60 THEN '[50-60]'
            WHEN c.Age > 60 AND c.Age <= 70 THEN '[60-70]'
            ELSE 'Other'
        END AS AgeDecade
    FROM [dbo].[ShoppingBehavior] s
    INNER JOIN [dbo].[Customer] c ON c.[CustomerID] = s.[Customer_ID]
    INNER JOIN [dbo].[CustomerPayID] cp ON cp.[CustomerPayID] = s.[PayID]
)
SELECT 
    PaymentMethod, 
    AgeDecade, 
    SUM(Price) AS TotalSales
FROM CategorizedData
GROUP BY PaymentMethod, AgeDecade
ORDER BY TotalSales DESC