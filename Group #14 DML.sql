-- Disable foreign key checks
set foreign_key_checks = 0;

-- Property Types
insert into propertytype values
(1, 'Apartment', 'Urban living'),
(2, 'House', 'Full home'),
(3, 'Villa', 'Luxury estate');

-- Hosts
insert into hostaccount values
(1, 'ny_host', 'pass1', 'ny@example.com', '2125551111', 'John', 'Smith', '123 NYC St', 'NY Expert', '2020-01-01'),
(2, 'ca_host', 'pass2', 'ca@example.com', '4155552222', 'Maria', 'Garcia', '456 CA Rd', 'CA Specialist', '2021-02-01'),
(3, 'fl_host', 'pass3', 'fl@example.com', '3055553333', 'Bob', 'Lee', '789 FL Ave', 'FL Manager', '2022-03-01'),
(4, 'hi_host', 'pass4', 'hi@example.com', '8085554444', 'Leilani', 'Kai', '321 HI Blvd', 'HI Host', '2023-04-01');

-- Locations
insert into location values
(1, 1, '100 Manhattan', 'New York', 'NY', '10001', 'USA'),
(2, 2, '200 Malibu', 'Malibu', 'CA', '90210', 'USA'),
(3, 3, '300 Miami', 'Miami', 'FL', '33101', 'USA'),
(4, 4, '400 Honolulu', 'Honolulu', 'HI', '96815', 'USA');

-- Properties
insert into property values
(1, 1, 1, 1, 1, 'NY Loft', 'City views', 50.00, 200.00, 4, 2),
(2, 2, 2, 2, 1, 'CA Beach House', 'Oceanfront', 100.00, 500.00, 6, 3),
(3, 3, 3, 3, 1, 'FL Villa', 'Pool & spa', 150.00, 700.00, 8, 4),
(4, 4, 3, 4, 1, 'HI Paradise', 'Beach access', 200.00, 1000.00, 10, 5);

-- Guests
insert into guestaccount values
(1, 'guest1', 'gpass1', 'guest1@example.com', '5551112222', 'Alice', 'Johnson', 'Miami, FL', '2023-01-01'),
(2, 'guest2', 'gpass2', 'guest2@example.com', '5552223333', 'David', 'Lee', 'Chicago, IL', '2024-03-15'),
(3, 'guest3', 'gpass3', 'guest3@example.com', '5553334444', 'Sarah', 'Wilson', 'NY, NY', '2024-04-01'),
(4, 'guest4', 'gpass4', 'guest4@example.com', '5554445555', 'Carlos', 'Gomez', 'Miami, FL', '2022-12-01');

-- Reservations (Current date: 2025-04-25)
insert into reservation values
-- NY 2024 bookings (Query 1)
(101, 1, 3, '2024-06-01', '2024-06-07', 1400.00, 'completed'),
(102, 1, 3, '2024-07-15', '2024-07-22', 1400.00, 'completed'),

-- FL guest with 4+ orders (Query 10)
(201, 3, 1, '2024-05-01', '2024-05-08', 4900.00, 'completed'),
(202, 3, 1, '2024-06-01', '2024-06-08', 4900.00, 'completed'),
(203, 3, 1, '2024-07-01', '2024-07-08', 4900.00, 'completed'),
(204, 3, 1, '2024-08-01', '2024-08-08', 4900.00, 'completed'),

-- CA summer 2024 revenue (Query 4)
(301, 2, 2, '2024-06-15', '2024-06-22', 3500.00, 'completed'),
(302, 2, 3, '2024-07-01', '2024-07-08', 3500.00, 'completed'),

-- HI recent bookings for discounts (Query 8)
(401, 4, 2, '2025-02-01', '2025-02-08', 7000.00, 'completed'),
(402, 4, 3, '2025-03-01', '2025-03-08', 7000.00, 'pending'),

-- Lapsed customer (Query 9)
(501, 1, 4, '2023-12-10', '2023-12-17', 1400.00, 'completed');

-- Complaints for Host 1 (Query 3)
insert into cancellations values
(1, 1, 1, 'host', 'Damage', '2024-11-25', 200.00),
(2, 2, 1, 'host', 'Noise', '2025-01-10', 150.00),
(3, 3, 1, 'host', 'Pets', '2025-02-15', 300.00),
(4, 4, 1, 'host', 'Late', '2025-03-20', 100.00);

set foreign_key_checks = 1;
