-- What this transaction protects: the cost of every repair.
-- A forgotten WHERE changes all the repairs, and ROLLBACK cancels the mistake.

-- Before: the total cost is 7000 dirhams.
SELECT SUM(cost) AS total_cost
FROM repair;


-- Step 1. The manager evaluates request 20. This is correct.
UPDATE request
SET evaluation_date = DATE '2026-12-31'
WHERE request_id = 20;

SAVEPOINT request_evaluated;


-- Step 2. The mistake: no WHERE, so all 31 repairs are changed.
UPDATE repair
SET end_date = DATE '2026-12-31',
    cost = 260;

SELECT SUM(cost) AS total_cost
FROM repair;


-- Step 3. Cancel the mistake but keep step 1.
ROLLBACK TO SAVEPOINT request_evaluated;


-- Step 4. The correct change, only for repair 30.
UPDATE repair
SET end_date = DATE '2026-12-31',
    cost = 260
WHERE repair_id = 30;

COMMIT;


-- After: the total is 7260 dirhams, and request 20 is still evaluated.
SELECT SUM(cost) AS total_cost
FROM repair;

SELECT request_id, evaluation_date
FROM request
WHERE request_id = 20;
