--
========================================================================================================
=======================
-- PROJET : GLOBAL RETAIL SOLUTIONS
-- ANALYSE DES VENTES AVEC MYSQL
-- Objectif : analyser les performances commerciales
========================================================================================================
======================
-- 1. CREATION ET SELECTION DE LA BASE DE DONNEES
CREATE DATABASE global_retail;
USE global_retail; 

-- 2. VERIFICATION ET EXPLORATION DES DONNEES

-- Afficher les 10 premières lignes
SELECT * FROM sales LIMIT 10;

-- Vérifier le nombre total de lignes
SELECT COUNT(*) AS total_lignes FROM sales; 

-- 3. CALCUL DU CHIFFRE D'AFFAIRES TOTAL
SELECT sum(Quantity * Unit_Price * (1 - Discount)) AS chiffre_affaires_total FROM sales;

-- 4. CHIFFRE D'AFFAIRES PAR PRODUIT
SELECT
	Product,
	sum(Quantity * Unit_Price * (1 - Discount)) 
		AS chiffre_affaires
FROM sales
GROUP BY Product
ORDER BY chiffre_affaires DESC;

-- 5. CHIFFRE D'AFFAIRES PAR REGION
SELECT
	Region,
	sum(Quantity * Unit_Price * (1 - Discount)) 
		AS chiffre_affaires
FROM sales
GROUP BY Region
ORDER BY chiffre_affaires DESC;

-- 6. EVOLUTION MENSUELLE DU CHIFFRE D'AFFAIREX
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
    
-- 7. TOP 10 DES CLIENTS
SELECT
	Customer_ID,
    sum(Quantity * Unit_Price * (1 - Discount))
		AS chiffre_affaires
FROM sales
Where Customer_ID <> 'Unknow'
GROUP BY Customer_ID
ORDER BY chiffre_affaires DESC 
LIMIT 10;

-- 8. CHIFFRE D'AFFAIRES PAR CATEGORIE
SELECT
	Product_Category,
    sum(Quantity * Unit_Price * (1 - Discount))
		AS chiffre_affaires
FROM sales
GROUP BY Product_Category
ORDER BY chiffre_affaires DESC;

