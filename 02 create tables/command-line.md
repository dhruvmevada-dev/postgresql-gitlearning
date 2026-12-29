# Create Tables from the Command Line

This guide assumes that you already created and connected to the `postgresql_learning` database.

## Step 1: Open the PostgreSQL shell

From your normal terminal, connect directly to the database:

```bash
psql -U postgres -d postgresql_learning
```

If your PostgreSQL role has a different name, replace `postgres` with your username:

```bash
psql -U <your-username> -d postgresql_learning
```

You should see a prompt similar to:

```text
postgresql_learning=#
```

## Step 2: Create a table

Copy and run this SQL at the PostgreSQL prompt:

```sql
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    enrolled_on DATE DEFAULT CURRENT_DATE
);
```

You should see:

```text
CREATE TABLE
```

## Step 3: Check the table

List the tables in the database:

```text
\\dt
```

Show the table columns:

```text
\\d students
```

## Step 4: Add sample data

```sql
INSERT INTO students (full_name, email)
VALUES ('Alex Johnson', 'alex@example.com');
```

## Step 5: View the data

```sql
SELECT * FROM students;
```

## Step 6: Leave the shell

```text
\\q
```
