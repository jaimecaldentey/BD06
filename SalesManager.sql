DELIMITER //
CREATE TRIGGER before_insert_sales_manager 
BEFORE INSERT ON employees 
FOR EACH ROW 
BEGIN
    IF NEW.jobTitle = 'Sales Manager' THEN
        IF (SELECT COUNT(*) FROM employees WHERE officeCode = NEW.officeCode AND jobTitle = 'Sales Manager') > 0 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only one Sales Manager is allowed per office';
        END IF;
    END IF;
END //
DELIMITER ;