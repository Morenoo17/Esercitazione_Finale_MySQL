USE esercitazionefinale;
#es 4.1
SELECT categoryID, 
COUNT(*) 
FROM Category
GROUP BY categoryID
HAVING COUNT(*) > 1;

SELECT productID, 
COUNT(*)
FROM Product
GROUP BY productID
HAVING COUNT(*) > 1;

SELECT regionID, 
COUNT(*)
FROM Region
GROUP BY regionID
HAVING COUNT(*) > 1;

SELECT stateID, 
COUNT(*)
FROM State
GROUP BY stateID
HAVING COUNT(*) > 1;

SELECT salesID, 
COUNT(*)
FROM Sales
GROUP BY salesID
HAVING COUNT(*) > 1;
#es 4.2
SELECT 
sales.salesOrderNumber,
sales.salesDate,
prod.productName,
cat.categoryName,
state.stateName,
reg.regionName,
DATEDIFF('2024-12-31', sales.salesDate) > 180 AS Over180Days
FROM Sales AS sales
JOIN Product AS prod 
ON sales.productID = prod.productID
JOIN Category AS cat 
ON prod.categoryID = cat.categoryID
JOIN State AS state 
ON sales.stateID = state.stateID
JOIN Region AS reg 
ON state.regionID = reg.regionID;
#es 4.3
SELECT 
sales.productID,
SUM(sales.quantity) AS QuantitàTOT
FROM Sales AS sales
GROUP BY sales.productID
HAVING SUM(sales.quantity) >
(
SELECT 
AVG(quantity)
FROM Sales
WHERE YEAR(salesDate) =
    (
	SELECT MAX(YEAR(salesDate))
	FROM Sales
    )
);
#es 4.4
SELECT 
prod.productID,
YEAR(sales.salesDate) AS Anno,
SUM(sales.quantity * sales.unitPrice) AS FatturatoTotale
FROM Product AS prod
JOIN Sales AS sales
ON prod.productID = sales.productID
GROUP BY 
prod.productID,
YEAR(sales.salesDate);
#es 4.5
SELECT 
state.stateName,
YEAR(sales.salesDate) AS Anno,
SUM(sales.quantity * sales.unitPrice) AS FatturatoTotale
FROM Sales AS sales
JOIN State AS state
ON sales.stateID = state.stateID
GROUP BY 
state.stateName,
YEAR(sales.salesDate)
ORDER BY 
Anno,
FatturatoTotale DESC;
#es 4.6
SELECT 
cat.categoryName,
SUM(sales.quantity) AS TotaleVenduto
FROM Sales AS sales
JOIN Product prod 
ON sales.productID = prod.productID
JOIN Category cat 
ON prod.categoryID = cat.categoryID
GROUP BY cat.categoryName
ORDER BY TotaleVenduto DESC
LIMIT 1;
#es 4.7
SELECT 
productID,
productName
FROM Product
WHERE productID NOT IN
(
SELECT productID
FROM Sales
);
#es 4.8
CREATE VIEW MyProducts AS
SELECT 
prod.productID,
prod.productName,
cat.categoryName
FROM Product prod
JOIN Category cat
ON prod.categoryID = cat.categoryID;
#es 4.9
CREATE VIEW MyGeography AS
SELECT 
state.stateID,
state.stateName,
reg.regionName
FROM State state
JOIN Region reg
ON state.regionID = reg.regionID;