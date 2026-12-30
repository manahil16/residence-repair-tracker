-- 12 rooms. Nobody lives in A32 and A33, and A33 has no equipment.
INSERT INTO room (room_id, room_number, floor_number) VALUES (1, 'A01', 0);
INSERT INTO room (room_id, room_number, floor_number) VALUES (2, 'A02', 0);
INSERT INTO room (room_id, room_number, floor_number) VALUES (3, 'A03', 0);
INSERT INTO room (room_id, room_number, floor_number) VALUES (4, 'A11', 1);
INSERT INTO room (room_id, room_number, floor_number) VALUES (5, 'A12', 1);
INSERT INTO room (room_id, room_number, floor_number) VALUES (6, 'A13', 1);
INSERT INTO room (room_id, room_number, floor_number) VALUES (7, 'A21', 2);
INSERT INTO room (room_id, room_number, floor_number) VALUES (8, 'A22', 2);
INSERT INTO room (room_id, room_number, floor_number) VALUES (9, 'A23', 2);
INSERT INTO room (room_id, room_number, floor_number) VALUES (10, 'A31', 3);
INSERT INTO room (room_id, room_number, floor_number) VALUES (11, 'A32', 3);
INSERT INTO room (room_id, room_number, floor_number) VALUES (12, 'A33', 3);


-- 20 students. Student 20 never made a request.
INSERT INTO student (student_id, full_name, room_id) VALUES (1, 'Lina Barzouk', 1);
INSERT INTO student (student_id, full_name, room_id) VALUES (2, 'Aya Mernaoui', 1);
INSERT INTO student (student_id, full_name, room_id) VALUES (3, 'Nour Seffati', 2);
INSERT INTO student (student_id, full_name, room_id) VALUES (4, 'Hiba Lamrouj', 2);
INSERT INTO student (student_id, full_name, room_id) VALUES (5, 'Sara Kettabi', 3);
INSERT INTO student (student_id, full_name, room_id) VALUES (6, 'Rim Ouhajji', 3);
INSERT INTO student (student_id, full_name, room_id) VALUES (7, 'Dina Zerrouqi', 4);
INSERT INTO student (student_id, full_name, room_id) VALUES (8, 'Meryem Taloussi', 4);
INSERT INTO student (student_id, full_name, room_id) VALUES (9, 'Ines Boukhari-Alami', 5);
INSERT INTO student (student_id, full_name, room_id) VALUES (10, 'Yasmine Ferdaoui', 5);
INSERT INTO student (student_id, full_name, room_id) VALUES (11, 'Kenza Raissouli', 6);
INSERT INTO student (student_id, full_name, room_id) VALUES (12, 'Malak Idbella', 6);
INSERT INTO student (student_id, full_name, room_id) VALUES (13, 'Zineb Harchaoui', 7);
INSERT INTO student (student_id, full_name, room_id) VALUES (14, 'Oumaima Sellaki', 7);
INSERT INTO student (student_id, full_name, room_id) VALUES (15, 'Chaimae Louridi', 8);
INSERT INTO student (student_id, full_name, room_id) VALUES (16, 'Hajar Bentouhami', 8);
INSERT INTO student (student_id, full_name, room_id) VALUES (17, 'Rania Maziani', 9);
INSERT INTO student (student_id, full_name, room_id) VALUES (18, 'Asmae Goumri', 9);
INSERT INTO student (student_id, full_name, room_id) VALUES (19, 'Loubna Cherqi', 10);
INSERT INTO student (student_id, full_name, room_id) VALUES (20, 'Siham Ouarzaz', 10);


