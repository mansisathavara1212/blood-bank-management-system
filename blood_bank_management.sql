REM   Script: blood_bank_management
REM   a blood bank management system

-- STEP: 1.null



CREATE TABLE DONOR (
    donor_id NUMBER PRIMARY KEY,
    donor_name VARCHAR2(50) NOT NULL,
    age NUMBER CHECK (age >= 18),
    gender VARCHAR2(10),
    blood_group VARCHAR2(3) NOT NULL,
    phone VARCHAR2(15) UNIQUE,
    city VARCHAR2(40)
);




-- STEP: 2.null



CREATE TABLE DONATION (
    donation_id NUMBER PRIMARY KEY,
    donor_id NUMBER NOT NULL,
    donation_date DATE DEFAULT SYSDATE,
    quantity_ml NUMBER CHECK (quantity_ml > 0),
    CONSTRAINT fk_donation_donor
        FOREIGN KEY (donor_id) REFERENCES DONOR(donor_id)
);




-- STEP: 3.null



CREATE TABLE HOSPITAL (
    hospital_id NUMBER PRIMARY KEY,
    hospital_name VARCHAR2(80) NOT NULL,
    city VARCHAR2(40),
    phone VARCHAR2(15)
);




-- STEP: 4.null



CREATE TABLE BLOOD_UNIT (
    unit_id NUMBER PRIMARY KEY,
    donation_id NUMBER NOT NULL,
    blood_group VARCHAR2(3) NOT NULL,
    expiry_date DATE NOT NULL,
    status VARCHAR2(15) DEFAULT 'AVAILABLE'
        CHECK (status IN ('AVAILABLE', 'ALLOCATED', 'EXPIRED')),
    CONSTRAINT fk_unit_donation
        FOREIGN KEY (donation_id) REFERENCES DONATION(donation_id)
);




-- STEP: 5.null



CREATE TABLE DONOR (
    donor_id NUMBER PRIMARY KEY,
    donor_name VARCHAR2(50) NOT NULL,
    age NUMBER CHECK (age >= 18),
    gender VARCHAR2(10),
    blood_group VARCHAR2(3) NOT NULL,
    phone VARCHAR2(15) UNIQUE,
    city VARCHAR2(40)
);




-- STEP: 6.null



CREATE TABLE DONATION (
    donation_id NUMBER PRIMARY KEY,
    donor_id NUMBER NOT NULL,
    donation_date DATE DEFAULT SYSDATE,
    quantity_ml NUMBER CHECK (quantity_ml > 0),
    CONSTRAINT fk_donation_donor
        FOREIGN KEY (donor_id) REFERENCES DONOR(donor_id)
);




-- STEP: 7.null



CREATE TABLE BLOOD_UNIT (
    unit_id NUMBER PRIMARY KEY,
    donation_id NUMBER NOT NULL,
    blood_group VARCHAR2(3) NOT NULL,
    expiry_date DATE NOT NULL,
    status VARCHAR2(15) DEFAULT 'AVAILABLE'
        CHECK (status IN ('AVAILABLE', 'ALLOCATED', 'EXPIRED')),
    CONSTRAINT fk_unit_donation
        FOREIGN KEY (donation_id) REFERENCES DONATION(donation_id)
);




-- STEP: 8.null



CREATE TABLE HOSPITAL (
    hospital_id NUMBER PRIMARY KEY,
    hospital_name VARCHAR2(80) NOT NULL,
    city VARCHAR2(40),
    phone VARCHAR2(15)
);




-- STEP: 9.null



CREATE TABLE RECIPIENT (
    recipient_id NUMBER PRIMARY KEY,
    recipient_name VARCHAR2(50) NOT NULL,
    age NUMBER CHECK (age > 0),
    blood_group VARCHAR2(3) NOT NULL,
    hospital_id NUMBER,
    CONSTRAINT fk_recipient_hospital
        FOREIGN KEY (hospital_id) REFERENCES HOSPITAL(hospital_id)
);




-- STEP: 10.null



CREATE TABLE REQUEST_ALLOCATION (
    allocation_id NUMBER PRIMARY KEY,
    request_id NUMBER NOT NULL,
    unit_id NUMBER NOT NULL,
    allocation_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_allocation_request
        FOREIGN KEY (request_id) REFERENCES BLOOD_REQUEST(request_id),
    CONSTRAINT fk_allocation_unit
        FOREIGN KEY (unit_id) REFERENCES BLOOD_UNIT(unit_id),
    CONSTRAINT uq_allocated_unit UNIQUE (unit_id)
);




