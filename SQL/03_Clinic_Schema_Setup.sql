-- Create Clinics Table
CREATE TABLE clinics (
  cid VARCHAR(20) PRIMARY KEY,
  clinic_name VARCHAR(100),
  city VARCHAR(50),
  state VARCHAR(50),
  country VARCHAR(50)
);

-- Create Customer Table
CREATE TABLE customer (
  uid VARCHAR(20) PRIMARY KEY,
  name VARCHAR(100),
  mobile VARCHAR(15)
);

-- Create Clinic Sales Table
CREATE TABLE clinic_sales (
  oid VARCHAR(20) PRIMARY KEY,
  uid VARCHAR(20),
  cid VARCHAR(20),
  amount DECIMAL(10, 2),
  datetime DATETIME,
  sales_channel VARCHAR(50),
  FOREIGN KEY (uid) REFERENCES customer(uid),
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Create Expenses Table
CREATE TABLE expenses (
  eid VARCHAR(20) PRIMARY KEY,
  cid VARCHAR(20),
  description VARCHAR(255),
  amount DECIMAL(10, 2),
  datetime DATETIME,
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Insert Clinics
INSERT INTO
  clinics
VALUES
  (
    'cnc-0100001',
    'XYZ Clinic',
    'Hyderabad',
    'Telangana',
    'India'
  ),
  (
    'cnc-0100002',
    'ABC Clinic',
    'Bangalore',
    'Karnataka',
    'India'
  );

-- Insert Customers
INSERT INTO
  customer
VALUES
  ('usr-001', 'John Doe', '9876543210'),
  ('usr-002', 'Jane Smith', '9123456780');

-- Insert Clinic Sales
INSERT INTO
  clinic_sales
VALUES
  (
    'ord-001',
    'usr-001',
    'cnc-0100001',
    25000,
    '2021-10-10 10:30:00',
    'online'
  ),
  (
    'ord-002',
    'usr-002',
    'cnc-0100001',
    15000,
    '2021-10-15 11:00:00',
    'offline'
  ),
  (
    'ord-003',
    'usr-001',
    'cnc-0100002',
    30000,
    '2021-10-20 09:00:00',
    'online'
  );

-- Insert Expenses
INSERT INTO
  expenses
VALUES
  (
    'exp-001',
    'cnc-0100001',
    'Supplies',
    5000,
    '2021-10-10 08:00:00'
  ),
  (
    'exp-002',
    'cnc-0100002',
    'Maintenance',
    8000,
    '2021-10-12 07:00:00'
  );