CREATE USER 'powerbi'@'192.168.3.136'
IDENTIFIED BY 'Rachana@123';

GRANT SELECT ON Pizza_Sales.pizza_sales
TO 'powerbi'@'192.168.3.136';