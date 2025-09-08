create database Milestone2DB_Insertions
DROP DATABASE Milestone2DB_Insertions
use  Milestone2DB_Insertions

go
-------------------------------------------------------------------------------------
------------------------create tables Procedure--------------------------------------------
CREATE PROCEDURE [createAllTables]

AS

create table customer_profile(
nationalID int primary key,
first_name varchar(50) not null, 
last_name varchar(50) not null,
email varchar(50),
address varchar(70) not null, 
date_of_birth date
)

-- Insert some sample records into the customer_profile table
--INSERT INTO customer_profile (nationalID, first_name, last_name, email, address, date_of_birth)
--VALUES
--(1001, 'John', 'Doe', 'john.doe@example.com', '123 Main St, Springfield', '1985-06-15'),
--(1002, 'Jane', 'Smith', 'jane.smith@example.com', '456 Oak Ave, Shelbyville', '1990-09-25'),
--(1003, 'Alice', 'Johnson', 'alice.johnson@example.com', '789 Pine Blvd, Capital City', '1995-02-10'),
--(1004, 'Bob', 'Brown', 'bob.brown@example.com', '101 Maple Dr, Centerville', '1982-11-30'),
--(1005, 'Charlie', 'Davis', 'charlie.davis@example.com', '202 Birch Ln, Rivertown', '1992-03-05');

--SELECT * FROM customer_profile ;

create table customer_account(
mobileNo char(11) primary key,
pass varchar(50),
balance decimal(10,1),
account_type varchar(50) check(account_type = 'postpaid' or account_type = 'prepaid' or account_type = 'pay-as-you-go' ),
start_date date not null,
status varchar(50) check(status = 'active' or status = 'onhold'),
points int default 0,
nationalID int,
FOREIGN KEY (nationalID) REFERENCES customer_profile (nationalID)
)

---- Insert some sample records into the customer_account table
--INSERT INTO customer_account (mobileNo, pass, balance, account_type, start_date, status, points, nationalID)
--VALUES
--('01123456789', 'password123', 150.5, 'postpaid', '2020-01-15', 'active', 100, 1001),
--('01234567890', 'password456', 50.0, 'prepaid', '2021-06-10', 'active', 50, 1002),
--('01098765432', 'password789', 30.5, 'pay-as-you-go', '2022-03-20', 'onhold', 0, 1003),
--('01523456789', 'securepass1', 200.0, 'postpaid', '2019-11-25', 'active', 200, 1004),
--('01634567890', 'securepass2', 0.0, 'prepaid', '2023-05-15', 'onhold', 10, 1005);

--SELECT * FROM customer_account;

create table Service_plan(
planID int identity primary key,
name varchar(50) not null,
price int not null,
SMS_offered int not null,
minutes_offered int not null,
data_offered int not null,
description varchar(50)
)

---- Insert some sample records into the Service_plan table
--INSERT INTO Service_plan (name, price, SMS_offered, minutes_offered, data_offered, description)
--VALUES
--('Basic Plan', 50, 100, 200, 500, '100 SMS, 200 minutes, and 500MB data'),
--('Standard Plan', 150, 500, 1000, 1500, '500 SMS, 1000 minutes, and 1.5GB data'),
--('Premium Plan', 300, 1000, 2000, 5000, '1000 SMS, 2000 minutes, and 5GB data'),
--('Unlimited Plan', 500, 2000, 5000, 10000, 'Unlimited SMS, Unlimited minutes, and 10GB data'),
--('Data Plan', 100, 0, 0, 3000, 'No SMS, No minutes, but 3GB data');

--SELECT * FROM Service_plan WHERE planID= @planID; 

create table Subscription(
mobileNo Char(11),
planID int,
subscription_date date,
status varchar(50) check(status='active' or status='onhold'),
constraint pk_subscription primary key (mobileNo,planID),
FOREIGN KEY (mobileNo) REFERENCES customer_account (mobileNo),
FOREIGN KEY (planID) REFERENCES Service_plan (planID)
)

-- Insert some sample records into the Subscription table
--INSERT INTO Subscription (mobileNo, planID, subscription_date, status)
--VALUES
--('01123456789', 1, '2023-01-15', 'active'),         -- Subscribed to Basic Plan
--('01234567890', 2, '2022-06-10', 'active'),         -- Subscribed to Standard Plan
--('01098765432', 3, '2022-03-20', 'onhold'),        -- Subscribed to Premium Plan, on hold
--('01523456789', 4, '2021-11-25', 'active'),         -- Subscribed to Unlimited Plan
--('01634567890', 5, '2023-05-15', 'onhold');         -- Subscribed to Data Plan, on hold

--SELECT * FROM Subscription;

create table Plan_Usage(
usageID int identity primary key,
start_date date not null,
end_date date not null,
data_consumption int,
minutes_used int ,
SMS_sent int  , 
mobileNo Char(11) , 
planID int,
FOREIGN KEY (mobileNo) REFERENCES customer_account (mobileNo),
FOREIGN KEY (planID) REFERENCES Service_plan (planID)
)

---- Insert some sample records into the Plan_Usage table
--INSERT INTO Plan_Usage (start_date, end_date, data_consumption, minutes_used, SMS_sent, mobileNo, planID)
--VALUES
--('2023-01-01', '2023-01-31', 1200, 500, 300, '01123456789', 1),    -- Usage for Basic Plan
--('2023-02-01', '2023-02-28', 3000, 1200, 600, '01234567890', 2),   -- Usage for Standard Plan
--('2023-03-01', '2023-03-31', 1500, 700, 200, '01098765432', 3),   -- Usage for Premium Plan
--('2023-04-01', '2023-04-30', 5000, 1500, 1000, '01523456789', 4),  -- Usage for Unlimited Plan
--('2023-05-01', '2023-05-31', 2500, 1000, 400, '01634567890', 5);   -- Usage for Data Plan

