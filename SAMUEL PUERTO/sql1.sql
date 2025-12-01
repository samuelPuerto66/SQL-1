CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL,
order_date DATE,
FOREIGN KEY (customer_id)
REFERENCES customers(id)
ON DELETE RESTRICT
ON UPDATE CASCADE
);

id INT PRIMARY KEY AUTO_INCREMENT
INSERT INTO users (name) VALUES ('Ana');
SELECT LAST_INSERT_ID();

SELECT name, salary
FROM employees
WHERE salary > (
SELECT AVG(salary)
FROM employees
);


SELECT name FROM customers
WHERE id IN (
SELECT customer_id
FROM orders
WHERE total > 1000
);

SELECT name FROM customers c
WHERE EXISTS (
SELECT 1 FROM orders o
WHERE o.customer_id = c.id
AND o.total > 1000
);

SELECT name, 'Customer' as type FROM customers
UNION
SELECT name, 'Employee' as type FROM employees
ORDER BY name;


--CREAR UNA VISTA 
CREATE VIEW high_value_customers AS
SELECT c.name, c.email, SUM(o.total) as lifetime_value
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
HAVING lifetime_value > 5000;


--FUNCION IFF IMPLEMENTAN LOGICA
SELECT name,
IF(salary > 50000,
'High',
'Normal') as level
FROM employees;


--FUNCION EXPRESION CASE 
SELECT name,
CASE
WHEN salary > 70000 THEN 'Senior'
WHEN salary > 50000 THEN 'Mid'
ELSE 'Junior'
END as level
FROM employees;


--VARIABLES DE USUARIO
SET @total = 0;
SELECT @total := @total + price as running_total, product
FROM orders
ORDER BY order_date;


--AUTOMATIZACION DE TRIGGER
CREATE TRIGGER update_inventory
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
UPDATE products
SET stock = stock - NEW.quantity
WHERE id = NEW.product_id;
END;

--procedimientos almacenados

CREATE PROCEDURE GetCustomerOrders(IN
customer_id INT)
BEGIN
SELECT * FROM orders
WHERE customer_id = customer_id;
END //

DELIMITER ;
CALL GetCustomerOrders(42);