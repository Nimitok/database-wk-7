
-- Transform into 1NF
SELECT OrderID, CustomerName, 'Laptop' AS Product
FROM ProductDetail
WHERE Products LIKE '%Laptop%'

UNION ALL
SELECT OrderID, CustomerName, 'Mouse'
FROM ProductDetail
WHERE Products LIKE '%Mouse%'

UNION ALL
SELECT OrderID, CustomerName, 'Tablet'
FROM ProductDetail
WHERE Products LIKE '%Tablet%'

UNION ALL
SELECT OrderID, CustomerName, 'Keyboard'
FROM ProductDetail
WHERE Products LIKE '%Keyboard%'

UNION ALL
SELECT OrderID, CustomerName, 'Phone'
FROM ProductDetail
WHERE Products LIKE '%Phone%';


-- Table 1: Orders (no partial dependency)
CREATE TABLE Orders AS
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Table 2: OrderItems (full dependency on composite key)
CREATE TABLE OrderItems AS
SELECT OrderID, Product, Quantity
FROM OrderDetails;
