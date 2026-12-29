# Create a Database from the Command Line

This guide creates a database named `postgresql_learning`.

## Step 1: Open a terminal

- **macOS:** Open the `Terminal` app.
- **Windows:** Open `SQL Shell (psql)` from the Start menu. You can also use PowerShell if PostgreSQL was added to your PATH.
- **Linux:** Open the Terminal app.

## Step 2: Check PostgreSQL

Write this command and press Enter:

```bash
psql --version
```

If you see a PostgreSQL version, the command is available. If you see “command not found”, PostgreSQL is not installed correctly or its command-line tools are not in your PATH.

## Step 3: Open the PostgreSQL shell

Write:

```bash
psql -U postgres
```

Press Enter and type the PostgreSQL password when asked. The password will not appear while you type it; this is normal.

If your PostgreSQL username is not `postgres`, replace it with your username:

```bash
psql -U <your-username>
```

When the shell opens, you will see a prompt similar to:

```text
postgres=#
```

### Common connection commands

You can also connect directly from your normal terminal with these commands:

```bash
# Connect to the default database (postgres)
psql postgres

# Connect using a specific PostgreSQL user
psql -U postgres -d postgres

# Connect using your macOS username as the PostgreSQL role
psql -U ztlab100 -d postgres

# Connect to a specific database
psql -d seatlock

# Connect with a specific user and database
psql -U ztlab100 -d seatlock
```

If you do not specify a database, PostgreSQL tries to connect to a database with the same name as the user.

## Step 4: Create the database

At the PostgreSQL prompt, write this and press Enter:

```sql
CREATE DATABASE postgresql_learning;
```

You should see:

```text
CREATE DATABASE
```

## Step 5: Connect to the new database

Write:

```text
\\c postgresql_learning
```

You should see a message saying that you are now connected to `postgresql_learning`.

## Step 6: Check the connection

Write:

```sql
SELECT current_database();
```

The result should be:

```text
postgresql_learning
```

## Step 7: Leave the PostgreSQL shell

Write:

```text
\\q
```

This returns you to your normal terminal.

## If the database already exists

You may see an error saying the database already exists. That is okay—the database was already created. Connect to it with:

```bash
psql -U postgres -d postgresql_learning
```
