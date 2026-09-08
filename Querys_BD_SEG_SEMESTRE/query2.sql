SELECT S.supplierID,
	S.companyname,
    S.address,
    P.productid,
    P.productname,
    P.unitprice
FROM SUPPLIERS S

inner join products P on
S.supplierID = P.supplierID