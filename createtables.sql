use sys;

create table User(
	UserID varchar(20),
    FirstName varchar(50) not null,
    MiddleName varchar(50) not null,
    LastName varchar(50) not null,
    Gender varchar(10) check (Gender in ('female','male','other')),
    DateofBirth DATE,
    Address varchar(100),
    constraint pk_user primary key (UserID)
    );
alter table User add StartDate date;

create table UserPhone(
	UserID varchar(20),
    PhoneNumber varchar(30),
    constraint pk_userphone primary key (UserID, PhoneNumber),
    constraint fk1_userphone foreign key (UserID) references User(UserID)
    );
    
# alter table UserPhone modify PhoneNumber varchar(30);


create table RestaurantOwner(
	RestaurantOwnerID varchar(20),
    constraint pk_restaurantowner primary key (RestaurantOwnerID),
    constraint fk1_restaurantowner foreign key (RestaurantOwnerID) references User(UserID)
	);

create table Restaurant(
	RestaurantID varchar(20),
    RestaurantName varchar(50) not null,
    CuisineType varchar(20),
    Location varchar(50),
    Monday varchar(20),
    Tuesday varchar(20),
    Wednesday varchar(20),
    Thursday varchar(20),
    Friday varchar(20),
    Saturday varchar(20),
    Sunday varchar(20),
	constraint pk_restaurant primary key (RestaurantID)
    );

create table Promotion(
	RestaurantID varchar(20),
    PromotionCode varchar(20),
    Content varchar(50),
    constraint pk_promotion primary key (RestaurantID, PromotionCode),
    constraint fk1_promotion foreign key (RestaurantID) references Restaurant(RestaurantID)
    );
    
alter table Promotion add StartDate date;
alter table Promotion add EndDate date;

create table MenuItem(	
	RestaurantID varchar(20),
    ItemID varchar(20),
    Price integer,
    Content varchar(50),
    ItemName varchar(50),
    constraint pk_menuitem primary key (RestaurantID, ItemID),
	constraint fk1_menuitem foreign key (RestaurantID) references Restaurant(RestaurantID)
    );

create table MenuCategory(
	RestaurantID varchar(20),
    ItemID varchar(20),
    Category varchar(20),
    constraint pk_menucategory primary key (RestaurantID, ItemID),
    constraint fk1_menucategory foreign key (RestaurantID, ItemID) references MenuItem(RestaurantID, ItemID)
);
    

create table Customer(
	CustomerID varchar(20),
    constraint pk_customer primary key(CustomerID),
    constraint fk1_customer foreign key (CustomerID) references User(UserID)
    );

create table Favorite(
	CustomerID varchar(20),
    RestaurantID varchar(20),
    ItemID varchar(20),
    constraint pk_favorite primary key(CustomerID,RestaurantID,ItemID),
    constraint fk1_favorite foreign key (CustomerID) references Customer(CustomerID),
	constraint fk2_favorite foreign key (RestaurantID, ItemID) references MenuItem(RestaurantID,ItemID)
);

create table Review(
	ReviewID varchar(20),
    Rating float check(Rating between 0 and 5),
    DateofReview date,
    Content varchar(150),
    CustomerID varchar(20),
    RestaurantID varchar(20),
    ItemID varchar(20),
    constraint pk_review primary key(ReviewID),
    constraint fk1_review foreign key(CustomerID) references Customer(CustomerID),
	constraint fk2_review foreign key (RestaurantID, ItemID) references MenuItem(RestaurantID,ItemID)
);

create table Payment(
	PaymentID varchar(20),
    PaymentType varchar(30),
    PaymentDate date,
    OrderID varchar(20),
    constraint pk_payment primary key (PaymentID),
    constraint fk1_payment foreign key (OrderID) references FoodOrder(OrderID)
);

