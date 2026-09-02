USE northwind;

Delimiter //
CREATE PROCEDURE sp_listEstoqueProd(varCodProd int)
BEGIN
	declare varQtdEstoque int;
    declare varMsg varchar(50);
    
    SELECT unitsInStock INTO varQtdEstoque FROM products P
    WHERE P.ProductID = varCodProd;
    
    IF (varQtdEstoque >= 100 OR varQtdEstoque IS NULL) THEN
		SET varMsg = CONCAT("Estoque alto : QUANTIDADE ", varQtdEstoque);
	ELSE 
		IF (varQtdEstoque <= 99 AND varQtdEstoque >= 11) THEN
			SET varMsg = CONCAT("Estoque OK : QUANTIDADE ", varQtdEstoque);
		ELSE 
			SET varMsg = CONCAT("Estoque BAIXO : QUANTIDADE ", varQtdEstoque);
			END IF;
		END IF;
	SELECT varMsg;
END;
//

DROP PROCEDURE sp_listEstoqueProd;

CALL sp_listEstoqueProd(75);

CALL sp_listProdMultParam();

