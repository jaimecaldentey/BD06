DELIMITER //
CREATE FUNCTION customer_summary(p_custNum INT) RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    DECLARE v_orders INT;
    DECLARE v_prods INT;
    SELECT COUNT(DISTINCT orderNumber) INTO v_orders FROM orders WHERE customerNumber = p_custNum;
    SELECT IFNULL(SUM(quantityOrdered), 0) INTO v_prods FROM orderdetails od JOIN orders o ON od.orderNumber = o.orderNumber WHERE o.customerNumber = p_custNum;
    IF v_orders = 0 THEN RETURN 'No orders or products';
    ELSE RETURN CONCAT(v_orders, ' order/s and ', CAST(v_prods AS UNSIGNED), ' product/s');
    END IF;
END //
DELIMITER ;