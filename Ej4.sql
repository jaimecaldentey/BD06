DELIMITER //
CREATE PROCEDURE delete_employee(IN p_empNum INT)
BEGIN
    DECLARE v_supervisor INT;
    IF (SELECT COUNT(*) FROM employees WHERE employeeNumber = p_empNum) = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El empleado no existe';
    END IF;
    SELECT reportsTo INTO v_supervisor FROM employees WHERE employeeNumber = p_empNum;
    IF v_supervisor IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El empleado es el Presidente y no puede ser borrado';
    ELSE
        UPDATE customers SET salesRepEmployeeNumber = v_supervisor WHERE salesRepEmployeeNumber = p_empNum;
        UPDATE employees SET reportsTo = v_supervisor WHERE reportsTo = p_empNum;
        DELETE FROM employees WHERE employeeNumber = p_empNum;
    END IF;
END //
DELIMITER ;