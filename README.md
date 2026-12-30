# Residence Repair Tracker

A small Oracle SQL database that follows repair requests in a university residence.

## The problem

In our residence, students report breakdowns (heater, shower, lock, wifi) only by speaking to the manager. Nothing is written down, so requests are forgotten and the same things break again.

## Who has it

- **Students**, who wait without knowing when their request will be evaluated.
- **The residence manager**, who must remember every request and decide which one comes first.

## What the database lets them find out

- Which requests are still waiting, and for how long
- Which equipment breaks down most often
- Which repairs did not last 30 days
- Which urgent requests were passed by less urgent ones
- What is better to replace than to repair

## The tables

```mermaid
erDiagram
    ROOM ||--o{ STUDENT : houses
    ROOM ||--o{ EQUIPMENT : contains
    STUDENT ||--o{ REQUEST : makes
    EQUIPMENT ||--o{ REQUEST : concerns
    REQUEST ||--o{ REPAIR : leads_to
    TECHNICIAN ||--o{ REPAIR : does

    ROOM {
        number room_id PK
        varchar2 room_number
        number floor_number
    }
    STUDENT {
        number student_id PK
        varchar2 full_name
        number room_id FK
    }
    EQUIPMENT {
        number equipment_id PK
        varchar2 equipment_type
        date install_date
        number room_id FK
    }
    REQUEST {
        number request_id PK
        number student_id FK
        number equipment_id FK
        varchar2 urgency
        date request_date
        date evaluation_date
    }
    TECHNICIAN {
        number technician_id PK
        varchar2 full_name
        varchar2 speciality
    }
    REPAIR {
        number repair_id PK
        number request_id FK
        number technician_id FK
        date start_date
        date end_date
        number cost
    }
```

An empty `evaluation_date` means that nobody has looked at the request yet. An empty `end_date` means that the repair is not finished. An empty `cost` means that the price is not known yet.

## How to run the project

1. Open [FreeSQL](https://freesql.com) and sign in with a free account.
2. Start with an empty schema.
3. Run the files in this order:
   1. `01_schema.sql` creates the tables and constraints
   2. `02_data.sql` adds the data
   3. `03_queries.sql` answers the ten questions
   4. `04_transaction.sql` shows how a mistake is cancelled

## What is new in this idea

This is more than a list of breakdowns. It checks whether the order of treatment is **fair**, by finding urgent requests still waiting while a less urgent one, made later, was already evaluated. It also helps the manager **decide** when to stop repairing something and replace it.

## Data

All names, rooms and requests are invented. No real person appears in this project. There are 141 rows. The queries always use 31 December 2026 as "today", so their results stay the same.
