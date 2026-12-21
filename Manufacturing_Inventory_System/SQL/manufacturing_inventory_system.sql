CREATE DATABASE manufacturing_db;

USE manufacturing_db;

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    contact VARCHAR(15),
    location VARCHAR(100)
);

INSERT INTO suppliers (supplier_name, contact, location)
VALUES
('Tata Steel Suppliers', '9876543210', 'Kolkata'),
('ABC Industrial Supply', '9876543211', 'Mumbai'),
('Global Metals Ltd', '9876543212', 'Delhi'),
('Prime Electricals', '9876543213', 'Pune'),
('National Raw Materials', '9876543214', 'Chennai'),
('Shree Industrial Traders', '9876543215', 'Ahmedabad'),
('Eastern Chemical Supply', '9876543216', 'Kolkata'),
('Modern Engineering Supplies', '9876543217', 'Bengaluru'),
('United Hardware Solutions', '9876543218', 'Hyderabad'),
('Reliable Industrial Products', '9876543219', 'Jaipur');

SELECT * FROM suppliers;

CREATE TABLE manufacturers (
    manufacturer_id INT PRIMARY KEY AUTO_INCREMENT,
    manufacturer_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    contact VARCHAR(15)
);

INSERT INTO manufacturers
(manufacturer_name, location, contact)
VALUES
('Tata Manufacturing', 'Jamshedpur', '9811000001'),
('Bharat Engineering Works', 'Kolkata', '9811000002'),
('Hindustan Industrial Ltd', 'Mumbai', '9811000003'),
('Global Machinery Works', 'Pune', '9811000004'),
('Eastern Manufacturing Co', 'Kolkata', '9811000005'),
('Prime Auto Components', 'Chennai', '9811000006'),
('National Electrical Works', 'Delhi', '9811000007'),
('Modern Industrial Products', 'Bengaluru', '9811000008'),
('Reliable Metal Industries', 'Ahmedabad', '9811000009'),
('United Manufacturing Ltd', 'Hyderabad', '9811000010');

SELECT * FROM manufacturers;

CREATE TABLE materials (
    material_id INT PRIMARY KEY AUTO_INCREMENT,
    material_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    quantity INT NOT NULL,
    minimum_stock INT NOT NULL,
    price DECIMAL(10,2),
    supplier_id INT,
    manufacturer_id INT,

    CONSTRAINT fk_material_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    CONSTRAINT fk_material_manufacturer
        FOREIGN KEY (manufacturer_id)
        REFERENCES manufacturers(manufacturer_id)
);

SELECT supplier_id, supplier_name FROM suppliers;
SELECT manufacturer_id, manufacturer_name FROM manufacturers;

INSERT INTO materials
(material_name, category, quantity, minimum_stock, price, supplier_id, manufacturer_id)
VALUES
-- Raw Materials
('Steel', 'Raw Material', 100, 20, 500, 1, 1),
('Plastic', 'Raw Material', 15, 30, 100, 2, 2),
('Copper', 'Electrical', 50, 10, 750, 3, 7),
('Aluminium', 'Raw Material', 8, 15, 300, 10, 9),
('Rubber', 'Raw Material', 80, 20, 150, 5, 5),
('Iron Rod', 'Raw Material', 120, 30, 450, 1, 1),
('Brass Sheet', 'Raw Material', 45, 15, 650, 3, 9),
('Glass Fiber', 'Raw Material', 25, 10, 400, 5, 5),
('PVC Pipe', 'Raw Material', 60, 20, 180, 2, 2),
('Carbon Steel', 'Raw Material', 12, 25, 550, 10, 1),

-- Electrical
('Electric Motor', 'Electrical', 35, 10, 2500, 4, 7),
('Copper Wire', 'Electrical', 18, 25, 900, 3, 7),
('LED Bulb', 'Electrical', 150, 40, 80, 4, 6),
('Switch Board', 'Electrical', 40, 15, 220, 4, 7),
('Fuse', 'Electrical', 10, 20, 50, 10, 7),
('Circuit Breaker', 'Electrical', 55, 15, 450, 4, 6),
('Battery', 'Electrical', 30, 10, 1200, 10, 6),
('Power Cable', 'Electrical', 90, 25, 350, 4, 7),
('Transformer', 'Electrical', 5, 8, 8500, 10, 7),
('Capacitor', 'Electrical', 70, 20, 120, 4, 6),

