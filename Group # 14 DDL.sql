-- Host Account
CREATE TABLE Host_Account (
  host_id INTEGER PRIMARY KEY,
  username VARCHAR(100),
  password VARCHAR(100),
  email VARCHAR(200),
  phone_number VARCHAR(15),
  first_name VARCHAR(30),
  last_name VARCHAR(30),
  address TEXT,
  description TEXT,
  date_created DATE
);

-- Guest Account
CREATE TABLE Guest_Account (
  guest_id INTEGER PRIMARY KEY,
  username VARCHAR(100),
  password VARCHAR(100),
  email VARCHAR(200),
  phone_number VARCHAR(15),
  first_name VARCHAR(30),
  last_name VARCHAR(30),
  address TEXT,
  date_created DATE
);

-- Location
CREATE TABLE Location (
  location_id INTEGER PRIMARY KEY,
  host_id INTEGER,
  address_line VARCHAR(225),
  city VARCHAR(100),
  state_province VARCHAR(20),
  postal_code VARCHAR(100),
  country VARCHAR(100),
  FOREIGN KEY (host_id) REFERENCES Host_Account(host_id)
);

-- Property Type
CREATE TABLE Property_Type (
  property_type_id INTEGER PRIMARY KEY,
  type_name VARCHAR(100),
  description TEXT
);

-- Amenity
CREATE TABLE Amenity (
  amenity_id INTEGER PRIMARY KEY,
  property_id INTEGER,
  property_type_id INTEGER,
  name VARCHAR(100),
  description TEXT,
  icon_url TEXT,
  FOREIGN KEY (property_id) REFERENCES Property(property_id),
  FOREIGN KEY (property_type_id) REFERENCES Property_Type(property_type_id)
);

-- Property
CREATE TABLE Property (
  property_id INTEGER PRIMARY KEY,
  host_id INTEGER,
  property_type_id INTEGER,
  location_id INTEGER,
  amenity_id INTEGER,
  title VARCHAR(100),
  description TEXT,
  fees DECIMAL(10,2),
  price_per_night DECIMAL(10,2),
  max_number_guest INTEGER,
  max_number_rooms INTEGER,
  FOREIGN KEY (host_id) REFERENCES Host_Account(host_id),
  FOREIGN KEY (property_type_id) REFERENCES Property_Type(property_type_id),
  FOREIGN KEY (location_id) REFERENCES Location(location_id),
  FOREIGN KEY (amenity_id) REFERENCES Amenity(amenity_id)
);

-- Experience
CREATE TABLE Experience (
  experience_id INTEGER PRIMARY KEY,
  host_id INTEGER,
  location_id INTEGER,
  title VARCHAR(50),
  description TEXT,
  price DECIMAL(10,2),
  duration_days INTEGER,
  available_dates DATE,
  max_number_guest INTEGER,
  FOREIGN KEY (host_id) REFERENCES Host_Account(host_id),
  FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

-- Booking Experience
CREATE TABLE Booking_Experience (
  booking_id INTEGER PRIMARY KEY,
  experience_id INTEGER,
  guest_id INTEGER,
  booking_date DATE,
  experience_date DATE,
  price DECIMAL(10,2),
  status VARCHAR(20),
  FOREIGN KEY (experience_id) REFERENCES Experience(experience_id),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id)
);

-- Reservation
CREATE TABLE Reservation (
  reservation_id INTEGER PRIMARY KEY,
  property_id INTEGER,
  guest_id INTEGER,
  start_date DATE,
  end_date DATE,
  total_price DECIMAL(10,2),
  status VARCHAR(20),
  FOREIGN KEY (property_id) REFERENCES Property(property_id),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id)
);

-- Booking History
CREATE TABLE Booking_History (
  guest_id INTEGER,
  reservation_id INTEGER,
  status VARCHAR(20),
  review_left BIT,
  PRIMARY KEY (guest_id, reservation_id),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id),
  FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);

-- Payment
CREATE TABLE Payment (
  payment_id INTEGER PRIMARY KEY,
  guest_id INTEGER,
  transaction_id INTEGER,
  payment_method VARCHAR(100),
  card_number VARCHAR(19),
  date DATE,
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id)
);

-- Rules
CREATE TABLE Rules (
  rule_id INTEGER PRIMARY KEY,
  property_id INTEGER,
  property_type_id INTEGER,
  rule_description TEXT,
  rule_type VARCHAR(50),
  enforcement_level VARCHAR(20),
  FOREIGN KEY (property_id) REFERENCES Property(property_id),
  FOREIGN KEY (property_type_id) REFERENCES Property_Type(property_type_id)
);

-- Cancellations
CREATE TABLE Cancellations (
  cancellation_id INTEGER PRIMARY KEY,
  guest_id INTEGER,
  host_id INTEGER,
  canceled_by VARCHAR(50),
  cancellation_reason TEXT,
  date_cancellation DATETIME,
  penalty_amount DECIMAL(10,2),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id),
  FOREIGN KEY (host_id) REFERENCES Host_Account(host_id)
);

-- Message
CREATE TABLE Message (
  message_id INTEGER PRIMARY KEY,
  guest_id INTEGER,
  host_id INTEGER,
  reservation_id INTEGER,
  message_text VARCHAR(100),
  time_stamp DATETIME,
  read_status VARCHAR(20),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id),
  FOREIGN KEY (host_id) REFERENCES Host_Account(host_id),
  FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);

-- Review
CREATE TABLE Review (
  review_id INTEGER PRIMARY KEY,
  property_id INTEGER,
  guest_id INTEGER,
  rating INTEGER,
  comment TEXT,
  date_review DATETIME,
  FOREIGN KEY (property_id) REFERENCES Property(property_id),
  FOREIGN KEY (guest_id) REFERENCES Guest_Account(guest_id)
);

