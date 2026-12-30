# My twelve skills

| Skill | What it is | File and line | Why I needed it |
|---|---|---|---|
| **S1.1** | Tables, rows, columns, projection and selection | `03_queries.sql`, line 2 | To keep only two columns and only the old equipment. |
| **S1.2** | SELECT with calculations, aliases, concatenation, DISTINCT | `03_queries.sql`, line 9 | To show a readable name for each repair and calculate its cost per day. |
| **S1.3** | What NULL does | `03_queries.sql`, line 22 | A repair that is not finished has no `end_date`, so its number of days is NULL. |
| **S1.4** | WHERE with IS NULL and dates | `03_queries.sql`, line 34 | To find the requests that nobody has looked at. |
| **S1.5** | AND, OR and their precedence | `03_queries.sql`, line 45 | To choose the urgent requests, and the medium ones only if they have waited too long. |
| **S1.6** | ORDER BY and where NULLs go | `03_queries.sql`, line 25 | To put the repairs that are not finished at the top. |
| **S2.5** | CASE and DECODE | `03_queries.sql`, line 117; `03_queries.sql`, line 47 | To give a decision for each piece of equipment, and to put HIGH before MEDIUM. |
| **S3.2** | Inner and outer joins | `03_queries.sql`, line 55; `03_queries.sql`, line 64 | To keep the technicians who have no repair. In question 7 an inner join is enough. |
| **S4.2** | GROUP BY and HAVING | `03_queries.sql`, line 65; `03_queries.sql`, line 126 | To count the requests for each kind of equipment and keep only the largest groups. |
| **S5.2** | Correlated subquery with EXISTS | `03_queries.sql`, line 80; `03_queries.sql`, line 100 | To find repairs that did not last, and urgent requests passed by less urgent ones. |
| **S6.3** | Constraints | `01_schema.sql`, line 43 (and every other `CONSTRAINT` in the file) | To refuse impossible data, such as a request evaluated before it was made. |
| **S6.4** | COMMIT, ROLLBACK and SAVEPOINT | `04_transaction.sql`, line 14; `04_transaction.sql`, line 27; `04_transaction.sql`, line 36 | To cancel an UPDATE without WHERE and keep the correct change made before it. |