--SELECT * FROM Plan_Usage;

create table Payment(
paymentID int identity primary key,
amount decimal(10,1) not null,
date_of_payment date not null,
payment_method varchar(50) check(payment_method ='cash' or payment_method ='credit'),
status varchar(50) check(status ='successful' or status='rejected' or status='pending'),
mobileNo Char(11),
FOREIGN KEY (mobileNo) REFERENCES customer_account (mobileNo)
)

---- Insert some sample payment records into the Payment table
--INSERT INTO Payment (amount, date_of_payment, payment_method, status, mobileNo)
--VALUES
--(100.5, '2023-01-15', 'credit', 'successful', '01123456789'),  -- Payment made via credit card
--(150.0, '2023-02-20', 'cash', 'successful', '01234567890'),    -- Payment made via cash
--(200.75, '2023-03-10', 'credit', 'pending', '01098765432'),    -- Payment via credit, still pending
--(50.0, '2023-04-05', 'cash', 'rejected', '01523456789'),       -- Payment via cash, rejected
--(75.25, '2023-05-12', 'credit', 'successful', '01634567890');   -- Payment made via credit card
--SELECT * FROM Payment;


create table process_payment(
paymentID int,
planID int,
FOREIGN KEY (paymentID) REFERENCES Payment (paymentID),
FOREIGN KEY (planID) REFERENCES Service_plan (planID),

remaining_amount as(dbo.function_remaining_amount(paymentID, planID)),
extra_amount as (dbo.function_extra_amount(paymentID, planID)),

constraint pk_process_payment primary key (paymentID) 
)

---- Insert sample data into process_payment
--INSERT INTO process_payment (paymentID, planID)
--VALUES
--(1, 1),  -- Payment ID 1 for Plan ID 1 (e.g., Basic Plan)
--(2, 2),  -- Payment ID 2 for Plan ID 2 (e.g., Standard Plan)
--(3, 3),  -- Payment ID 3 for Plan ID 3 (e.g., Premium Plan)
--(4, 4),  -- Payment ID 4 for Plan ID 4 (e.g., Unlimited Plan)
--(5, 5);  -- Payment ID 5 for Plan ID 5 (e.g., Data Plan)

--SELECT * FROM process_payment;

create table Wallet
(
walletID int identity primary key,
current_balance decimal(10,2) default 0,
currency varchar(50) default 'egp',
last_modified_date date ,
nationalID int,
mobileNo char(11),
FOREIGN KEY (nationalID) REFERENCES customer_profile (nationalID)
)

---- Insert sample records into the Wallet table
--INSERT INTO Wallet (current_balance, currency, last_modified_date, nationalID, mobileNo)
--VALUES
--(150.00, 'egp', '2023-01-15', 1001, '01123456789'),   -- Wallet for customer John Doe
--(75.50, 'egp', '2023-02-20', 1002, '01234567890'),    -- Wallet for customer Jane Smith
--(200.00, 'usd', '2023-03-10', 1003, '01098765432'),   -- Wallet for customer Alice Johnson
--(50.75, 'egp', '2023-04-05', 1004, '01523456789'),    -- Wallet for customer Bob Brown
--(0.00, 'egp', '2023-05-12', 1005, '01634567890');     -- Wallet for customer Charlie Davis
--SELECT * FROM  Wallet;

create table transfer_money(
walletID1 int, 
walletID2 int, 
transfer_id int identity,
amount decimal (10,2),
transfer_date date, 
constraint pk_transfer_money primary key (walletID1,walletID2,transfer_id),
FOREIGN KEY (walletID1) REFERENCES Wallet(walletID),
FOREIGN KEY (walletID2) REFERENCES Wallet (walletID)
)

---- Insert sample records into transfer_money table
--INSERT INTO transfer_money (walletID1, walletID2, amount, transfer_date)
--VALUES
--(1, 2, 50.00, '2023-01-15'),  -- Transfer 50.00 from wallet 1 to wallet 2
--(2, 3, 20.50, '2023-02-20'),  -- Transfer 20.50 from wallet 2 to wallet 3
--(3, 4, 100.00, '2023-03-10'), -- Transfer 100.00 from wallet 3 to wallet 4
--(4, 5, 10.75, '2023-04-05'),  -- Transfer 10.75 from wallet 4 to wallet 5
--(5, 1, 200.00, '2023-05-12'); -- Transfer 200.00 from wallet 5 to wallet 1
--SELECT * FROM transfer_money;

create table Benefits (
benefitID int primary key identity, 
description varchar(50),
validity_date date, 
status varchar (50) check(status='active' or status ='expired'),
mobileNo char(11), 
FOREIGN KEY (mobileNo) REFERENCES customer_account(mobileNo)
)

---- Insert sample records into the Benefits table
--INSERT INTO Benefits (description, validity_date, status, mobileNo)
--VALUES
--('Free 1GB Data', '2023-12-31', 'active', '01123456789'),   -- Active benefit for customer with mobile number 01123456789
--('10% Discount on bills', '2023-06-30', 'expired', '01234567890'),  -- Expired benefit for customer with mobile number 01234567890
--('Free SMS for a month', '2023-11-15', 'active', '01098765432'),   -- Active benefit for customer with mobile number 01098765432
--('Free calls to family numbers', '2023-05-30', 'expired', '01523456789'),  -- Expired benefit for customer with mobile number 01523456789
--('Double Data for 3 months', '2023-08-01', 'active', '01634567890');   -- Active benefit for customer with mobile number 01634567890
--SELECT * FROM Benefits;


