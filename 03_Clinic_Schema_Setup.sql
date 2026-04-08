-- CLINICS
CREATE TABLE clinics (
    cid TEXT,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

-- CUSTOMERS
CREATE TABLE customers (
    uid TEXT,
    name TEXT,
    mobile TEXT
);

-- CLINIC SALES
CREATE TABLE clinic_sales (
    oid TEXT,
    uid TEXT,
    cid TEXT,
    amount REAL,
    datetime TEXT,
    sales_channel TEXT
);

-- EXPENSES
CREATE TABLE expenses (
    eid TEXT,
    cid TEXT,
    description TEXT,
    amount REAL,
    datetime TEXT
);


-- INSERT DATA

INSERT INTO clinics VALUES
('c1','City Clinic','Hyderabad','Telangana','India'),
('c2','Health Plus','Mumbai','Maharashtra','India'),
('c3','Care Clinic','Delhi','Delhi','India');

INSERT INTO customers VALUES
('u1','John','9999999991'),
('u2','Alice','9999999992'),
('u3','Bob','9999999993');

INSERT INTO clinic_sales VALUES
('o1','u1','c1',2000,'2021-10-05 10:00:00','online'),
('o2','u2','c1',3000,'2021-10-10 11:00:00','offline'),
('o3','u3','c2',4000,'2021-11-15 12:00:00','online'),
('o4','u1','c3',2500,'2021-11-20 13:00:00','offline'),
('o5','u2','c2',3500,'2021-10-25 14:00:00','online');

INSERT INTO expenses VALUES
('e1','c1','rent',1000,'2021-10-05 09:00:00'),
('e2','c1','salary',1500,'2021-10-10 09:00:00'),
('e3','c2','rent',2000,'2021-11-15 09:00:00'),
('e4','c3','equipment',1200,'2021-11-20 09:00:00'),
('e5','c2','salary',1800,'2021-10-25 09:00:00');