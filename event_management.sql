CREATE DATABASE IF NOT EXISTS event_management;

USE event_management;


-- 1. Customer Table

CREATE TABLE IF NOT EXISTS customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    mobile VARCHAR(15),
    city VARCHAR(50)
);


-- 2. Organizer Table

CREATE TABLE IF NOT EXISTS organizer (
    organizer_id INT PRIMARY KEY AUTO_INCREMENT,
    organizer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    mobile VARCHAR(15)
);


-- 3. Venue Table

CREATE TABLE IF NOT EXISTS venue (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    capacity INT,
    price DECIMAL(10,2)
);


-- 4. Event Table

CREATE TABLE IF NOT EXISTS event (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    event_name VARCHAR(100) NOT NULL,
    event_type VARCHAR(50),
    event_date DATE,
    organizer_id INT,
    venue_id INT,
    FOREIGN KEY (organizer_id)
        REFERENCES organizer(organizer_id),
    FOREIGN KEY (venue_id)
        REFERENCES venue(venue_id)
);


-- 5. Booking Table

CREATE TABLE IF NOT EXISTS booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    event_id INT,
    booking_date DATE,
    number_of_tickets INT,
    total_amount DECIMAL(10,2),
    booking_status VARCHAR(20) DEFAULT 'Confirmed',
    FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    FOREIGN KEY (event_id)
        REFERENCES event(event_id)
);


-- 6. Payment Table

CREATE TABLE IF NOT EXISTS payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_date DATE,
    payment_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_method VARCHAR(30),
    FOREIGN KEY (booking_id)
        REFERENCES booking(booking_id)
);


-- 7. Refund Table

CREATE TABLE IF NOT EXISTS refund (
    refund_id INT PRIMARY KEY AUTO_INCREMENT,
    payment_id INT,
    refund_date DATE,
    refund_amount DECIMAL(10,2),
    refund_status VARCHAR(20),
    FOREIGN KEY (payment_id)
        REFERENCES payment(payment_id)
);


-- Display all tables

SHOW TABLES;

-- CUSTOMER DATA

INSERT INTO customer
(customer_id, customer_name, email, mobile, city)
VALUES
(1, 'Rafi', 'rafi@gmail.com', '9876543210', 'Anantapur'),
(2, 'Rahul', 'rahul@gmail.com', '9876543211', 'Hyderabad'),
(3, 'Kiran', 'kiran@gmail.com', '9876543212', 'Bangalore'),
(4, 'Arjun', 'arjun@gmail.com', '9876543213', 'Chennai'),
(5, 'Priya', 'priya@gmail.com', '9876543214', 'Vijayawada');


-- ORGANIZER DATA

INSERT INTO organizer
(organizer_id, organizer_name, email, mobile)
VALUES
(1, 'Suresh Events', 'suresh@gmail.com', '9876500001'),
(2, 'Dream Events', 'dream@gmail.com', '9876500002'),
(3, 'Royal Events', 'royal@gmail.com', '9876500003'),
(4, 'Star Events', 'star@gmail.com', '9876500004'),
(5, 'Grand Events', 'grand@gmail.com', '9876500005');


-- VENUE DATA

INSERT INTO venue
(venue_id, venue_name, location, capacity, price)
VALUES
(1, 'Grand Palace', 'Hyderabad', 1000, 50000),
(2, 'Royal Convention', 'Bangalore', 800, 40000),
(3, 'City Function Hall', 'Anantapur', 500, 20000),
(4, 'Green Garden', 'Chennai', 600, 30000),
(5, 'Diamond Hall', 'Vijayawada', 700, 35000);


-- EVENT DATA

INSERT INTO event
(event_id, event_name, event_type, event_date, organizer_id, venue_id)
VALUES
(1, 'Music Festival', 'Music', '2026-12-15', 1, 1),
(2, 'Tech Conference', 'Technology', '2026-12-20', 2, 2),
(3, 'Wedding Ceremony', 'Wedding', '2026-12-25', 3, 3),
(4, 'Food Festival', 'Food', '2027-01-05', 4, 4),
(5, 'Sports Meet', 'Sports', '2027-01-10', 5, 5);


-- BOOKING DATA

INSERT INTO booking
(booking_id, customer_id, event_id, booking_date,
 number_of_tickets, total_amount, booking_status)
VALUES
(1, 1, 1, '2026-11-20', 2, 2000, 'Confirmed'),
(2, 2, 2, '2026-11-21', 3, 4500, 'Confirmed'),
(3, 3, 3, '2026-11-22', 2, 3000, 'Confirmed'),
(4, 4, 4, '2026-11-23', 4, 4000, 'Confirmed'),
(5, 5, 5, '2026-11-24', 3, 3600, 'Confirmed');


-- PAYMENT DATA

INSERT INTO payment
(payment_id, booking_id, payment_date,
 payment_amount, payment_status, payment_method)
VALUES
(1, 1, '2026-11-20', 2000, 'Completed', 'UPI'),
(2, 2, '2026-11-21', 4500, 'Completed', 'Card'),
(3, 3, '2026-11-22', 3000, 'Pending', 'UPI'),
(4, 4, '2026-11-23', 4000, 'Completed', 'Cash'),
(5, 5, '2026-11-24', 3600, 'Pending', 'Card');