create table Points_group(
pointId int identity,
benefitID int, 
pointsAmount int,
paymentId int,
FOREIGN KEY (paymentId) REFERENCES Payment(paymentID),
FOREIGN KEY (benefitID) REFERENCES Benefits(benefitID),
constraint pk_Points_group primary key (pointId,benefitId)
)

---- Insert sample records into the Points_group table
--INSERT INTO Points_group (benefitID, pointsAmount, paymentId)
--VALUES
--(1, 100, 1),   -- 100 points for benefitID 1 linked to paymentID 1
--(2, 50, 2),    -- 50 points for benefitID 2 linked to paymentID 2
--(3, 150, 3),   -- 150 points for benefitID 3 linked to paymentID 3
--(4, 200, 4),   -- 200 points for benefitID 4 linked to paymentID 4
--(5, 120, 5);   -- 120 points for benefitID 5 linked to paymentID 5

--SELECT * FROM Points_group;

create table Exclusive_offer (
offerID int identity, 
benefitID int, 
internet_offered int ,
SMS_offered int,
minutes_offered int,
FOREIGN KEY (benefitID) REFERENCES Benefits(benefitID),
constraint pk_Exclusive_offer primary key (offerID,benefitId)
)

---- Insert sample records into the Exclusive_offer table
--INSERT INTO Exclusive_offer (benefitID, internet_offered, SMS_offered, minutes_offered)
--VALUES
--(1, 1024, 500, 200),  -- Exclusive offer for benefitID 1: 1GB internet, 500 SMS, 200 minutes
--(2, 512, 200, 100),   -- Exclusive offer for benefitID 2: 512MB internet, 200 SMS, 100 minutes
--(3, 2048, 1000, 300), -- Exclusive offer for benefitID 3: 2GB internet, 1000 SMS, 300 minutes
--(4, 4096, 1500, 500), -- Exclusive offer for benefitID 4: 4GB internet, 1500 SMS, 500 minutes
--(5, 1024, 800, 400);  -- Exclusive offer for benefitID 5: 1GB internet, 800 SMS, 400 minutes

--SELECT * FROM Exclusive_offer;

create table Cashback(
cashbackID int identity, 
benefitID int, 
walletID int, 
amount int,
credit_date date,FOREIGN KEY (benefitID) REFERENCES Benefits(benefitID),
FOREIGN KEY (walletid) REFERENCES Wallet(walletid),
constraint pk_Cashback primary key (cashbackID,benefitId)
)

---- Insert sample records into the Cashback table
--INSERT INTO Cashback (benefitID, walletID, amount, credit_date)
--VALUES
--(1, 101, 50, '2023-12-01'),   -- Cashback for benefitID 1 (Free 1GB Data) to walletID 101, amount 50, credited on 2023-12-01
--(2, 102, 30, '2023-06-15'),   -- Cashback for benefitID 2 (10% Discount on bills) to walletID 102, amount 30, credited on 2023-06-15
--(3, 103, 100, '2023-08-10'),  -- Cashback for benefitID 3 (Free SMS for a month) to walletID 103, amount 100, credited on 2023-08-10
--(4, 104, 75, '2023-11-20'),   -- Cashback for benefitID 4 (Free calls to family numbers) to walletID 104, amount 75, credited on 2023-11-20
--(5, 105, 120, '2023-09-25');  -- Cashback for benefitID 5 (Double Data for 3 months) to walletID 105, amount 120, credited on 2023-09-25

--SELECT * FROM Cashback;

create table plan_provides_benefits(
benefitid int, 
planID int, 
FOREIGN KEY (benefitID) REFERENCES Benefits(benefitID),
FOREIGN KEY (planID) REFERENCES service_plan(planID),
constraint pk_plan_provides_benefits primary key (planID,benefitId)
)

---- Insert sample records into the plan_provides_benefits table
--INSERT INTO plan_provides_benefits (benefitID, planID)
--VALUES
--(1, 101),  -- BenefitID 1 (Free 1GB Data) is associated with PlanID 101 (e.g., "Basic Plan")
--(2, 102),  -- BenefitID 2 (10% Discount on bills) is associated with PlanID 102 (e.g., "Premium Plan")
--(3, 103),  -- BenefitID 3 (Free SMS for a month) is associated with PlanID 103 (e.g., "Standard Plan")
--(4, 104),  -- BenefitID 4 (Free calls to family numbers) is associated with PlanID 104 (e.g., "Family Plan")
--(5, 105);  -- BenefitID 5 (Double Data for 3 months) is associated with PlanID 105 (e.g., "Data Plan")

--SELECT * FROM  plan_provides_benefits;

create table shop (
shopID int identity primary key,
name varchar(50),
Category varchar(50)
)
---- Insert sample records into the shop table
--INSERT INTO shop (name, Category)
--VALUES
--('Telecom Store - Downtown', 'Telecom'),  -- Telecom shop located at Downtown
--('Accessory Hub - City Mall', 'Accessories'),  -- Accessories shop located in City Mall
--('Service Center - Central', 'Service Center'),  -- Service Center for customer support
--('Telecom Store - North Park', 'Telecom'),  -- Telecom shop located at North Park
--('Mobile World - Green Mall', 'Accessories');  -- Accessories shop at Green Mall

--SELECT * FROM shop;

create table Physical_shop (
shopID int primary key, 
address varchar(50),
working_hours varchar(50),
FOREIGN KEY (shopID) REFERENCES shop(shopID),
)

