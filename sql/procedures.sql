DELIMITER $$

CREATE PROCEDURE sp_total_cliente (IN id INT)
BEGIN
    SELECT SUM(valor_total) 
    FROM venda
    WHERE id_clienteFK = id;
END$$

DELIMITER ;
