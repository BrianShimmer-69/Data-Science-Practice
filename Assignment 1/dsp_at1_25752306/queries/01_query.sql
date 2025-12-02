select product_name,Unit_price
from products
where Unit_price between 20 and 50
and discontinued=0
order by Unit_price desc;