---- Insert sample records into the Physical_shop table
--INSERT INTO Physical_shop (shopID, address, working_hours)
--VALUES
--(1, '123 Downtown St, City Center', '9:00 AM - 6:00 PM'),
--(2, '456 City Mall, Level 2', '10:00 AM - 8:00 PM'),
--(3, '789 Central Ave, Main Building', '8:00 AM - 5:00 PM'),
--(4, '321 North Park Rd, Shop 5', '9:00 AM - 7:00 PM'),
--(5, '654 Green Mall, Level 1', '11:00 AM - 9:00 PM');

--SELECT * FROM Physical_shop;

create table E_shop (
shopID int primary key , 
URL varchar(50) not null,
rating int,
FOREIGN KEY (shopID) REFERENCES shop(shopID),
)

---- Insert sample records into the E_shop table
--INSERT INTO E_shop (shopID, URL, rating)
--VALUES
--(1, 'https://telecomstore-downtown.com', 4),   -- E-shop for Telecom Store - Downtown with rating 4
--(2, 'https://accessoryhub-citymall.com', 5),   -- E-shop for Accessory Hub - City Mall with rating 5
--(3, 'https://servicecenter-central.com', 3),   -- E-shop for Service Center - Central with rating 3
--(4, 'https://telecomstore-northpark.com', 4),  -- E-shop for Telecom Store - North Park with rating 4
--(5, 'https://mobileworld-greenmall.com', 4);   -- E-shop for Mobile World - Green Mall with rating 4

--SELECT * FROM E_shop;

create table Voucher (
voucherID int identity primary key,
value int,
expiry_date date,
points int, 
mobileNo char(11),
redeem_date date,
shopid int, 
FOREIGN KEY (shopID) REFERENCES shop(shopID),
FOREIGN KEY (mobileNo) REFERENCES customer_account(mobileNo)
)

-- Insert sample records into the Voucher table
--INSERT INTO Voucher (value, expiry_date, points, mobileNo, redeem_date, shopID)
--VALUES
--(50, '2024-12-31', 200, '01012345678', NULL, 1),  -- Voucher worth 50 EGP, expires on 31st Dec 2024, 200 points required, not redeemed yet
--(100, '2024-11-30', 300, '01023456789', NULL, 2),  -- Voucher worth 100 EGP, expires on 30th Nov 2024, 300 points required, not redeemed yet
--(75, '2024-10-15', 250, '01034567890', '2024-10-10', 3), -- Voucher worth 75 EGP, redeemed on 10th Oct 2024, 250 points required
--(120, '2025-01-15', 400, '01045678901', NULL, 4),  -- Voucher worth 120 EGP, expires on 15th Jan 2025, 400 points required, not redeemed yet
--(30, '2024-12-25', 100, '01056789012', '2024-12-20', 5); -- Voucher worth 30 EGP, redeemed on 20th Dec 2024, 100 points required

--SELECT * FROM Voucher;


create table Technical_support_ticket (
ticketID int identity,
mobileNo char(11), 
issue_description varchar(50),
priority_level int,
status varchar(50) check (status in ('Open','In progress','Resolved'))
FOREIGN KEY (mobileNo) REFERENCES customer_account(mobileNo),
constraint pk_Technical_support_ticket primary key (ticketID,mobileNo)
)

-- Insert sample records into the Technical_support_ticket table
--INSERT INTO Technical_support_ticket (mobileNo, issue_description, priority_level, status)
--VALUES
--('01012345678', 'Network not working', 3, 'Open'),           -- High priority issue: Network not working, status 'Open'
--('01023456789', 'Unable to make calls', 2, 'In progress'),    -- Medium priority issue: Unable to make calls, status 'In progress'
--('01034567890', 'Internet speed slow', 2, 'Resolved'),        -- Medium priority issue: Internet speed slow, status 'Resolved'
--('01045678901', 'No signal in area', 3, 'Open'),              -- High priority issue: No signal, status 'Open'
--('01056789012', 'Account charged incorrectly', 1, 'Resolved');-- Low priority issue: Incorrect charges, status 'Resolved'

--SELECT * FROM Technical_support_ticket;
GO


-------------------------------------------------------------------------------------
------------------------remaining function--------------------------------------------
go
CREATE FUNCTION [function_remaining_amount]
(@paymentId int, @planId int) --Define Function Inputs
RETURNS int -- Define Function Output
AS

Begin

declare @amount int

If (SELECT payment.amount FROM payment WHERE payment.paymentid=@paymentId)  < (SELECT Service_plan.price FROM Service_plan
WHERE Service_plan.planid=@planid)

Set @amount =  (SELECT Service_plan.price FROM Service_plan WHERE Service_plan.planid=@planid) - (SELECT payment.amount FROM payment
WHERE payment.paymentid=@paymentId)

Else
Set @amount = 0

Return @amount

END
go

-------------------------------------------------------------------------------------------
---------------------------------extra function--------------------------------------------
go
CREATE FUNCTION [function_extra_amount]
(@paymentId int, @planId int) --Define Function Inputs
RETURNS int -- Define Function Output
AS

Begin

declare @amount int

If (SELECT payment.amount FROM payment WHERE payment.paymentid=@paymentId)  > (SELECT Service_plan.price FROM Service_plan
WHERE Service_plan.planid=@planid)

Set @amount = (SELECT payment.amount FROM payment WHERE payment.paymentid=@paymentId) - (SELECT Service_plan.price FROM Service_plan WHERE Service_plan.planid=@planid)

Else
Set @amount = 0

Return @amount

END

go
-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Exec createAllTables

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------Views------------------------------------------------------------------------------------------
-----------------------------------Basic Data Retrieval------------------------------------------------------------------------------------------


-----------------------------------allCustomerAccounts------------------------------------------------------------------------------------------
-------------------Fetch details for all customer profiles along with their active accounts---------------------
GO
CREATE VIEW [allCustomerAccounts] AS
SELECT p.*,a.mobileNo,a.account_type,a.status,a.start_date,a.balance,a.points from customer_profile p
inner join customer_account a 
on p.nationalID = a.nationalID
where a.status = 'active'