-- STEP: 11.null



CREATE TABLE BLOOD_REQUEST (
    request_id NUMBER PRIMARY KEY,
    recipient_id NUMBER NOT NULL,
    blood_group VARCHAR2(3) NOT NULL,
    units_required NUMBER CHECK (units_required > 0),
    request_date DATE DEFAULT SYSDATE,
    status VARCHAR2(15) DEFAULT 'PENDING'
        CHECK (status IN ('PENDING', 'PARTIAL', 'FULFILLED')),
    CONSTRAINT fk_request_recipient
        FOREIGN KEY (recipient_id) REFERENCES RECIPIENT(recipient_id)
);




-- STEP: 12.null



SELECT table_name
FROM user_tables
WHERE table_name IN (
    'DONOR',
    'DONATION',
    'BLOOD_UNIT',
    'HOSPITAL',
    'RECIPIENT',
    'BLOOD_REQUEST',
    'REQUEST_ALLOCATION'
)
ORDER BY table_name;




-- STEP: 13.null



INSERT INTO DONOR VALUES (1, 'Aarav Shah', 25, 'Male', 'O+', '9000000001', 'Chennai');




-- STEP: 14.null



INSERT INTO DONOR VALUES (2, 'Diya Patel', 30, 'Female', 'A+', '9000000002', 'Vellore');




-- STEP: 15.null



INSERT INTO DONOR VALUES (3, 'Rohan Kumar', 22, 'Male', 'B+', '9000000003', 'Chennai');




-- STEP: 16.null



INSERT INTO DONOR VALUES (5, 'Ishaan Mehta', 35, 'Male', 'AB+', '9000000005', 'Vellore');




-- STEP: 17.null



INSERT INTO DONOR VALUES (4, 'Ananya Rao', 28, 'Female', 'O-', '9000000004', 'Bangalore');




-- STEP: 18.null



INSERT INTO DONATION VALUES (103, 3, SYSDATE-5, 450);




-- STEP: 19.null



INSERT INTO DONATION VALUES (102, 2, SYSDATE-8, 450);




-- STEP: 20.null



INSERT INTO DONATION VALUES (101, 1, SYSDATE-10, 450);




-- STEP: 21.null



INSERT INTO DONATION VALUES (104, 4, SYSDATE-3, 450);




-- STEP: 22.null



INSERT INTO DONATION VALUES (105, 5, SYSDATE-2, 450);




-- STEP: 23.null



INSERT INTO BLOOD_UNIT VALUES (201, 101, 'O+', SYSDATE+20, 'AVAILABLE');




-- STEP: 24.null



INSERT INTO BLOOD_UNIT VALUES (202, 102, 'A+', SYSDATE+25, 'AVAILABLE');




-- STEP: 25.null



INSERT INTO BLOOD_UNIT VALUES (203, 103, 'B+', SYSDATE+30, 'AVAILABLE');




-- STEP: 26.null



INSERT INTO BLOOD_UNIT VALUES (204, 104, 'O-', SYSDATE+15, 'AVAILABLE');




-- STEP: 27.null



INSERT INTO BLOOD_UNIT VALUES (206, 101, 'O+', SYSDATE+20, 'AVAILABLE');




-- STEP: 28.null



INSERT INTO BLOOD_UNIT VALUES (205, 105, 'AB+', SYSDATE+35, 'AVAILABLE');




-- STEP: 29.null



INSERT INTO HOSPITAL VALUES (301, 'Apollo Hospital', 'Chennai', '8000000001');




-- STEP: 30.null



INSERT INTO HOSPITAL VALUES (302, 'CMC Hospital', 'Vellore', '8000000002');




-- STEP: 31.null



INSERT INTO HOSPITAL VALUES (303, 'City Care Hospital', 'Bangalore', '8000000003');




-- STEP: 32.null



INSERT INTO RECIPIENT VALUES (401, 'Kavya Sharma', 24, 'O+', 301);




-- STEP: 33.null



INSERT INTO RECIPIENT VALUES (404, 'Vivaan Joshi', 19, 'O-', 303);




