--USERS TABLE
CREATE TABLE users (
  user_id VARCHAR(50) PRIMARY KEY,
  name VARCHAR(100),
  phone_number VARCHAR(15),
  mail_id VARCHAR(100),
  billing_address VARCHAR(255)
);
--BOOKINGS TABLE
CREATE TABLE bookings (
  booking_id VARCHAR(50) PRIMARY KEY,
  booking_date TIMESTAMP,
  room_no VARCHAR(50),
  user_id VARCHAR(50),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);
--ITEMS TABLE
CREATE TABLE items (
  item_id VARCHAR(50) PRIMARY KEY,
  item_name VARCHAR(100),
  item_rate DECIMAL(10, 2)
);
--BOOKING COMMERCIALS TABLE
CREATE TABLE booking_commercials (
  id VARCHAR(50) PRIMARY KEY,
  booking_id VARCHAR(50),
  bill_id VARCHAR(50),
  bill_date TIMESTAMP,
  item_id VARCHAR(50),
  item_quantity DECIMAL(10, 2),
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
  FOREIGN KEY (item_id) REFERENCES items(item_id)
);
--USERS
INSERT INTO
  users
VALUES
  (
    'u1',
    'John Doe',
    '9876543210',
    'john@example.com',
    'ABC Street'
  ),
  (
    'u2',
    'Alice',
    '9123456780',
    'alice@example.com',
    'XYZ Street'
  );
--BOOKINGS
INSERT INTO
  bookings
VALUES
  ('b1', '2021-11-10 10:00:00', 'R101', 'u1'),
  ('b2', '2021-11-15 12:00:00', 'R102', 'u1'),
  ('b3', '2021-10-05 09:30:00', 'R103', 'u2');
--ITEMS
INSERT INTO
  items
VALUES
  ('i1', 'Tawa Paratha', 20),
  ('i2', 'Mix Veg', 80),
  ('i3', 'Tea', 10);
--BOOKING COMMERCIALS
INSERT INTO
  booking_commercials
VALUES
  (
    'c1',
    'b1',
    'bill1',
    '2021-11-10 11:00:00',
    'i1',
    2
  ),
  (
    'c2',
    'b1',
    'bill1',
    '2021-11-10 11:00:00',
    'i2',
    1
  ),
  (
    'c3',
    'b2',
    'bill2',
    '2021-11-15 13:00:00',
    'i3',
    5
  ),
  (
    'c4',
    'b3',
    'bill3',
    '2021-10-05 10:00:00',
    'i2',
    20
  );