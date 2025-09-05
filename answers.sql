SELECT
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode
FROM
    employees e
    INNER JOIN
    offices o ON e.officeCode = o.officeCode;

-- Question 2: Retrieve product details even if some products don't have a matching product line
SELECT
    p.productName,
    p.productVendor,
    p.productLine
FROM
    products p
    LEFT JOIN
    productlines pl ON p.productLine = pl.productLine;

-- Question 3: Retrieve the first 10 orders with customer info (if available)
SELECT
    o.orderDate,
    o.shippedDate,
    o.status,
    o.customerNumber
FROM
    customers c
    RIGHT JOIN
    orders o ON c.customerNumber = o.customerNumber
ORDER BY 
    o.orderDate ASC
LIMIT 10;