-- STEP: 34.null



INSERT INTO RECIPIENT VALUES (403, 'Meera Iyer', 32, 'B+', 301);




-- STEP: 35.null



INSERT INTO RECIPIENT VALUES (402, 'Arjun Nair', 40, 'A+', 302);




-- STEP: 36.null



INSERT INTO BLOOD_REQUEST VALUES (502, 402, 'A+', 1, SYSDATE-1, 'PENDING');




-- STEP: 37.null



INSERT INTO RECIPIENT VALUES (405, 'Sara Khan', 45, 'AB+', 302);




-- STEP: 38.null



INSERT INTO BLOOD_REQUEST VALUES (503, 403, 'B+', 1, SYSDATE, 'PENDING');




-- STEP: 39.null



INSERT INTO BLOOD_REQUEST VALUES (501, 401, 'O+', 2, SYSDATE-2, 'PENDING');




-- STEP: 40.null



INSERT INTO BLOOD_REQUEST VALUES (505, 405, 'AB+', 1, SYSDATE, 'PENDING');




-- STEP: 41.null



INSERT INTO BLOOD_REQUEST VALUES (504, 404, 'O-', 1, SYSDATE, 'PENDING');




-- STEP: 42.null



COMMIT;




-- STEP: 43.null



SELECT 'DONOR' AS table_name, COUNT(*) AS total_records FROM DONOR
UNION ALL
SELECT 'DONATION', COUNT(*) FROM DONATION
UNION ALL
SELECT 'BLOOD_UNIT', COUNT(*) FROM BLOOD_UNIT
UNION ALL
SELECT 'HOSPITAL', COUNT(*) FROM HOSPITAL
UNION ALL
SELECT 'RECIPIENT', COUNT(*) FROM RECIPIENT
UNION ALL
SELECT 'BLOOD_REQUEST', COUNT(*) FROM BLOOD_REQUEST
UNION ALL
SELECT 'REQUEST_ALLOCATION', COUNT(*) FROM REQUEST_ALLOCATION;




-- STEP: 44.null



SELECT donor_name,
       UPPER(donor_name) AS uppercase_name,
       LOWER(city) AS lowercase_city,
       LENGTH(donor_name) AS name_length
FROM DONOR;




-- STEP: 45.null



SELECT donation_id,
       TO_CHAR(donation_date, 'DD-MM-YYYY') AS donation_date,
       ROUND(quantity_ml / 1000, 2) AS quantity_litres
FROM DONATION;




-- STEP: 46.null



SELECT COUNT(*) AS total_donors,
       AVG(age) AS average_age,
       MIN(age) AS youngest_age,
       MAX(age) AS oldest_age
FROM DONOR;




-- STEP: 47.null



SELECT blood_group,
       COUNT(*) AS donor_count
FROM DONOR
GROUP BY blood_group
HAVING COUNT(*) >= 1
ORDER BY blood_group;




-- STEP: 48.null



SELECT d.donor_name,
       dn.donation_id,
       b.unit_id,
       b.blood_group,
       b.status
FROM DONOR d
JOIN DONATION dn ON d.donor_id = dn.donor_id
JOIN BLOOD_UNIT b ON dn.donation_id = b.donation_id
ORDER BY b.unit_id;




-- STEP: 49.null



SELECT br.request_id,
       r.recipient_name,
       br.blood_group,
       br.units_required,
       h.hospital_name,
       br.status
FROM BLOOD_REQUEST br
JOIN RECIPIENT r ON br.recipient_id = r.recipient_id
LEFT JOIN HOSPITAL h ON r.hospital_id = h.hospital_id
ORDER BY br.request_id;




-- STEP: 50.null



SELECT donor_name, age
FROM DONOR
WHERE age > (SELECT AVG(age) FROM DONOR);




-- STEP: 51.null



SELECT unit_id, blood_group, status
FROM BLOOD_UNIT
WHERE blood_group IN (
    SELECT blood_group
    FROM BLOOD_REQUEST
    WHERE status = 'PENDING'
);




-- STEP: 52.null



CREATE OR REPLACE VIEW AVAILABLE_BLOOD_VIEW AS
SELECT unit_id, blood_group, expiry_date, status
FROM BLOOD_UNIT
WHERE status = 'AVAILABLE'
  AND expiry_date > SYSDATE;




