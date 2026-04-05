DELIMITER //
CREATE TRIGGER check_stock_before_order
BEFORE INSERT ON orderdetails
FOR EACH ROW
BEGIN
    DECLARE current_stock INT;
    SELECT quantityInStock INTO current_stock FROM products WHERE productCode = NEW.productCode;
    
    IF current_stock = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: The product must be in stock to place an order';
    ELSEIF NEW.quantityOrdered > current_stock THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: Insufficient stock to fulfill the order';
    END IF;
END //
DELIMITER ;