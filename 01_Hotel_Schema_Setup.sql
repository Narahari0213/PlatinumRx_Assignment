-- CREATE TABLES

CREATE TABLE users (
    user_id TEXT,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id TEXT,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

CREATE TABLE booking_commercials (
    id TEXT,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL
);

CREATE TABLE items (
    item_id TEXT,
    item_name TEXT,
    item_rate REAL
);


-- INSERT DATA

INSERT INTO users VALUES
('u1','John Doe','9999999991','john@mail.com','Hyderabad'),
('u2','Alice','9999999992','alice@mail.com','Mumbai'),
('u3','Bob','9999999993','bob@mail.com','Delhi'),
('u4','Charlie','9999999994','charlie@mail.com','Chennai');

INSERT INTO bookings VALUES
('b1','2021-10-05 10:00:00','r101','u1'),
('b2','2021-10-10 12:00:00','r102','u2'),
('b3','2021-11-15 09:30:00','r103','u1'),
('b4','2021-11-20 11:00:00','r104','u3'),
('b5','2021-10-25 14:00:00','r105','u4'),
('b6','2021-11-28 16:00:00','r106','u2');

INSERT INTO items VALUES
('i1','Tawa Paratha',20),
('i2','Mix Veg',80),
('i3','Paneer Butter Masala',150),
('i4','Dal Fry',60),
('i5','Rice',50);

INSERT INTO booking_commercials VALUES
('c1','b1','bill1','2021-10-05 12:00:00','i1',5),
('c2','b1','bill1','2021-10-05 12:00:00','i2',3),
('c3','b2','bill2','2021-10-10 13:00:00','i3',4),
('c4','b2','bill2','2021-10-10 13:00:00','i4',2),
('c5','b3','bill3','2021-11-15 10:00:00','i1',10),
('c6','b3','bill3','2021-11-15 10:00:00','i5',5),
('c7','b4','bill4','2021-11-20 12:00:00','i2',6),
('c8','b4','bill4','2021-11-20 12:00:00','i3',3),
('c9','b5','bill5','2021-10-25 15:00:00','i4',8),
('c10','b5','bill5','2021-10-25 15:00:00','i5',6),
('c11','b6','bill6','2021-11-28 17:00:00','i3',7),
('c12','b6','bill6','2021-11-28 17:00:00','i1',4);