-- STEP: 53.null



SELECT
    *
FROM
    AVAILABLE_BLOOD_VIEW;




-- STEP: 54.null



CREATE OR REPLACE FUNCTION AVAILABLE_UNITS (
    p_blood_group IN VARCHAR2
)
RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM BLOOD_UNIT
    WHERE blood_group = UPPER(p_blood_group)
      AND status = 'AVAILABLE'
      AND expiry_date > SYSDATE;

    RETURN v_count;
END;




-- STEP: 55.null



SELECT AVAILABLE_UNITS('O+') AS available_units
FROM DUAL;




-- STEP: 56.null



CREATE OR REPLACE TRIGGER CHECK_BLOOD_ALLOCATION
BEFORE INSERT ON REQUEST_ALLOCATION
FOR EACH ROW
DECLARE
    v_group BLOOD_UNIT.blood_group%TYPE;
    v_status BLOOD_UNIT.status%TYPE;
    v_expiry BLOOD_UNIT.expiry_date%TYPE;
    v_request_group BLOOD_REQUEST.blood_group%TYPE;
BEGIN
    SELECT blood_group, status, expiry_date
    INTO v_group, v_status, v_expiry
    FROM BLOOD_UNIT
    WHERE unit_id = :NEW.unit_id;

    SELECT blood_group
    INTO v_request_group
    FROM BLOOD_REQUEST
    WHERE request_id = :NEW.request_id;

    IF v_status <> 'AVAILABLE' OR v_expiry <= SYSDATE THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Blood unit is unavailable or expired');
    END IF;

    IF v_group <> v_request_group THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Blood group does not match the request');
    END IF;
END;




-- STEP: 57.null



CREATE OR REPLACE PROCEDURE ALLOCATE_BLOOD (
    p_request_id IN NUMBER
)
IS
    v_unit_id NUMBER;
    v_required NUMBER;
    v_allocated NUMBER;
BEGIN
    SELECT units_required
    INTO v_required
    FROM BLOOD_REQUEST
    WHERE request_id = p_request_id
      AND status IN ('PENDING', 'PARTIAL');

    SELECT COUNT(*)
    INTO v_allocated
    FROM REQUEST_ALLOCATION
    WHERE request_id = p_request_id;

    IF v_allocated >= v_required THEN
        DBMS_OUTPUT.PUT_LINE('Request is already fulfilled');
        RETURN;
    END IF;

    SELECT MIN(unit_id)
    INTO v_unit_id
    FROM BLOOD_UNIT
    WHERE blood_group = (
        SELECT blood_group
        FROM BLOOD_REQUEST
        WHERE request_id = p_request_id
    )
      AND status = 'AVAILABLE'
      AND expiry_date > SYSDATE;

    IF v_unit_id IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('No matching blood unit available');
        RETURN;
    END IF;

    INSERT INTO REQUEST_ALLOCATION
        (allocation_id, request_id, unit_id, allocation_date)
    VALUES (
        (SELECT NVL(MAX(allocation_id), 0) + 1
         FROM REQUEST_ALLOCATION),
        p_request_id,
        v_unit_id,
        SYSDATE
    );

    UPDATE BLOOD_UNIT
    SET status = 'ALLOCATED'
    WHERE unit_id = v_unit_id;

    v_allocated := v_allocated + 1;

    IF v_allocated >= v_required THEN
        UPDATE BLOOD_REQUEST
        SET status = 'FULFILLED'
        WHERE request_id = p_request_id;
    ELSE
        UPDATE BLOOD_REQUEST
        SET status = 'PARTIAL'
        WHERE request_id = p_request_id;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Allocated blood unit: ' || v_unit_id
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Request not found or is not pending'
        );
END;




-- STEP: 58.null



BEGIN
    ALLOCATE_BLOOD(501);
END;




-- STEP: 59.null



SELECT unit_id, blood_group, status
FROM BLOOD_UNIT
ORDER BY unit_id;




-- STEP: 60.null



SELECT * FROM REQUEST_ALLOCATION;




-- STEP: 61.null



SELECT request_id, units_required, status
FROM BLOOD_REQUEST
WHERE request_id = 501;




-- STEP: 62.null



SELECT * FROM REQUEST_ALLOCATION;