GO
-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------allServicePlans------------------------------------------------------------------------------------------
-------------------Fetch details for all offered Service Plans---------------------

GO
CREATE VIEW [allServicePlans] AS
select * from Service_plan
GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------allBenefits------------------------------------------------------------------------------------------
-------------------Fetch details for all active Benefits---------------------
GO
CREATE VIEW [allBenefits] AS
select * from Benefits
where status = 'active'
GO


-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------AccountPayments------------------------------------------------------------------------------------------
-----------Fetch details for all payments along with their corresponding Accounts---------------------

GO
CREATE VIEW [AccountPayments] AS
select * from Payment p

GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------allShops------------------------------------------------------------------------------------------
-----------Fetch details for all shops.---------------------
GO
CREATE VIEW [allShops] AS
select * from shop 
GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------allResolvedTickets------------------------------------------------------------------------------------------
-----------Fetch details for all resolved tickets---------------------
GO
CREATE VIEW [allResolvedTickets] AS
select * from Technical_support_ticket
where status = 'Resolved'
GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------CustomerWallet------------------------------------------------------------------------------------------
-----------Fetch details of all wallets along with their customer names---------------------
GO
CREATE VIEW [CustomerWallet] AS
select w.*,p.first_name,p.last_name from Wallet w
inner join customer_profile p
on w.nationalID = p.nationalID

GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------E_shopVouchers------------------------------------------------------------------------------------------
-----------Fetch the list of all E-shops along with their redeemed vouchers’s ids and values---------------------
GO
CREATE VIEW [E_shopVouchers] AS
select e.*, v.voucherID,v.value from E_shop e
inner join Voucher v
on e.shopID = v.shopid

GO
-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------PhysicalStoreVouchers------------------------------------------------------------------------------------------
-----------Fetch the list of all physical stores along with their redeemed vouchers’s ids and values.---------------------
GO
CREATE VIEW [PhysicalStoreVouchers] AS
select p.*, v.voucherID,v.value from Physical_shop p
inner join Voucher v
on p.shopID = v.shopid

GO
-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-----------------------------------Num_of_cashback------------------------------------------------------------------------------------------
-----------Fetch number of cashback transactions per each wallet---------------------
GO
CREATE VIEW [Num_of_cashback] AS
select walletID,count(*)as 'count of transactions' from Cashback
group by walletID

GO


-----------------------------------------------------------------------------------------------------------------------------
-------------------------------------------Account_Plan Procedure------------------------------------------------------------
-- List all accounts along with the service plans they are subscribed to ----------------------------------------------------
go
create Procedure [Account_Plan]
AS
Select customer_account.*, Service_plan.* from customer_account inner join Subscription
on customer_account.mobileNo = Subscription.mobileNo inner join Service_plan on Subscription.planID = Service_plan.planID
GO

-----------------------------------------------------------------------------------------------------------------------------
--////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


------------------------------------Account_Plan_date Table Valued Function---------------------------------------------------------
-----Retrieve the list of accounts subscribed to the input plan on a certain date--------------------------------
go
CREATE FUNCTION [Account_Plan_date]
(@sub_date date, @plan_id int) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return (Select customer_account.mobileNo, Service_plan.planID, Service_plan.name from customer_account inner join Subscription
on customer_account.mobileNo = Subscription.mobileNo inner join Service_plan on Subscription.planID = Service_plan.planID
WHERE Subscription.subscription_date = @sub_date AND Service_plan.planID = @plan_id)
go
--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------

-----------------------------Account_Usage_Plan table valued function-------------------------------------------------------
--Retrieve the total usage of the input account on each subscribed plan from a given input date.
go
create FUNCTION [Account_Usage_Plan]
(@mobile_num char(11), @start_date date) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return (Select Plan_Usage.planID, sum(Plan_Usage.data_consumption) as 'total data' ,sum(Plan_Usage.minutes_used) as 'total mins',sum(Plan_Usage.SMS_sent) as 'total SMS'
from Plan_Usage
where  Plan_Usage.mobileNo = @mobile_num and Plan_Usage.start_date >= @start_date
group by Plan_Usage.planID)
go
--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------

---------------------------------Benefits_Account  -------------------------------------------------------------------------
---------Delete all benefits offered to the input account for a certain plan-------------------
go
CREATE PROCEDURE [Benefits_Account]
@mobile_num char(11), @plan_id int

AS
update Benefits
set mobileNo = null
from  Benefits B inner join plan_provides_benefits pb
on B.benefitID = pb.benefitid 
where B.mobileNo = @mobile_num and pb.planID = @plan_id
go
/*
delete B from Benefits B inner join plan_provides_benefits pb
on B.benefitID = pb.benefitid 
where B.mobileNo = 01234567890 and pb.planID = 1
*/

---must also delete any of the subclasses that have this benefit_id if using delete 
--delete from benefit or update mobile number to Null !!!!!!!



--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
---------------------------------Account_SMS_Offers  -------------------------------------------------------------------------
---------Retrieve the list of gained offers of type ‘SMS’ for the input account-------------------
go
CREATE FUNCTION [Account_SMS_Offers]
(@mobile_num char(11)) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return(Select o.* from Exclusive_offer o inner join Benefits b 
on o.benefitID = b.benefitID 
where b.mobileNo = @mobile_num and o.SMS_offered >0 )
go 

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
---------------------------------Account_Payment  -------------------------------------------------------------------------
---------Get the number of accepted  payment transactions initiated by the input account during the last year--------------------
go
CREATE PROCEDURE [Account_Payment_Points]
@mobile_num char(11)

