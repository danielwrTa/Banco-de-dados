USE northwind


Delimiter //
CREATE PROCEDURE sp_listaprod()
BEGIN
	SELECT* FROM products ;
END;
//

DROP PROCEDURE sp_listaprod;

CALL sp_listaprod;

Delimiter //
CREATE PROCEDURE sp_listProdParam(varCodProd int)
BEGIN
	IF varCodProd IS NULL THEN
	SELECT * FROM products;
    ELSE
		SELECT * FROM products p
    WHERE P.ProductID = varCodProd;
    END IF;
END;
//

DROP PROCEDURE sp_listProdParam;

CALL sp_listProdParam(2);

CALL sp_listProdParam(NULL);






