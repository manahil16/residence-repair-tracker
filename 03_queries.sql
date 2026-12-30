-- Question 1. Which old equipment, installed before 2019, do we still use?
SELECT DISTINCT equipment_type, install_date
FROM equipment
WHERE install_date < DATE '2019-01-01'
ORDER BY install_date;


-- Question 2. What did our big repairs (400 dirhams or more) cost per day of work?
SELECT 'Repair ' || repair_id || ' for request ' || request_id AS big_repair,
       cost,
       end_date - start_date + 1 AS days_of_work,
       cost / (end_date - start_date + 1) AS cost_per_day
FROM repair
WHERE cost >= 400
ORDER BY cost_per_day DESC, cost DESC;


-- Question 3. How many days did the December repairs take, and which are not finished?
SELECT repair_id,
       start_date,
       end_date,
       end_date - start_date + 1 AS days_of_work
FROM repair
WHERE start_date >= DATE '2026-12-01'
ORDER BY days_of_work DESC NULLS FIRST, start_date;


-- Question 4. Which requests are still waiting, and for how long?
SELECT request_id,
       urgency,
       request_date,
       DATE '2026-12-31' - request_date AS days_waiting
FROM request
WHERE evaluation_date IS NULL
ORDER BY days_waiting DESC;


-- Question 5. Which waiting requests must the manager look at first?
-- They are the urgent ones, and the medium ones waiting for more than 14 days.
SELECT request_id,
       urgency,
       DATE '2026-12-31' - request_date AS days_waiting
FROM request
WHERE evaluation_date IS NULL
  AND (urgency = 'HIGH'
       OR urgency = 'MEDIUM' AND DATE '2026-12-31' - request_date > 14)
ORDER BY DECODE(urgency, 'HIGH', 1, 'MEDIUM', 2, 3), days_waiting DESC;


-- Question 6. How many repairs did each technician do, even those with none?
SELECT t.full_name,
       t.speciality,
       COUNT(rp.repair_id) AS repairs
FROM technician t
LEFT JOIN repair rp ON rp.technician_id = t.technician_id
GROUP BY t.technician_id, t.full_name, t.speciality
ORDER BY repairs DESC, t.full_name;


-- Question 7. Which kinds of equipment break down most often (8 requests or more)?
SELECT e.equipment_type,
       COUNT(*) AS requests
FROM equipment e
INNER JOIN request rq ON rq.equipment_id = e.equipment_id
GROUP BY e.equipment_type
HAVING COUNT(*) >= 8
ORDER BY requests DESC;


-- Question 8. Which repairs did not last 30 days?
SELECT rp.repair_id,
       e.equipment_type,
       ro.room_number,
       rp.end_date,
       rp.cost
FROM repair rp
INNER JOIN request rq ON rq.request_id = rp.request_id
INNER JOIN equipment e ON e.equipment_id = rq.equipment_id
INNER JOIN room ro ON ro.room_id = e.room_id
WHERE EXISTS (
    SELECT 1
    FROM request later
    WHERE later.equipment_id = rq.equipment_id
      AND later.request_date > rp.end_date
      AND later.request_date <= rp.end_date + 30
)
ORDER BY rp.end_date;


-- Question 9. Is the order fair? Which urgent requests are still waiting while
-- a less urgent one, made later, was already evaluated?
SELECT waiting.request_id,
       s.full_name,
       waiting.request_date,
       DATE '2026-12-31' - waiting.request_date AS days_waiting
FROM request waiting
INNER JOIN student s ON s.student_id = waiting.student_id
WHERE waiting.urgency = 'HIGH'
  AND waiting.evaluation_date IS NULL
  AND EXISTS (
    SELECT 1
    FROM request passed
    WHERE passed.urgency <> 'HIGH'
      AND passed.request_date > waiting.request_date
      AND passed.evaluation_date IS NOT NULL
)
ORDER BY days_waiting DESC;


-- Question 10. What is better to replace than to repair?
-- Our rule: replace after 3 repairs, or when the repairs cost 1000 dirhams or more.
SELECT e.equipment_id,
       e.equipment_type,
       ro.room_number,
       COUNT(*) AS repairs,
       SUM(rp.cost) AS total_cost,
       CASE
           WHEN COUNT(*) >= 3 OR SUM(rp.cost) >= 1000 THEN 'REPLACE'
           ELSE 'KEEP REPAIRING'
       END AS decision
FROM equipment e
INNER JOIN room ro ON ro.room_id = e.room_id
INNER JOIN request rq ON rq.equipment_id = e.equipment_id
INNER JOIN repair rp ON rp.request_id = rq.request_id
GROUP BY e.equipment_id, e.equipment_type, ro.room_number
HAVING COUNT(*) >= 2
ORDER BY total_cost DESC, e.equipment_id;
