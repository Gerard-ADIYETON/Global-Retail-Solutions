CREATE DATABASE global_retail;
USE global_retail; 

SELECT * FROM sales LIMIT 10;
SELECT COUNT(*) FROM sales; 

SELECT COUNT(*) AS total_lignes FROM sales; 

SELECT sum(Quantity * Unit_Price * (1 - Discount)) AS chiffre_affaires_total FROM sales;

SELECT
	Product,
	sum(Quantity * Unit_Price * (1 - Discount)) 
		AS chiffre_affaires
FROM sales
GROUP BY Product
ORDER BY chiffre_affaires DESC;

SELECT
	Region,
	sum(Quantity * Unit_Price * (1 - Discount)) 
		AS chiffre_affaires
FROM sales
GROUP BY Region
ORDER BY chiffre_affaires DESC;

SELECT
	YEAR(Order_Date) AS Annee,
    MONTH(Order_Date) AS Numero_Mois,
    MONTHNAME(Order_Date) AS Mois,
    sum(Quantity * Unit_Price * (1 - Discount))
		AS chiffre_affaires
FROM sales
GROUP BY 
	YEAR(Order_Date),
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY
	Annee,
    Numero_Mois;
    
SELECT
	Customer_ID,
    sum(Quantity * Unit_Price * (1 - Discount))
		AS chiffre_affaires
FROM sales
Where Customer_ID <> 'Unknow'
GROUP BY Customer_ID
ORDER BY chiffre_affaires DESC 
LIMIT 10;

SELECT
	Product_Category,
    sum(Quantity * Unit_Price * (1 - Discount))
		AS chiffre_affaires
FROM sales
GROUP BY Product_Category
ORDER BY chiffre_affaires DESC;