-- Mechanical
('Bearing', 'Mechanical', 65, 20, 300, 9, 4),
('Gear Wheel', 'Mechanical', 22, 10, 750, 8, 4),
('Shaft', 'Mechanical', 40, 15, 600, 9, 3),
('Bolt', 'Mechanical', 200, 50, 10, 8, 4),
('Nut', 'Mechanical', 250, 60, 5, 8, 3),
('Washer', 'Mechanical', 180, 40, 3, 9, 4),
('Hydraulic Pump', 'Mechanical', 8, 10, 4500, 10, 3),
('Valve', 'Mechanical', 32, 12, 850, 9, 4),
('Spring', 'Mechanical', 95, 25, 45, 8, 3),
('Piston', 'Mechanical', 14, 20, 950, 9, 4),

-- Chemical
('Lubricant Oil', 'Chemical', 60, 20, 250, 7, 5),
('Industrial Paint', 'Chemical', 28, 15, 500, 7, 5),
('Adhesive', 'Chemical', 12, 20, 180, 7, 10),
('Cleaning Solvent', 'Chemical', 75, 20, 300, 7, 10),
('Coolant', 'Chemical', 40, 15, 220, 10, 5),
('Welding Gas', 'Chemical', 9, 12, 900, 7, 10),
('Grease', 'Chemical', 55, 20, 150, 10, 5),
('Resin', 'Chemical', 20, 15, 650, 7, 10),
('Hardener', 'Chemical', 7, 10, 350, 10, 5),
('Industrial Cleaner', 'Chemical', 48, 15, 190, 7, 10),

-- Safety Equipment
('Safety Helmet', 'Safety Equipment', 45, 15, 350, 6, 8),
('Safety Gloves', 'Safety Equipment', 120, 30, 80, 6, 8),
('Safety Shoes', 'Safety Equipment', 18, 20, 900, 6, 8),
('Face Shield', 'Safety Equipment', 25, 10, 250, 10, 8),
('Ear Protection', 'Safety Equipment', 60, 20, 120, 6, 8),
('Fire Extinguisher', 'Safety Equipment', 8, 10, 1800, 10, 8),
('Safety Jacket', 'Safety Equipment', 35, 15, 450, 6, 8),
('First Aid Kit', 'Safety Equipment', 14, 10, 550, 10, 8),
('Protective Goggles', 'Safety Equipment', 90, 25, 100, 6, 8),
('Respirator Mask', 'Safety Equipment', 16, 20, 300, 10, 8);

SELECT COUNT(*) AS total_materials FROM materials;

SELECT
    m.material_id,
    m.material_name,
    s.supplier_name,
    mf.manufacturer_name
FROM materials m
JOIN suppliers s
    ON m.supplier_id = s.supplier_id
JOIN manufacturers mf
    ON m.manufacturer_id = mf.manufacturer_id;
    
CREATE TABLE stock_transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    material_id INT NOT NULL,
    transaction_type ENUM('IN', 'OUT') NOT NULL,
    quantity INT NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_material
        FOREIGN KEY (material_id)
        REFERENCES materials(material_id)
);

INSERT INTO stock_transactions
(material_id, transaction_type, quantity)
SELECT
    material_id,
    'IN',
    quantity
FROM materials;

SELECT COUNT(*) AS total_transactions
FROM stock_transactions;

SELECT * FROM stock_transactions;

INSERT INTO stock_transactions
(material_id, transaction_type, quantity)
VALUES
(1, 'IN', 50),
(2, 'OUT', 5),
(3, 'IN', 20),
(4, 'OUT', 3),
(5, 'IN', 30),
(6, 'OUT', 10),
(11, 'IN', 15),
(12, 'OUT', 8),
(21, 'IN', 25),
(31, 'OUT', 10),
(41, 'IN', 20),
(45, 'OUT', 2);

SELECT *
FROM stock_transactions
WHERE transaction_id BETWEEN 64 AND 75;

DELETE FROM stock_transactions
WHERE transaction_id BETWEEN 64 AND 75;
#low-stock report
SELECT
    material_id,
    material_name,
    quantity,
    minimum_stock,
    (minimum_stock - quantity) AS shortage
