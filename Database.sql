CREATE TABLE Customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Active',
    PRIMARY KEY (customer_id)
);

CREATE TABLE Orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    order_date DATE,
    customer_id INT,
    product_name VARCHAR(100),
    quantity INT,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

SELECT
    C.first_name,
    C.last_name,
    O.order_id,
    O.product_name
FROM
    Customers AS C
INNER JOIN
    Orders AS O ON C.customer_id = O.customer_id;

INSERT INTO Customers (first_name, last_name, email)
VALUES
('Alice', 'Smith', 'alice.s@email.com'),
('Bob', 'Johnson', 'bob.j@email.com'),
('Charlie', 'Brown', 'charlie.b@email.com');

select * from Customers;
INSERT INTO Orders (order_date, customer_id, product_name, quantity)
VALUES
('2025-08-10', 1, 'Laptop', 1),
('2025-08-11', 1, 'Mouse', 2),
('2025-08-12', 2, 'Keyboard', 1),
('2025-08-13', 4, 'Monitor', 1); 

SELECT
    C.first_name,
    C.last_name,
    O.order_id,
    O.product_name
FROM
    Customers AS C
LEFT JOIN
    Orders AS O ON C.customer_id = O.customer_id;

SELECT
    C.first_name,
    C.last_name,
    O.order_id,
    O.product_name
FROM
    Customers AS C
RIGHT JOIN
    Orders AS O ON C.customer_id = O.customer_id;