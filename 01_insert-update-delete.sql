-- add new supplyer

insert into 
	suppliers (companyname)
	values("Gabe supply co.");

-- add a new product provided by that supplier 

insert into 
	products (productname, supplierid, unitprice)
	values("supply box", 30, 25.0);

-- List all products and their suppliers.

select 
	ProductID, 
    ProductName,
    CompanyName as supplier
from 
	products p
	join suppliers s on s.SupplierID = p.SupplierID
    order by
		ProductID
        
-- Raise the price of your new product by 15%.
update products
set unitprice = 28.75
where productid = 78;

-- List the products and prices of all products from that supplier.

select 
	ProductName,
    unitprice
from products p
	join suppliers s on s.SupplierID = p.SupplierID
where 
	p.SupplierID = 30;
	
-- Delete the new product. 

delete from products
where 
productid = 78;

-- Delete the new supplier.  

delete from suppliers
where 
SupplierID = 30;

-- ReList all products.
-- List all suppliers.

select 
	ProductID, 
    ProductName,
    CompanyName as supplier
from 
	products p
	join suppliers s on s.SupplierID = p.SupplierID
    order by
		ProductID; 