FROM materials
WHERE quantity < minimum_stock
ORDER BY shortage DESC;

#total inventory values

SELECT
    SUM(quantity * price) AS total_inventory_value
FROM materials;

#Category-wise Inventory Report
SELECT
    category,
    COUNT(*) AS total_materials,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_value
FROM materials
GROUP BY category
ORDER BY total_value DESC;

#Supplier-wise Inventory Report

SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(m.material_id) AS total_materials,
    SUM(m.quantity) AS total_quantity,
    SUM(m.quantity * m.price) AS total_value
FROM suppliers s
JOIN materials m
    ON s.supplier_id = m.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY total_value DESC;

#Stock Movement Report
SELECT
    m.material_id,
    m.material_name,
    SUM(CASE
        WHEN st.transaction_type = 'IN'
        THEN st.quantity ELSE 0
    END) AS total_stock_in,
    SUM(CASE
        WHEN st.transaction_type = 'OUT'
        THEN st.quantity ELSE 0
    END) AS total_stock_out
FROM materials m
JOIN stock_transactions st
    ON m.material_id = st.material_id
GROUP BY m.material_id, m.material_name
ORDER BY m.material_id;

#material stock view 

CREATE VIEW material_stock_view AS
SELECT
    material_id,
    material_name,
    category,
    quantity,
    minimum_stock,
    price
FROM materials;

select * from material_stock_view;

#low stock view 

CREATE VIEW low_stock_view AS
SELECT
    material_id,
    material_name,
    quantity,
    minimum_stock,
    (minimum_stock - quantity) AS shortage
FROM materials
WHERE quantity < minimum_stock;

select * from low_stock_view;

#Supplier-wise Inventory View

CREATE VIEW supplier_inventory_view AS
SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(m.material_id) AS total_materials,
    SUM(m.quantity) AS total_quantity,
    SUM(m.quantity * m.price) AS total_value
FROM suppliers s
JOIN materials m
    ON s.supplier_id = m.supplier_id
GROUP BY s.supplier_id, s.supplier_name;

select * from supplier_inventory_view;

#get material by id procedure
DELIMITER //

CREATE PROCEDURE GetMaterialByID(IN p_material_id INT)
BEGIN
    SELECT *
    FROM materials
    WHERE material_id = p_material_id;
END //

DELIMITER ;

CALL GetMaterialByID(1);

#Low Stock Stored Procedure
DELIMITER //

CREATE PROCEDURE GetLowStockMaterials()
BEGIN
    SELECT
        material_id,
        material_name,
        quantity,
        minimum_stock,
        (minimum_stock - quantity) AS shortage
    FROM materials
    WHERE quantity < minimum_stock
    ORDER BY shortage DESC;
END //

DELIMITER ;

CALL GetLowStockMaterials();

#add stock procedure

DELIMITER //

CREATE PROCEDURE AddStock(
    IN p_material_id INT,
    IN p_quantity INT
)
BEGIN
    INSERT INTO stock_transactions
    (material_id, transaction_type, quantity)
    VALUES
    (p_material_id, 'IN', p_quantity);

    UPDATE materials
    SET quantity = quantity + p_quantity
    WHERE material_id = p_material_id;
END //

DELIMITER ;

CALL AddStock(1, 25);

SELECT *
FROM material_stock_view
WHERE material_id = 1;

SELECT * FROM stock_transactions;

SELECT
    transaction_id,
    material_id,
    transaction_type,
    quantity,
    transaction_date
FROM stock_transactions
WHERE material_id = 1
ORDER BY transaction_id DESC
LIMIT 5;

DELETE FROM stock_transactions
WHERE transaction_id = 77;

UPDATE materials
SET quantity = quantity - 25
WHERE material_id = 1;

#remove stock stored procedure

DELIMITER //