-- 32 pieces of equipment. Some never had a breakdown.
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (1, 'heater', DATE '2014-10-01', 1);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (2, 'heater', DATE '2014-10-01', 2);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (3, 'heater', DATE '2014-10-01', 3);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (4, 'heater', DATE '2014-10-01', 4);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (5, 'heater', DATE '2014-10-01', 5);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (6, 'heater', DATE '2014-10-01', 6);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (7, 'heater', DATE '2021-10-01', 7);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (8, 'heater', DATE '2021-10-01', 8);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (9, 'heater', DATE '2021-10-01', 9);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (10, 'heater', DATE '2021-10-01', 10);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (11, 'heater', DATE '2021-10-01', 11);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (12, 'shower', DATE '2016-03-15', 1);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (13, 'shower', DATE '2016-03-15', 2);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (14, 'shower', DATE '2018-06-20', 3);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (15, 'shower', DATE '2018-06-20', 4);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (16, 'shower', DATE '2022-03-15', 5);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (17, 'shower', DATE '2022-03-15', 6);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (18, 'shower', DATE '2022-03-15', 7);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (19, 'shower', DATE '2022-03-15', 8);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (20, 'lock', DATE '2017-09-01', 1);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (21, 'lock', DATE '2017-09-01', 2);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (22, 'lock', DATE '2017-09-01', 3);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (23, 'lock', DATE '2017-09-01', 4);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (24, 'lock', DATE '2019-09-01', 5);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (25, 'lock', DATE '2019-09-01', 6);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (26, 'lock', DATE '2019-09-01', 7);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (27, 'lock', DATE '2019-09-01', 8);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (28, 'wifi', DATE '2023-01-10', 1);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (29, 'wifi', DATE '2023-01-10', 4);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (30, 'wifi', DATE '2023-01-10', 7);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (31, 'wifi', DATE '2023-01-10', 10);
INSERT INTO equipment (equipment_id, equipment_type, install_date, room_id) VALUES (32, 'wifi', DATE '2023-01-10', 11);


