DELIMITER $$

CREATE TRIGGER trg_venda_financeiro
AFTER INSERT ON venda
FOR EACH ROW
BEGIN
    INSERT INTO financeiro (tipo, origem, valor, id_vendaFK)
    VALUES ('entrada', 'venda', NEW.valor_total, NEW.id_vendaPK);
END$$

DELIMITER ;
