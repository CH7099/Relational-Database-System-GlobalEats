-- 1.
create view TopCustomers as
select CustomerID, count(OrderID) as TotalOrders
from FoodOrder
where OrderDate > CURRENT_DATE-INTERVAL '1' MONTH
group by CustomerID
order by TotalOrders DESC
limit 5;

-- 2. 
drop view PopularRestaurants;
create view PopularRestaurants as
select I.RestaurantID, Count(I.Quantity) as TotalOrders
from FoodOrder as O, IteminOrder as I
where O.OrderID=I.OrderID 
	AND O.OrderDate>current_date-interval '1' year
group by I.RestaurantID
order by TotalOrders DESC
limit 5;

-- 3.
create view HighlyRatedItems as
select RestaurantID, ItemID, AVG(R.Rating) as AvgRating
from Review as R
group by RestaurantID, ItemID
having AvgRating>=4.5;

-- 4.
create view FrequentDrivers as
select DriverID, count(*) as TotalDelivery
from Delivery
where DeliveryTime>current_date-interval '1' month
group by DriverID
order by TotalDelivery DESC
limit 5;

-- 5.
CREATE VIEW PotentialOwners AS
select CustomerID, COUNT(ItemID) AS TotalFavorite
from Favorite
where CustomerID not in (select distinct RestaurantOwnerID
							from RestaurantOwner)
group by CustomerID
having TotalFavorite>=10
;



