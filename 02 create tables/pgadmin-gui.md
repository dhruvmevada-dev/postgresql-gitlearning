# Create Tables with pgAdmin

This guide assumes that you already created the `postgresql_learning` database.

## Step 1: Open the Query Tool

1. Open pgAdmin.
2. Expand `Servers` and open your PostgreSQL server.
3. Expand `Databases`.
4. Right-click `postgresql_learning`.
5. Select `Query Tool`.

## Step 2: Write the table query

Paste this into the SQL editor:

```sql
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    enrolled_on DATE DEFAULT CURRENT_DATE
);
```

## Step 3: Run the query

Click the Execute button, usually shown as a lightning bolt at the top of the Query Tool.

You should see a successful query message in the output area.

## Step 4: Find the table in pgAdmin

1. In the left Browser panel, expand `Schemas`.
2. Expand `public`.
3. Expand `Tables`.
4. Find `students`.

If you do not see it, right-click `Tables` and choose `Refresh`.

## Step 5: Add sample data

Replace the previous query with this query and click Execute:

```sql
INSERT INTO students (full_name, email)
VALUES ('Alex Johnson', 'alex@example.com');
```

## Step 6: View the data

Run:

```sql
SELECT * FROM students;
```

The result should show the student you inserted.
