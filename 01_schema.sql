-- ============================================================
-- Residence Repair Tracker
-- File 1 of 4: creates the six tables and their constraints
-- Run this file first, on an empty Oracle schema
-- ============================================================
-- Order: a table must exist before another table can point to it,
-- so ROOM comes first and REPAIR comes last.


-- The rooms of the residence. Floor 0 is the ground floor.
CREATE TABLE room (
    room_id       NUMBER(4)     CONSTRAINT room_pk PRIMARY KEY,
    room_number   VARCHAR2(10)  CONSTRAINT room_number_nn NOT NULL,
    floor_number  NUMBER(2)     CONSTRAINT room_floor_nn NOT NULL,
    CONSTRAINT room_number_uk UNIQUE (room_number),
    CONSTRAINT room_floor_ck CHECK (floor_number >= 0)
);


-- The students. Each student lives in one room.
CREATE TABLE student (
    student_id  NUMBER(4)      CONSTRAINT student_pk PRIMARY KEY,
    full_name   VARCHAR2(100)  CONSTRAINT student_name_nn NOT NULL,
    room_id     NUMBER(4)      CONSTRAINT student_room_nn NOT NULL,
    CONSTRAINT student_room_fk FOREIGN KEY (room_id) REFERENCES room (room_id)
);


-- The objects that can break: heater, shower, lock, wifi...
CREATE TABLE equipment (
    equipment_id    NUMBER(4)     CONSTRAINT equipment_pk PRIMARY KEY,
    equipment_type  VARCHAR2(30)  CONSTRAINT equipment_type_nn NOT NULL,
    install_date    DATE          CONSTRAINT equipment_install_nn NOT NULL,
    room_id         NUMBER(4)     CONSTRAINT equipment_room_nn NOT NULL,
    CONSTRAINT equipment_room_fk FOREIGN KEY (room_id) REFERENCES room (room_id)
);


-- The breakdowns reported by the students.
-- evaluation_date can be NULL: nobody has looked at the request yet.
CREATE TABLE request (
    request_id       NUMBER(5)     CONSTRAINT request_pk PRIMARY KEY,
    student_id       NUMBER(4)     CONSTRAINT request_student_nn NOT NULL,
    equipment_id     NUMBER(4)     CONSTRAINT request_equipment_nn NOT NULL,
    urgency          VARCHAR2(10)  CONSTRAINT request_urgency_nn NOT NULL,
    request_date     DATE          CONSTRAINT request_date_nn NOT NULL,
    evaluation_date  DATE,
    CONSTRAINT request_student_fk FOREIGN KEY (student_id) REFERENCES student (student_id),
    CONSTRAINT request_equipment_fk FOREIGN KEY (equipment_id) REFERENCES equipment (equipment_id),
    CONSTRAINT request_urgency_ck CHECK (urgency IN ('LOW', 'MEDIUM', 'HIGH')),
    -- A request cannot be evaluated before it is made.
    CONSTRAINT request_dates_ck CHECK (evaluation_date >= request_date)
);


-- The people who do the repairs.
CREATE TABLE technician (
    technician_id  NUMBER(4)      CONSTRAINT technician_pk PRIMARY KEY,
    full_name      VARCHAR2(100)  CONSTRAINT technician_name_nn NOT NULL,
    speciality     VARCHAR2(30)   CONSTRAINT technician_speciality_nn NOT NULL
);


-- The repairs. One request can need several repairs.
-- end_date can be NULL: the repair is not finished.
-- cost can be NULL: the price is not known yet. It is in dirhams.
CREATE TABLE repair (
    repair_id      NUMBER(5)  CONSTRAINT repair_pk PRIMARY KEY,
    request_id     NUMBER(5)  CONSTRAINT repair_request_nn NOT NULL,
    technician_id  NUMBER(4)  CONSTRAINT repair_technician_nn NOT NULL,
    start_date     DATE       CONSTRAINT repair_start_nn NOT NULL,
    end_date       DATE,
    cost           NUMBER(8,2),
    CONSTRAINT repair_request_fk FOREIGN KEY (request_id) REFERENCES request (request_id),
    CONSTRAINT repair_technician_fk FOREIGN KEY (technician_id) REFERENCES technician (technician_id),
    -- A repair cannot end before it starts.
    CONSTRAINT repair_dates_ck CHECK (end_date >= start_date),
    CONSTRAINT repair_cost_ck CHECK (cost >= 0)
);
