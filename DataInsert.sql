-- Insert into User
INSERT INTO User (UserID, FirstName, MiddleName, LastName, Gender, DateofBirth, Address)
VALUES 
('U001', 'Alice', 'M.', 'Smith', 'female', '1990-01-01', '123 Maple Street'),
('U002', 'Bob', 'A.', 'Johnson', 'male', '1985-05-15', '456 Oak Avenue'),
('U003', 'Charlie', 'B.', 'Brown', 'other', '1995-09-23', '789 Pine Road'),
('U004', 'Dana', 'C.', 'White', 'female', '1992-07-30', '321 Cedar Lane');

-- Insert into UserPhone
INSERT INTO UserPhone (UserID, PhoneNumber)
VALUES
('U001', '1234567890'),
('U001', '9876543210'),
('U002', '2345678901'),
('U003', '3456789012');

-- Insert into RestaurantOwner
INSERT INTO RestaurantOwner (RestaurantOwnerID)
VALUES
('U003'),
('U004');

-- Insert into Restaurant
INSERT INTO Restaurant (RestaurantID, RestaurantName, CuisineType, Location, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday)
VALUES
('R001', 'The Great Grill', 'BBQ', 'Downtown', '09:00-22:00', '09:00-22:00', '09:00-22:00', '09:00-22:00', '09:00-22:00', '10:00-23:00', '10:00-23:00'),
('R002', 'Pasta Palace', 'Italian', 'Uptown', '10:00-21:00', '10:00-21:00', '10:00-21:00', '10:00-21:00', '10:00-22:00', '10:00-22:00', '10:00-21:00');

-- Insert into Promotion
INSERT INTO Promotion (RestaurantID, PromotionCode, Content)
VALUES
('R001', 'PROMO10', '10% Off All Orders'),
('R002', 'FREEDRINK', 'Free Drink with Meal');

-- Insert into MenuItem
INSERT INTO MenuItem (RestaurantID, ItemID, Price, Content, ItemName)
VALUES
('R001', 'I001', 15, 'Grilled Chicken', 'Grilled Chicken Platter'),
('R001', 'I002', 10, 'Beef Burger', 'Classic Beef Burger'),
('R002', 'I003', 12, 'Spaghetti Bolognese', 'Spaghetti with Meat Sauce'),
('R002', 'I004', 8, 'Garlic Bread', 'Crispy Garlic Bread');

-- Insert into MenuCategory
INSERT INTO MenuCategory (RestaurantID, ItemID, Category)
VALUES
('R001', 'I001', 'Main Course'),
('R001', 'I002', 'Snacks'),
('R002', 'I003', 'Pasta'),
('R002', 'I004', 'Appetizer');

-- Insert into Customer
INSERT INTO Customer (CustomerID)
VALUES
('U001'),
('U002');

-- Insert into Favorite
INSERT INTO Favorite (CustomerID, RestaurantID, ItemID)
VALUES
('U001', 'R001', 'I001'),
('U002', 'R002', 'I003'),
('U001', 'R002', 'I004');


-- Insert into Review
INSERT INTO Review (ReviewID, Rating, DateofReview, Content, CustomerID, RestaurantID, ItemID)
VALUES
('RV001', 4.5, '2024-11-20', 'Delicious food!', 'U001', 'R001', 'I001'),
('RV002', 3.8, '2024-11-22', 'Tasty but a bit expensive.', 'U002', 'R002', 'I003'),
('RV003', 5.0, '2024-11-25', 'Best meal I’ve had!', 'U001', 'R002', 'I004');

-- Insert into FoodOrder
INSERT INTO FoodOrder (OrderID, OrderDate, DeliveryStatus, TotalAmount, CustomerID)
VALUES
('O001', '2024-11-25', 'done', 30.50, 'U001'),
('O002', '2024-11-26', 'in progress', 25.00, 'U002'),
('O003', '2024-11-26', 'pending', 18.00, 'U001');


-- Insert into Payment
INSERT INTO Payment (PaymentID, PaymentType, PaymentDate, OrderID)
VALUES
('P001', 'Credit Card', '2024-11-25', 'O001'),
('P002', 'Cash', '2024-11-26', 'O002'),
('P003', 'Credit Card', '2024-11-26', 'O003');

-- Insert into CustomerPaid
INSERT INTO CustomerPaid (PaymentID, CustomerID, OrderID)
VALUES
('P001', 'U001', 'O001'),
('P002', 'U002', 'O002'),
('P003', 'U001', 'O003');

-- Insert into IteminOrder
INSERT INTO IteminOrder (OrderID, ItemID, RestaurantID, Quantity)
VALUES
('O001', 'I001', 'R001', 2),
('O002', 'I003', 'R002', 1),
('O003', 'I004', 'R002', 3);

-- Insert into DeliveryDriver
INSERT INTO DeliveryDriver (DriverID, EmployeeID, DateofBirth, StartDate, Department, DriverName, Contact, VehicleType)
VALUES
('D001', 'E001', '1980-03-15', '2020-01-01', 'Logistics', 'John Doe', '1234567890', 'Car'),
('D002', 'E002', '1985-06-10', '2018-09-15', 'Logistics', 'Jane Roe', '9876543210', 'Bike');

-- Insert into DeliveryCoordinator
INSERT INTO DeliveryCoordinator (EmployeeID, DateofBirth, StartDate, Department)
VALUES
('E002', '1975-07-10', '2019-06-15', 'Delivery'),
('E003', '1980-08-20', '2020-03-25', 'Logistics');

-- Insert into PlatformManager
INSERT INTO PlatformManager (EmployeeID, DateofBirth, StartDate, Department)
VALUES
('E003', '1982-11-05', '2021-02-20', 'Management'),
('E004', '1978-05-30', '2018-01-10', 'Management');

-- Insert into SupportAgent
INSERT INTO SupportAgent (EmployeeID, DateofBirth, StartDate, Department)
VALUES
('E004', '1990-12-25', '2022-01-10', 'Support'),
('E005', '1987-09-15', '2020-07-01', 'Support');

-- Insert into Inquiry
INSERT INTO Inquiry (InquiryID, InquiryTime, SupportAgentID, UserID)
VALUES
('INQ001', '2024-11-26 14:30:00', 'E004', 'U002'),
('INQ002', '2024-11-26 16:45:00', 'E005', 'U001');

-- Insert into Trainer
INSERT INTO Trainer (TrainerCertificateID, TrainerCertificateIssueDate, DeliveryCoordinatorID, PlatformManagerID)
VALUES
('TC001', '2023-05-15', 'E002', 'E003'),
('TC002', '2023-06-10', 'E003', 'E004');
update Trainer 
set PlatformManagerID=Null
where TrainerCertificateID='TC001';
update Trainer
set DeliveryCoordinatorID=Null
where TrainerCertificateID='TC002';

-- Insert into Delivery
INSERT INTO Delivery (OrderID, DriverID, DeliveryCoordinatorID, PickupTime, DeliveryTime)
VALUES
('O001', 'D001', 'E002', '2024-11-25 12:00:00', '2024-11-25 12:45:00'),
('O002', 'D002', 'E003', '2024-11-26 13:30:00', '2024-11-26 14:00:00');

-- Insert into Manages
INSERT INTO Manages (OwnerID, RestaurantID)
VALUES
('U003', 'R001'),
('U004', 'R002');