-- STEP: 63.null



SELECT unit_id, blood_group, status
FROM BLOOD_UNIT
ORDER BY unit_id;




-- STEP: 64.null



SELECT request_id, units_required, status
FROM BLOOD_REQUEST
WHERE request_id = 501;




-- STEP: 65.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
WHERE request_id = 501
ORDER BY allocation_id;




-- STEP: 66.null



SELECT unit_id, blood_group, status, expiry_date
FROM BLOOD_UNIT
WHERE blood_group = 'O+'
ORDER BY unit_id;




-- STEP: 67.null



SELECT object_name, status
FROM user_objects
WHERE object_name = 'ALLOCATE_BLOOD'
  AND object_type = 'PROCEDURE';




-- STEP: 68.null



BEGIN
    ALLOCATE_BLOOD(501);
END;




-- STEP: 69.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
WHERE request_id = 501
ORDER BY allocation_id;




-- STEP: 70.null



SELECT request_id, status
FROM BLOOD_REQUEST
WHERE request_id = 501;




-- STEP: 71.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
WHERE request_id = 501
ORDER BY allocation_id;




-- STEP: 72.null



BEGIN
    SHOW_PENDING_REQUESTS;
END;




-- STEP: 73.null



SELECT object_name, status
FROM user_objects
WHERE object_type = 'PROCEDURE'
ORDER BY object_name;




-- STEP: 74.null



CREATE OR REPLACE PROCEDURE SHOW_PENDING_REQUESTS
IS
    CURSOR request_cursor IS
        SELECT request_id, blood_group, units_required
        FROM BLOOD_REQUEST
        WHERE status IN ('PENDING', 'PARTIAL')
        ORDER BY request_id;

BEGIN
    FOR req IN request_cursor
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Request: ' || req.request_id ||
            ', Group: ' || req.blood_group ||
            ', Units: ' || req.units_required
        );
    END LOOP;
END;




-- STEP: 75.null



SELECT object_name, status
FROM user_objects
WHERE object_type = 'PROCEDURE'
ORDER BY object_name;




-- STEP: 76.null



BEGIN
    SHOW_PENDING_REQUESTS;
END;




-- STEP: 77.null



SELECT request_id, blood_group, units_required, status
FROM BLOOD_REQUEST
WHERE status IN ('PENDING', 'PARTIAL')
ORDER BY request_id;




-- STEP: 78.null



SELECT object_name, object_type, status
FROM user_objects
WHERE object_name IN (
    'AVAILABLE_UNITS',
    'ALLOCATE_BLOOD',
    'SHOW_PENDING_REQUESTS',
    'CHECK_BLOOD_ALLOCATION'
)
ORDER BY object_type, object_name;




-- STEP: 79.null



SELECT request_id, status
FROM BLOOD_REQUEST
ORDER BY request_id;




-- STEP: 80.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
ORDER BY request_id, unit_id;




-- STEP: 81.null



SELECT request_id, status
FROM BLOOD_REQUEST
ORDER BY request_id;




-- STEP: 82.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
ORDER BY request_id, unit_id;




-- STEP: 83.null



SELECT blood_group,
       COUNT(*) AS total_units,
       SUM(CASE WHEN status = 'AVAILABLE' THEN 1 ELSE 0 END)
           AS available_units,
       SUM(CASE WHEN status = 'ALLOCATED' THEN 1 ELSE 0 END)
           AS allocated_units
FROM BLOOD_UNIT
GROUP BY blood_group
ORDER BY blood_group;




-- STEP: 84.null



SELECT object_name, object_type, status
FROM user_objects
WHERE object_name IN (
    'AVAILABLE_UNITS',
    'ALLOCATE_BLOOD',
    'SHOW_PENDING_REQUESTS',
    'CHECK_BLOOD_ALLOCATION',
    'AVAILABLE_BLOOD_VIEW'
)
ORDER BY object_type, object_name;




-- STEP: 85.null



SELECT view_name
FROM user_views
WHERE view_name = 'AVAILABLE_BLOOD_VIEW';




-- STEP: 86.null



SELECT request_id, status
FROM BLOOD_REQUEST
ORDER BY request_id;




-- STEP: 87.null



SELECT request_id, unit_id
FROM REQUEST_ALLOCATION
ORDER BY request_id, unit_id;