AS
select count(p.paymentID), sum(pb.pointsAmount) from Payment P
inner join Points_group pb 
on p.paymentID = pb.paymentId
where P.mobileNo = @mobile_num and (year(current_timestamp) - year(p.date_of_payment)=1 ) 
and P.status = 'successful'
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
---------------------------------Wallet_Cashback_Amount-------------------------------------------------------------------------
---------Retrieve the amount of cashback returned on the input wallet--------------------

go
CREATE FUNCTION [Wallet_Cashback_Amount]
(@walletID int, @planID int) --Define Function Inputs
RETURNS int -- Define Function Output
AS
Begin
declare @amount int

set @amount = (Select sum(c.amount) from Cashback c 
inner join plan_provides_benefits pb 
on c.benefitID = pb.benefitid
where c.walletID = @walletID and pb.planID = @planID)

return @amount
END
go


--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
---------------------------------Wallet_Transfer_Amount-------------------------------------------------------------------------
---------Retrieve the average of the sent transaction amounts from the input wallet within a certain duration.--------------------
go
CREATE FUNCTION [Wallet_Transfer_Amount]
(@walletID int, @start_date date, @end_date date) --Define Function Inputs
RETURNS int -- Define Function Output
AS
Begin
declare @avg int

set @avg = (Select avg(t.amount) from transfer_money t
where t.walletID1 = @walletID and t.transfer_date between @start_date and @end_date)

return @avg
END
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
---------------------------------Wallet_MobileNo-------------------------------------------------------------------------
-----------------------------Take mobileNo as an input, return true if this number is linked to a wallet, otherwise return false.
go
CREATE FUNCTION [Wallet_MobileNo]
(@mobile_num char(11)) --Define Function Inputs
RETURNS bit -- Define Function Output
AS
Begin
declare @output bit
IF exists((Select w.walletID from Wallet w
where w.mobileNo = @mobile_num ))
set @output = 1
else 
set @output = 0

return @output
END
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Total_Points_Account-----------------------
------------------------- Update the total number of points that the input account should have--------------------------

go
CREATE PROCEDURE [Total_Points_Account]
@mobile_num char(11)  

AS
declare @sum int
select @sum =  sum(pg.pointsAmount) from Points_group pg
inner join Payment p
on pg.paymentId = p.paymentID
where p.mobileNo = @mobile_num

update customer_account  
set points = @sum
where mobileNo = @mobile_num

delete from Points_group
where pointId in  (select pg.pointId from Points_group pg
inner join Payment p on pg.paymentId = p.paymentID
where p.mobileNo = @mobile_num)
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
-------------------------2.4.As a customer I should be able to------------------------------
-----------------------------------------------------------------------------------------------------
-----------------------------------------AccountLoginValidation-----------------------
-------------------------login using my mobileNo and password--------------------------
go
CREATE FUNCTION [AccountLoginValidation]
(@mobile_num char(11), @pass varchar(50)) --Define Function Inputs
RETURNS bit -- Define Function Output
AS
Begin
declare @output bit
IF exists((Select a.mobileNo from customer_account a
where a.mobileNo = @mobile_num and a.pass = @pass ))
set @output = 1
else 
set @output = 0

return @output
END
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Consumption-----------------------
-------------------------Retrieve the total SMS, Mins and Internet consumption for an input plan within a certain duration--------------------------

go
CREATE FUNCTION [Consumption]
(@Plan_name varchar(50), @start_date date, @end_date date) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return(Select p.data_consumption,p.minutes_used,p.SMS_sent from Plan_Usage p 
inner join Service_plan s on s.planID = p.planID
where s.name = @Plan_name and p.start_date >= @start_date and p.end_date <= @end_date)
go 
--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Unsubscribed_Plans-----------------------
-------------------------Retrieve all offered plans that the input customer is not subscribed to--------------------------
go
CREATE PROCEDURE [Unsubscribed_Plans]
@mobile_num char(11)

AS
select  sp.* from  Service_plan sp 
where sp.planID not in (
select s.planID  from Subscription s
where s.mobileNo = @mobile_num)
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Usage_Plan_CurrentMonth-----------------------
-------------------------Retrieve the usage of all active plans for the input account in the current month--------------------------

go
CREATE FUNCTION [Usage_Plan_CurrentMonth]
(@mobile_num char(11)) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return(select p.data_consumption, p.minutes_used, p.SMS_sent from Plan_Usage p
inner join Subscription s 
on p.planID = s.planID and p.mobileNo = s.mobileNo
where p.mobileNo = @mobile_num and s.status = 'active' 
and month(p.start_date)= month(current_timestamp) or month(p.end_date)= month(current_timestamp) and year(p.start_date)= year(current_timestamp) or year(p.end_date)= year(current_timestamp))
go 

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Cashback_Wallet_Customer-----------------------
------------------------- Retrieve all cashback transactions related to the wallet of the input customer--------------------------

go
CREATE FUNCTION [Cashback_Wallet_Customer]
(@NID int) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return(select c.* from Cashback c 
inner join Wallet w 
on c.walletID = w.walletID 
where w.nationalID = @NID)
go 




--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Ticket_Account_Customer-----------------------
------------------------- Retrieve the number of technical support tickets that are NOT ‘Resolved’ for each account of the input customer--------------------------

go
CREATE PROCEDURE [Ticket_Account_Customer]
@NID int 

AS
select count(t.ticketID) from Technical_support_ticket t
inner join customer_account a 
on t.mobileNo = a.mobileNo
where t.status <> 'resolved' and a.nationalID = @NID
go


--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Account_Highest_Voucher-----------------------
------------------------- Return the voucher with the highest value for the input account.--------------------------

