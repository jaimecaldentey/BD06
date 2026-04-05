DELIMITER //
CREATE PROCEDURE customers_sales_report(IN p_office_name VARCHAR(50), IN p_year_param INT, OUT p_report LONGTEXT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_line TEXT;
    DECLARE cur CURSOR FOR 
        SELECT CONCAT('Employee: ', e.firstName, ' ', e.lastName, 
                      ' ** Customer: ', c.customerName, 
                      ' ** Total Sales: ', FORMAT(SUM(od.quantityOrdered * od.priceEach), 2))
        FROM employees e
        JOIN offices o ON e.officeCode = o.officeCode
        JOIN customers c ON c.salesRepEmployeeNumber = e.employeeNumber
        JOIN orders ord ON ord.customerNumber = c.customerNumber
        JOIN orderdetails od ON od.orderNumber = ord.orderNumber
        WHERE o.city = p_office_name AND YEAR(ord.orderDate) = p_year_param
        GROUP BY e.employeeNumber, c.customerNumber;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    SET p_report = '';
    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_line;
        IF done THEN LEAVE read_loop; END IF;
        SET p_report = CONCAT(p_report, v_line, '\n');
    END LOOP;
    CLOSE cur;

    IF p_report = '' THEN
        SET p_report = CONCAT('No sales data available for office "', p_office_name, '" in year ', p_year_param);
    END IF;
END //
DELIMITER ;