CREATE PROCEDURE RemoveStock(
    IN p_material_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';

    ELSEIF NOT EXISTS (
        SELECT 1
        FROM materials
        WHERE material_id = p_material_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Material ID does not exist';

    ELSEIF (
        SELECT quantity
        FROM materials
        WHERE material_id = p_material_id
    ) < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';

    ELSE
        INSERT INTO stock_transactions
        (material_id, transaction_type, quantity)
        VALUES
        (p_material_id, 'OUT', p_quantity);

        UPDATE materials
        SET quantity = quantity - p_quantity
        WHERE material_id = p_material_id;
    END IF;
END //

DELIMITER ;

CALL RemoveStock(1, 5);

SELECT *
FROM stock_transactions
WHERE material_id = 1
ORDER BY transaction_id DESC;

CALL RemoveStock(1, 999999);
CALL RemoveStock(1, -10);
CALL RemoveStock(999, 5);


CREATE VIEW stock_balance_view AS
SELECT
    m.material_id,
    m.material_name,
    m.quantity AS current_quantity,
    COALESCE(SUM(
        CASE WHEN st.transaction_type = 'IN'
        THEN st.quantity ELSE 0 END
    ), 0) AS total_stock_in,
    COALESCE(SUM(
        CASE WHEN st.transaction_type = 'OUT'
        THEN st.quantity ELSE 0 END
    ), 0) AS total_stock_out
FROM materials m
LEFT JOIN stock_transactions st
    ON m.material_id = st.material_id
GROUP BY
    m.material_id,
    m.material_name,
    m.quantity;

SELECT * FROM stock_balance_view;

SELECT COUNT(*) AS total_materials
FROM stock_balance_view;

SHOW PROCEDURE STATUS
WHERE Db = 'manufacturing_db';

SHOW CREATE PROCEDURE AddStock;

SELECT ROUTINE_DEFINITION
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'manufacturing_db'
AND ROUTINE_NAME = 'AddStock';

SELECT ROUTINE_DEFINITION
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'manufacturing_db'
AND ROUTINE_NAME = 'RemoveStock';

SELECT ROUTINE_DEFINITION
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'manufacturing_db'
AND ROUTINE_NAME = 'GetLowStockMaterials';

SELECT ROUTINE_DEFINITION
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'manufacturing_db'
AND ROUTINE_NAME = 'GetMaterialByID';

DROP PROCEDURE AddStock;

DELIMITER //

CREATE PROCEDURE AddStock(
    IN p_material_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';

    ELSEIF NOT EXISTS (
        SELECT 1
        FROM materials
        WHERE material_id = p_material_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Material ID does not exist';

    ELSE
        INSERT INTO stock_transactions
        (material_id, transaction_type, quantity)
        VALUES
        (p_material_id, 'IN', p_quantity);

        UPDATE materials
        SET quantity = quantity + p_quantity
        WHERE material_id = p_material_id;
    END IF;
END //

DELIMITER ;

CALL AddStock(999, 10);
CALL AddStock(1, -10);

SELECT material_id, material_name, quantity
FROM materials
WHERE material_id = 1;

CALL AddStock(1, 10);

DROP PROCEDURE RemoveStock;

DELIMITER //

CREATE PROCEDURE RemoveStock(
    IN p_material_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_current_quantity INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';

    ELSE
        START TRANSACTION;

        SELECT quantity
        INTO v_current_quantity
        FROM materials
        WHERE material_id = p_material_id
        FOR UPDATE;

        IF v_current_quantity IS NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Material ID does not exist';

        ELSEIF v_current_quantity < p_quantity THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient stock available';

        ELSE
            INSERT INTO stock_transactions
            (material_id, transaction_type, quantity)
            VALUES
            (p_material_id, 'OUT', p_quantity);

            UPDATE materials
            SET quantity = quantity - p_quantity
            WHERE material_id = p_material_id;
        END IF;

        COMMIT;
    END IF;
END //

DELIMITER ;

CALL RemoveStock(999, 5);
CALL RemoveStock(1, 999999);
CALL RemoveStock(1, -10);
CALL RemoveStock(1, 5);

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'manufacturing_db'
AND REFERENCED_TABLE_NAME IS NOT NULL;

SELECT 'suppliers' AS table_name, COUNT(*) AS total FROM suppliers
UNION ALL
SELECT 'manufacturers', COUNT(*) FROM manufacturers
UNION ALL
SELECT 'materials', COUNT(*) FROM materials
UNION ALL
SELECT 'stock_transactions', COUNT(*) FROM stock_transactions;

SHOW VARIABLES LIKE 'port';

SHOW VARIABLES LIKE 'hostname';

SELECT CURRENT_USER();