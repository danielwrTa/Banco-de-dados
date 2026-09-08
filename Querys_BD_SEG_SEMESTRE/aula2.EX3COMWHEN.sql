USE northwind;

Delimiter //
CREATE PROCEDURE sp_listEstoqueProdWHEN(varCodProd int)
BEGIN
	declare varQtdEstoque int;
    declare varMsg varchar(50);
    
    SELECT unitsInStock INTO varQtdEstoque FROM products P
    WHERE P.ProductID = varCodProd;
    CASE 
    WHEN varQtdEstoque >= 100 THEN
		SET varMsg = CONCAT("Estoque alto : QUANTIDADE ", varQtdEstoque);
	WHEN (varQtdEstoque <= 99 AND varQtdEstoque >= 11) THEN
			SET varMsg = CONCAT("Estoque OK : QUANTIDADE ", varQtdEstoque);
	ELSE 
		SET varMsg = CONCAT("Estoque BAIXO : QUANTIDADE ", varQtdEstoque);
	END CASE;
	SELECT varMsg;
END;
//

DROP PROCEDURE sp_listEstoqueProdWHEN;

CALL sp_listEstoqueProdWHEN(1);

CALL sp_listEstoqueProdWHEN();
