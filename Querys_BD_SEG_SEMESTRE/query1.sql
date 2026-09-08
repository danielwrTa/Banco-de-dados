SELECT c.CustomerID,
 c.CompanyName,
 c.ContactName,
 c.address,
 o.orderid,
 o.orderdate,
 o.shipvia
 FROM customers c
inner join orders o on
c.CustomerID = o.CustomerID