go
CREATE PROCEDURE [Account_Highest_Voucher]
@mobile_num char(11)  

AS
declare @max int
select @max =  max(v.value) from Voucher v 
where v.mobileNo = @mobile_num 

select v.voucherID from voucher v
where v.mobileNo = @mobile_num and v.value = @max

go


--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Remaining_plan_amount-----------------------
------------------------- Get the remaining amount for a certain plan based on the payment initiated by the input account--------------------------
go
CREATE FUNCTION [Remaining_plan_amount]
(@mobile_num char(11), @plan_name varchar(50)) --Define Function Inputs
RETURNS int -- Define Function Output
AS
Begin
declare @output int, @plan_id int, @payment_id int
Select @plan_id = s.planID, @payment_id= p.paymentID from Service_plan s inner join process_payment pp
on s.planID = pp.planID inner join payment p 
on pp.paymentID = p.paymentID
where s.name = @plan_name and p.mobileNo = @mobile_num and p.status='successful'

set @output = dbo.function_remaining_amount(@payment_id,@plan_id)
return @output
END
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Extra_plan_amount-----------------------
-------------------------Get the extra amount from a payment initiated by the input account for a certain plan--------------------------
go
CREATE FUNCTION [Extra_plan_amount]
(@mobile_num char(11), @plan_name varchar(50)) --Define Function Inputs
RETURNS int -- Define Function Output
AS
Begin
declare @output int, @plan_id int, @payment_id int
Select @plan_id = s.planID, @payment_id= p.paymentID from Service_plan s inner join process_payment pp
on s.planID = pp.planID inner join payment p 
on pp.paymentID = p.paymentID
where s.name = @plan_name and p.mobileNo = @mobile_num and p.status='successful'

set @output = dbo.function_extra_amount(@payment_id,@plan_id)
return @output
END
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Top_Successful_Payments-----------------------
-------------------------Retrieve the top 10 successful payments with highest value for the input account--------------------------
go
CREATE PROCEDURE [Top_Successful_Payments]
@mobile_num char(11)  

AS
select top 10 p.* from Payment p 
where p.mobileNo = @mobile_num
and p.status = 'successful'
order by p.amount desc
go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Subscribed_plans_5_Months-----------------------
-------------------------Retrieve all service plans the input account subscribed to in the past 5 months--------------------------

go
CREATE FUNCTION [Subscribed_plans_5_Months]
(@MobileNo char(11)) --Define Function Inputs
RETURNS Table -- Define Function Output
AS
Return(Select sp.* from Service_plan sp 
inner join Subscription s 
on sp.planID = s.planID
where s.mobileNo = @MobileNo and 
s.subscription_date >= DATEADD(month,-5,CURRENT_TIMESTAMP))
go 

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Initiate_plan_payment-----------------------
-------------------------Initiate an accepted payment for the input account for plan renewal and update the status of the subscription accordingly.--------------------------

go
CREATE PROCEDURE [Initiate_plan_payment]
@mobile_num char(11), @amount decimal(10,1), @payment_method varchar(50),
@plan_id int 

AS
declare @payment_id int
Insert into Payment (amount,date_of_payment,payment_method,status,mobileNo)
values(@amount,CURRENT_TIMESTAMP,@payment_method,'successful',@mobile_num)
SELECT @payment_id = p.paymentID from Payment p    
where p.mobileNo = @mobile_num and p.amount = @amount and p.date_of_payment = CAST(CURRENT_TIMESTAMP AS DATE)
and p.payment_method = @payment_method and p.status = 'successful'
Insert into process_payment(paymentID, planID) values(@payment_id, @plan_id)
if(select remaining_amount from process_payment where planID = @plan_id and paymentID = @payment_id) = 0 
update Subscription
set status = 'active'
where planID = @plan_id and mobileNo = @mobile_num
else
update Subscription
set status = 'onhold'
where planID = @plan_id and mobileNo = @mobile_num

go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Payment_wallet_cashback-----------------------
-------------------------Calculate the amount of cashback that will be returned on the wallet of the customer of the input account from a certain payment--------------------------

go
CREATE PROCEDURE [Payment_wallet_cashback]
@mobile_num char(11), @payment_id int, @benefit_id int 

AS
declare @amount int, @cash_amount int, @wallet_id int 
select @amount = p.amount  from Payment p
where p.paymentID = @payment_id and p.status = 'successful'
set @cash_amount = 0.1 * @amount
select @wallet_id = w.walletID from Wallet w
inner join customer_account a on
w.nationalID = a.nationalID 
where a.mobileNo = @mobile_num

Insert into Cashback(benefitID,walletID,amount,credit_date)
values(@benefit_id,@wallet_id,@cash_amount,current_timestamp)

update Wallet
set current_balance = current_balance + @cash_amount,
last_modified_date = current_timestamp
where walletID = @wallet_id

go


--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Initiate_balance_payment-----------------------
-------------------------Initiate an accepted payment for the input account for balance recharge--------------------------
go
CREATE PROCEDURE [Initiate_balance_payment]
@mobile_num char(11), @amount decimal(10,1), @payment_method varchar(50)

as
Insert into Payment (amount,date_of_payment,payment_method,status,mobileNo)
values(@amount,CURRENT_TIMESTAMP,@payment_method,'successful',@mobile_num)

update customer_account
set balance = balance + @amount
where mobileNo = @mobile_num

go

--//////////////////////////////////////////////////////////////////////////////////////////////////////
------------------------------------------------------------------------------------------------------------
----------------------------------------Redeem_voucher_points-----------------------
------------------------- Redeem a voucher for the input account and update the total points of the account accordingly--------------------------
go
CREATE PROCEDURE [Redeem_voucher_points]
@mobile_num char(11), @voucher_id int 

