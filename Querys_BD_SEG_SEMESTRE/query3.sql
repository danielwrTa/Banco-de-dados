SELECT S.supplierID,
	S.companyname,
    S.address,
    P.productid,
    P.productname,
    P.unitprice,
    c.categoryid,
    c.CategoryName
FROM SUPPLIERS S

inner join products P on
S.supplierID = P.supplierID
inner join categories c on
c.categoryid = P.categoryid