create table FoodOrder(
	OrderID varchar(20),
    OrderDate date,
    DeliveryStatus varchar(30) check(DeliveryStatus in ('pending','in progress','done')),
    TotalAmount decimal(5,2),
    CustomerID varchar(20),
    constraint pk_order primary key(OrderID),
    constraint fk1_order foreign key(CustomerID) references Customer(CustomerID)
);

create table CustomerPaid(
	PaymentID varchar(20),
    CustomerID varchar(20),
    OrderID varchar(20),
    constraint pk_customerpaid primary key (PaymentID),
    constraint fk1_customerpaid foreign key (PaymentID) references Payment(PaymentID),
    constraint fk2_customerpaid foreign key (CustomerID) references Customer(CustomerID),
    constraint fk3_customerpaid foreign key (OrderID) references FoodOrder(OrderID)
);

create table IteminOrder(
	OrderID varchar(20),
    ItemID varchar(20),
    RestaurantID varchar(20),
    Quantity integer,
    constraint pk_iteminorder primary key (OrderID, ItemID, RestaurantID),
    constraint fk1_iteminorder foreign key (OrderID) references FoodOrder(OrderID),
    constraint fk2_iteminorder foreign key (RestaurantID, ItemID) references MenuItem(RestaurantID, ItemID)
);

create table DeliveryDriver(
	DriverID varchar(20),
    EmployeeID varchar(20),
    DateofBirth date,
    StartDate date,
    Department varchar(20),
    DriverName varchar(30),
    Contact varchar(20),
    VehicleType varchar(20),
    constraint pk_deliverydriver primary key (DriverID)
);

create table DeliveryCoordinator(
    EmployeeID varchar(20),
    DateofBirth date,
    StartDate date,
    Department varchar(20),
    constraint pk_deliverycoordinator primary key (EmployeeID)
);

create table PlatformManager(
    EmployeeID varchar(20),
    DateofBirth date,
    StartDate date,
    Department varchar(20),
    constraint pk_platformmanager primary key (EmployeeID)
);

create table SupportAgent(
    EmployeeID varchar(20),
    DateofBirth date,
    StartDate date,
    Department varchar(20),
    constraint pk_supportagent primary key (EmployeeID)
);

create table Inquiry(
	InquiryID varchar(20),
    InquiryTime datetime,
    SupportAgentID varchar(20),
    UserID varchar(20),
    constraint pk_inquiry primary key (InquiryID),
    constraint fk1_inquiry foreign key (SupportAgentID) references SupportAgent(EmployeeID),
    constraint fk2_inquiry foreign key (UserID) references User(UserID)
);

create table Trainer(
	TrainerCertificateID varchar(30),
    TrainerCertificateIssueDate date,
    DeliveryCoordinatorID varchar(20),
    PlatformManagerID varchar(20),
    constraint pk_trainer primary key (TrainerCertificateID),
    constraint fk1_trainer foreign key (DeliveryCoordinatorID) references DeliveryCoordinator(EmployeeID),
    constraint fk2_trainer foreign key (PlatformManagerID) references PlatformManager(EmployeeID)
);

create table Delivery(
	OrderID varchar(20),
    DriverID varchar(20),
    DeliveryCoordinatorID varchar(20),
    PickupTime datetime,
    DeliveryTime datetime,
	constraint pk_delivery primary key (OrderID, DriverID, DeliveryCoordinatorID),
    constraint fk1_delivery foreign key (OrderID) references FoodOrder(OrderID),
    constraint fk2_delivery foreign key (DriverID) references DeliveryDriver(DriverID),
    constraint fk3_delivery foreign key (DeliveryCoordinatorID) references DeliveryCoordinator(EmployeeID)
);

create table Manages(
	OwnerID varchar(20),
    RestaurantID varchar(20),
    constraint pk_manages primary key (OwnerID, RestaurantID),
    constraint fk1_manages foreign key (OwnerID) references RestaurantOwner(RestaurantOwnerID),
    constraint fk2_manages foreign key (RestaurantID) references Restaurant(RestaurantID)
);


    




    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    