AS
If (Select v.points from Voucher v 
where v.voucherID = @voucher_id and v.expiry_date >CURRENT_TIMESTAMP ) <= (Select a.points from customer_account a 
where a.mobileNo = @mobile_num) 
begin 
declare @voucher_points int 
select @voucher_points = points from Voucher
where voucherID = @voucher_id
update Voucher
set mobileNo = @mobile_num , redeem_date = current_timestamp 
where voucherID = @voucher_id 

update customer_account
set points = points - @voucher_points
where mobileNo = @mobile_num
end 
else 
print 'no enough points to redeem voucher'

go 


--///////////////////////////////////////////////////////////////////////////////////////////////////
----------------------------------- Executions ------------------------------------------------------
----------------------------------- Views ------------------------------------------------------
----------------------------------- allCustomerAccounts ------------------------------------------------------

Select * from allCustomerAccounts
----------------------------------- allServicePlans ------------------------------------------------------

Select * from allServicePlans
----------------------------------- allBenefits ------------------------------------------------------

Select * from allBenefits
----------------------------------- AccountPayments ------------------------------------------------------

Select * from AccountPayments
-----------------------------------allShops------------------------------------------------------

Select * from allShops
-----------------------------------allResolvedTickets------------------------------------------------------

Select * from allResolvedTickets
-----------------------------------CustomerWallet------------------------------------------------------

Select * from CustomerWallet
-----------------------------------E_shopVouchers------------------------------------------------------

Select * from E_shopVouchers
-----------------------------------PhysicalStoreVouchers------------------------------------------------------

Select * from PhysicalStoreVouchers
-----------------------------------Num_of_cashback------------------------------------------------------

Select * from Num_of_cashback

--------------------Admin Executions--------------------------------------------
-----------------------Account_Plan Procedure----------------------------------
Exec Account_Plan

-----------------Account_Plan_date Table Valued Function--------------
select * from dbo.Account_Plan_date ('2023-01-01',1)

-----------------Account_Usage_Plan function execution-------------------------------------------
select * from Plan_Usage

select * from dbo.Account_Usage_Plan ('01234567895', '2023-05-01')

-------------------Benefits_Account procedure execution---------------------------------------------------------------------------------

Exec Benefits_Account @mobile_num ='01234567891', @plan_id = 1 
-------------------Account_SMS_Offers function execution---------------------------------------------------------------------------------

select * from dbo.Account_SMS_Offers ('01234567891')

-----------------------Account_Payment_Points Procedure execution----------------------------------
Exec Account_Payment_Points @mobile_num ='01234567891'

-------------------[Wallet_Cashback_Amount] function execution---------------------------------------------------------------------------------

declare @result int
set @result = dbo.Wallet_Cashback_Amount(3,3)
print @result

-------------------[Wallet_Transfer_Amount] function execution---------------------------------------------------------------------------------

declare @result int
set @result = dbo.Wallet_Transfer_Amount(1,'','')
print @result

-------------------[Wallet_MobileNo] function execution---------------------------------------------------------------------------------

declare @result bit
set @result = dbo.Wallet_MobileNo('01234567891')
print @result

-----------------------Total_Points_Account Procedure execution----------------------------------
Exec Total_Points_Account @mobile_num ='01234567890'



----------------------------Customer Executions------------------------------------
-------------------[AccountLoginValidation] function execution---------------------------------------------------------------------------------

declare @result bit
set @result = dbo.AccountLoginValidation('01234567414','password1')
print @result

-------------------Consumption function execution---------------------------------------------------------------------------------

select * from dbo.Consumption (1, '2023-01-01','2023-01-31')

-----------------------Unsubscribed_Plans Procedure execution----------------------------------

Exec Unsubscribed_Plans @mobile_num = '01234567890'

-------------------Usage_Plan_CurrentMonth function execution---------------------------------------------------------------------------------

select * from dbo.Usage_Plan_CurrentMonth ('01234567890')

-------------------Cashback_Wallet_Customer function execution---------------------------------------------------------------------------------

select * from dbo.Cashback_Wallet_Customer (3)

-----------------------Ticket_Account_Customer Procedure execution----------------------------------

Exec Ticket_Account_Customer @NID = 1

-----------------------Account_Highest_Voucher Procedure execution----------------------------------

Exec Account_Highest_Voucher @mobile_num = '01234567890'

-------------------Remaining_plan_amount function execution---------------------------------------------------------------------------------

declare @result bit
set @result = dbo.Remaining_plan_amount('Basic Plan','01234567890')
print @result

-------------------Extra_plan_amount function execution---------------------------------------------------------------------------------

declare @result bit
set @result = dbo.Extra_plan_amount('Basic Plan','01234567890')
print @result

-----------------------Top_Successful_Payments Procedure execution----------------------------------

Exec Top_Successful_Payments @mobile_num = '01234567890'

-------------------Subscribed_plans_5_Months function execution---------------------------------------------------------------------------------

select * from dbo.Subscribed_plans_5_Months ('01234567890')

-----------------------Initiate_plan_payment Procedure execution----------------------------------

Exec Initiate_plan_payment @mobile_num = '01234567890', @amount =100, @payment_method = 'cash',
@plan_id = 3
-----------------------Payment_wallet_cashback Procedure execution----------------------------------

Exec Payment_wallet_cashback @mobile_num = '01234567892',@payment_id = 8, @benefit_id = 3

-----------------------Initiate_balance_payment Procedure execution----------------------------------

Exec Initiate_balance_payment @mobile_num = '01234567890', @amount =100, @payment_method = 'cash'

-----------------------Redeem_voucher_points Procedure execution----------------------------------

Exec Redeem_voucher_points @mobile_num = '01234567890', @voucher_id = 3 