-- VERIFY SAMPLE DATA

SELECT * FROM customer;
SELECT * FROM organizer;
SELECT * FROM venue;
SELECT * FROM event;
SELECT * FROM booking;
SELECT * FROM payment;

DROP PROCEDURE IF EXISTS create_booking;

DELIMITER //

CREATE PROCEDURE create_booking(
    IN p_customer_id INT,
    IN p_event_id INT,
    IN p_tickets INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE v_capacity INT;
    DECLARE v_booked INT DEFAULT 0;

    IF NOT EXISTS (
        SELECT 1 FROM customer
        WHERE customer_id = p_customer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer not found';

    ELSEIF NOT EXISTS (
        SELECT 1 FROM event
        WHERE event_id = p_event_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event not found';

    ELSEIF p_tickets IS NULL OR p_tickets <= 0
        OR p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking details';

    ELSE
        SELECT v.capacity
        INTO v_capacity
        FROM event e
        JOIN venue v ON e.venue_id = v.venue_id
        WHERE e.event_id = p_event_id;

        SELECT COALESCE(SUM(number_of_tickets), 0)
        INTO v_booked
        FROM booking
        WHERE event_id = p_event_id
        AND booking_status = 'Confirmed';

        IF v_booked + p_tickets > v_capacity THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Venue capacity exceeded';

        ELSE
            INSERT INTO booking
            (customer_id, event_id, booking_date,
             number_of_tickets, total_amount, booking_status)
            VALUES
            (p_customer_id, p_event_id, CURDATE(),
             p_tickets, p_amount, 'Confirmed');
        END IF;
    END IF;
END //

DELIMITER ;

DROP PROCEDURE IF EXISTS make_payment;

DELIMITER //

CREATE PROCEDURE make_payment(
    IN p_booking_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_method VARCHAR(30)
)
BEGIN
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);
    DECLARE v_status VARCHAR(20);

    IF NOT EXISTS (
        SELECT 1 FROM booking
        WHERE booking_id = p_booking_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking not found';

    ELSE
        SELECT total_amount, booking_status
        INTO v_total, v_status
        FROM booking
        WHERE booking_id = p_booking_id;

        IF v_status = 'Cancelled' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Booking is cancelled';

        ELSEIF p_amount IS NULL OR p_amount <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid payment amount';

        ELSE
            SELECT COALESCE(SUM(payment_amount), 0)
            INTO v_paid
            FROM payment
            WHERE booking_id = p_booking_id
            AND payment_status = 'Completed';

            IF v_paid + p_amount > v_total THEN
                SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Payment exceeds booking amount';

            ELSE
                INSERT INTO payment
                (booking_id, payment_date, payment_amount,
                 payment_status, payment_method)
                VALUES
                (p_booking_id, CURDATE(), p_amount,
                 'Completed', p_method);
            END IF;
        END IF;
    END IF;
END //

DELIMITER ;
SHOW PROCEDURE STATUS
WHERE Db = 'event_management';
DROP PROCEDURE IF EXISTS cancel_booking;

DELIMITER //

CREATE PROCEDURE cancel_booking(
    IN p_booking_id INT
)
BEGIN
    DECLARE v_status VARCHAR(20);

    SELECT booking_status
    INTO v_status
    FROM booking
    WHERE booking_id = p_booking_id;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking not found';

    ELSEIF v_status = 'Cancelled' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking already cancelled';

    ELSE
        UPDATE booking
        SET booking_status = 'Cancelled'
        WHERE booking_id = p_booking_id;
    END IF;
END //

DELIMITER ;
DROP PROCEDURE IF EXISTS process_refund;

DELIMITER //

CREATE PROCEDURE process_refund(
    IN p_payment_id INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE v_booking_id INT;
    DECLARE v_payment_amount DECIMAL(10,2);
    DECLARE v_payment_status VARCHAR(20);
    DECLARE v_booking_status VARCHAR(20);
    DECLARE v_refunded DECIMAL(10,2);

    IF NOT EXISTS (
        SELECT 1 FROM payment
        WHERE payment_id = p_payment_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment not found';

    ELSE
        SELECT booking_id, payment_amount, payment_status
        INTO v_booking_id, v_payment_amount, v_payment_status
        FROM payment
        WHERE payment_id = p_payment_id;

        SELECT booking_status
        INTO v_booking_status
        FROM booking
        WHERE booking_id = v_booking_id;

        SELECT COALESCE(SUM(refund_amount), 0)
        INTO v_refunded
        FROM refund
        WHERE payment_id = p_payment_id
        AND refund_status = 'Completed';

        IF v_booking_status <> 'Cancelled' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Booking is not cancelled';

        ELSEIF v_payment_status <> 'Completed' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment is not completed';

        ELSEIF p_amount IS NULL OR p_amount <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid refund amount';

        ELSEIF v_refunded + p_amount > v_payment_amount THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Refund exceeds amount paid';

        ELSE
            INSERT INTO refund
            (payment_id, refund_date, refund_amount, refund_status)
            VALUES
            (p_payment_id, CURDATE(), p_amount, 'Completed');
        END IF;
    END IF;
END //

DELIMITER ;
DROP TRIGGER IF EXISTS validate_payment;

DELIMITER //

CREATE TRIGGER validate_payment
BEFORE INSERT ON payment
FOR EACH ROW
BEGIN
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);
    DECLARE v_status VARCHAR(20);

    IF NEW.payment_amount IS NULL OR NEW.payment_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment amount';
    END IF;

    SELECT total_amount, booking_status
    INTO v_total, v_status
    FROM booking
    WHERE booking_id = NEW.booking_id;

    IF v_status = 'Cancelled' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot pay for cancelled booking';
    END IF;

    SELECT COALESCE(SUM(payment_amount), 0)
    INTO v_paid
    FROM payment
    WHERE booking_id = NEW.booking_id
    AND payment_status = 'Completed';

    IF NEW.payment_status = 'Completed'
       AND v_paid + NEW.payment_amount > v_total THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment exceeds booking amount';
    END IF;
END //

DELIMITER ;
SHOW PROCEDURE STATUS
WHERE Db = 'event_management';

SHOW TRIGGERS;
CREATE OR REPLACE VIEW booking_details AS
SELECT
    b.booking_id,
    c.customer_name,
    e.event_name,
    v.venue_name,
    b.booking_date,
    b.number_of_tickets,
    b.total_amount,
    b.booking_status
FROM booking b
JOIN customer c ON b.customer_id = c.customer_id
JOIN event e ON b.event_id = e.event_id
JOIN venue v ON e.venue_id = v.venue_id;
CREATE OR REPLACE VIEW payment_details AS
SELECT
    p.payment_id,
    p.booking_id,
    c.customer_name,
    p.payment_amount,
    p.payment_date,
    p.payment_method,
    p.payment_status
FROM payment p
JOIN booking b ON p.booking_id = b.booking_id
JOIN customer c ON b.customer_id = c.customer_id;
CREATE OR REPLACE VIEW event_revenue AS
SELECT
    e.event_name,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.payment_amount
            ELSE 0
        END
    ), 0) AS total_revenue
FROM event e
LEFT JOIN booking b ON e.event_id = b.event_id
LEFT JOIN payment p ON b.booking_id = p.booking_id
GROUP BY e.event_id, e.event_name;
CREATE OR REPLACE VIEW refund_details AS
SELECT
    r.refund_id,
    p.payment_id,
    p.booking_id,
    c.customer_name,
    r.refund_amount,
    r.refund_date,
    r.refund_status
FROM refund r
JOIN payment p ON r.payment_id = p.payment_id
JOIN booking b ON p.booking_id = b.booking_id
JOIN customer c ON b.customer_id = c.customer_id;
-- 1. Complete Booking Report

SELECT * FROM booking_details;


-- 2. Event-wise Revenue Report

SELECT * FROM event_revenue;


-- 3. Most Popular Events

SELECT
    e.event_name,
    SUM(b.number_of_tickets) AS total_tickets
FROM event e
JOIN booking b ON e.event_id = b.event_id
WHERE b.booking_status = 'Confirmed'
GROUP BY e.event_id, e.event_name
ORDER BY total_tickets DESC;


-- 4. Customer Booking History

SELECT
    c.customer_name,
    COUNT(b.booking_id) AS total_bookings,
    COALESCE(SUM(b.total_amount), 0) AS total_booking_amount
FROM customer c
LEFT JOIN booking b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 5. Pending Payment Report

SELECT
    b.booking_id,
    c.customer_name,
    e.event_name,
    b.total_amount,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.payment_amount
            ELSE 0
        END
    ), 0) AS amount_paid,
    b.total_amount - COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.payment_amount
            ELSE 0
        END
    ), 0) AS remaining_amount
FROM booking b
JOIN customer c ON b.customer_id = c.customer_id
JOIN event e ON b.event_id = e.event_id
LEFT JOIN payment p ON b.booking_id = p.booking_id
WHERE b.booking_status = 'Confirmed'
GROUP BY b.booking_id, c.customer_name, e.event_name, b.total_amount
HAVING remaining_amount > 0;
DROP PROCEDURE IF EXISTS cancel_booking;

DELIMITER //

CREATE PROCEDURE cancel_booking(
    IN p_booking_id INT
)
BEGIN
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_status VARCHAR(20);

    SELECT COUNT(*)
    INTO v_count
    FROM booking
    WHERE booking_id = p_booking_id;

    IF v_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking not found';

    ELSE
        SELECT booking_status
        INTO v_status
        FROM booking
        WHERE booking_id = p_booking_id;

        IF v_status = 'Cancelled' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Booking already cancelled';

        ELSE
            UPDATE booking
            SET booking_status = 'Cancelled'
            WHERE booking_id = p_booking_id;
        END IF;
    END IF;
END //

DELIMITER ;
CREATE DATABASE IF NOT EXISTS event_management;
USE event_management;
CREATE DATABASE IF NOT EXISTS event_management_test;
USE event_management_test;