-- 40 requests. In 9 of them evaluation_date is NULL: they are still waiting.
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (1, 5, 3, 'HIGH', DATE '2026-09-07', DATE '2026-09-08');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (2, 1, 12, 'MEDIUM', DATE '2026-09-08', DATE '2026-09-10');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (3, 9, 24, 'LOW', DATE '2026-09-10', DATE '2026-09-11');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (4, 13, 30, 'LOW', DATE '2026-09-14', DATE '2026-09-15');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (5, 3, 2, 'MEDIUM', DATE '2026-09-16', DATE '2026-09-21');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (6, 6, 3, 'HIGH', DATE '2026-09-28', DATE '2026-09-30');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (7, 2, 12, 'MEDIUM', DATE '2026-10-01', DATE '2026-10-05');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (8, 15, 27, 'LOW', DATE '2026-10-05', DATE '2026-10-06');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (9, 7, 29, 'LOW', DATE '2026-10-07', DATE '2026-10-08');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (10, 11, 17, 'MEDIUM', DATE '2026-10-09', DATE '2026-10-13');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (11, 9, 5, 'HIGH', DATE '2026-10-12', DATE '2026-10-16');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (12, 19, 31, 'LOW', DATE '2026-10-14', DATE '2026-10-15');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (13, 5, 3, 'HIGH', DATE '2026-10-19', DATE '2026-10-20');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (14, 4, 21, 'MEDIUM', DATE '2026-10-21', DATE '2026-10-23');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (15, 14, 18, 'HIGH', DATE '2026-10-26', DATE '2026-10-27');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (16, 10, 24, 'LOW', DATE '2026-10-28', DATE '2026-10-29');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (17, 8, 4, 'MEDIUM', DATE '2026-11-02', DATE '2026-11-05');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (18, 1, 12, 'HIGH', DATE '2026-11-04', DATE '2026-11-06');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (19, 12, 6, 'MEDIUM', DATE '2026-11-09', DATE '2026-11-12');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (20, 17, 9, 'HIGH', DATE '2026-11-12', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (21, 19, 10, 'LOW', DATE '2026-11-16', DATE '2026-11-17');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (22, 13, 30, 'LOW', DATE '2026-11-18', DATE '2026-11-19');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (23, 10, 5, 'HIGH', DATE '2026-11-20', DATE '2026-11-23');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (24, 3, 21, 'MEDIUM', DATE '2026-11-23', DATE '2026-11-26');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (25, 16, 8, 'MEDIUM', DATE '2026-11-25', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (26, 6, 14, 'HIGH', DATE '2026-11-27', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (27, 2, 28, 'LOW', DATE '2026-11-30', DATE '2026-12-01');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (28, 7, 23, 'LOW', DATE '2026-12-02', DATE '2026-12-03');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (29, 5, 3, 'HIGH', DATE '2026-12-03', DATE '2026-12-04');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (30, 12, 17, 'MEDIUM', DATE '2026-12-07', DATE '2026-12-10');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (31, 18, 9, 'HIGH', DATE '2026-12-09', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (32, 11, 25, 'MEDIUM', DATE '2026-12-10', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (33, 19, 31, 'LOW', DATE '2026-12-14', DATE '2026-12-15');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (34, 8, 15, 'MEDIUM', DATE '2026-12-16', DATE '2026-12-18');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (35, 14, 7, 'MEDIUM', DATE '2026-12-18', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (36, 4, 2, 'HIGH', DATE '2026-12-21', DATE '2026-12-22');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (37, 15, 27, 'LOW', DATE '2026-12-22', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (38, 1, 1, 'MEDIUM', DATE '2026-12-23', DATE '2026-12-28');
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (39, 9, 24, 'LOW', DATE '2026-12-26', NULL);
INSERT INTO request (request_id, student_id, equipment_id, urgency, request_date, evaluation_date) VALUES (40, 13, 18, 'HIGH', DATE '2026-12-29', NULL);


-- 6 technicians. Technicians 5 and 6 have no repair.
INSERT INTO technician (technician_id, full_name, speciality) VALUES (1, 'Adil Moumni', 'heating');
INSERT INTO technician (technician_id, full_name, speciality) VALUES (2, 'Brahim Setti', 'plumbing');
INSERT INTO technician (technician_id, full_name, speciality) VALUES (3, 'Jawad Kerroumi', 'locks');
INSERT INTO technician (technician_id, full_name, speciality) VALUES (4, 'Tarik Ouldhaj', 'internet');
INSERT INTO technician (technician_id, full_name, speciality) VALUES (5, 'Nabil Hassouni', 'heating');
INSERT INTO technician (technician_id, full_name, speciality) VALUES (6, 'Farid Belqadi', 'electricity');


-- 31 repairs. In 3 of them end_date and cost are NULL: they are not finished.
-- Request 15 needed two repairs.
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (1, 1, 1, DATE '2026-09-10', DATE '2026-09-12', 420);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (2, 2, 2, DATE '2026-09-11', DATE '2026-09-14', 250);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (3, 3, 3, DATE '2026-09-14', DATE '2026-09-14', 80);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (4, 4, 4, DATE '2026-09-16', DATE '2026-09-16', 100);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (5, 5, 1, DATE '2026-09-23', DATE '2026-09-24', 300);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (6, 6, 1, DATE '2026-10-01', DATE '2026-10-03', 450);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (7, 7, 2, DATE '2026-10-06', DATE '2026-10-08', 300);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (8, 8, 3, DATE '2026-10-07', DATE '2026-10-07', 120);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (9, 9, 4, DATE '2026-10-09', DATE '2026-10-09', 90);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (10, 10, 2, DATE '2026-10-14', DATE '2026-10-15', 200);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (11, 12, 4, DATE '2026-10-16', DATE '2026-10-16', 100);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (12, 11, 1, DATE '2026-10-19', DATE '2026-10-28', 500);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (13, 13, 1, DATE '2026-10-22', DATE '2026-10-25', 480);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (14, 14, 3, DATE '2026-10-26', DATE '2026-10-26', 150);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (15, 15, 2, DATE '2026-10-28', DATE '2026-10-31', 600);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (16, 16, 3, DATE '2026-10-30', DATE '2026-10-30', 80);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (17, 15, 2, DATE '2026-11-02', DATE '2026-11-03', 200);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (18, 17, 1, DATE '2026-11-09', DATE '2026-11-10', 350);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (19, 18, 2, DATE '2026-11-09', DATE '2026-11-12', 480);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (20, 19, 1, DATE '2026-11-16', DATE '2026-11-17', 300);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (21, 21, 1, DATE '2026-11-19', DATE '2026-11-19', 150);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (22, 22, 4, DATE '2026-11-20', DATE '2026-11-20', 100);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (23, 23, 1, DATE '2026-11-25', DATE '2026-11-27', 540);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (24, 24, 3, DATE '2026-11-30', DATE '2026-11-30', 150);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (25, 27, 4, DATE '2026-12-02', DATE '2026-12-02', 90);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (26, 28, 3, DATE '2026-12-04', DATE '2026-12-04', 80);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (27, 29, 1, DATE '2026-12-08', NULL, NULL);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (28, 30, 2, DATE '2026-12-14', DATE '2026-12-16', 240);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (29, 33, 4, DATE '2026-12-16', DATE '2026-12-16', 100);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (30, 34, 2, DATE '2026-12-21', NULL, NULL);
INSERT INTO repair (repair_id, request_id, technician_id, start_date, end_date, cost) VALUES (31, 36, 1, DATE '2026-12-28', NULL, NULL);


-- Save the data.
COMMIT;
