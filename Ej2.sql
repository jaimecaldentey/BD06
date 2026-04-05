DELIMITER //
CREATE TRIGGER check_active_orders
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    DECLARE active_count INT;
    SELECT COUNT(*) INTO active_count FROM orders 
    WHERE customerNumber = NEW.customerNumber 
    AND status IN ('In Process', 'On Hold', 'Shipped');
    
    IF active_count >= 3 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A customer cannot have more than 3 active orders';
    END IF;
END //
DELIMITER ;