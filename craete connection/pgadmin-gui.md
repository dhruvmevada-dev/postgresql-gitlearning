# Create a Database with pgAdmin

This guide creates a database named `postgresql_learning` using the graphical interface.

## Step 1: Open pgAdmin

Open the `pgAdmin` application from your computer's Applications or Start menu.

If pgAdmin asks for a master password, create or enter the password that pgAdmin uses to protect saved server passwords. This is not always the same as your PostgreSQL password.

## Step 2: Open your PostgreSQL server

1. Look at the left side of pgAdmin.
2. Find and expand `Servers`.
3. Click your PostgreSQL server, for example `PostgreSQL 16` or `PostgreSQL 17`.
4. Enter your PostgreSQL password if pgAdmin asks for it.

If there is no server, right-click `Servers`, choose `Register` → `Server`, and enter:

- **Name:** `Local PostgreSQL`
- **Host:** `localhost`
- **Port:** `5432`
- **Maintenance database:** `postgres`
- **Username:** usually `postgres`
- **Password:** your PostgreSQL password

Click `Save`.

## Step 3: Create the database

1. Expand your connected server.
2. Right-click `Databases`.
3. Select `Create` → `Database...`.
4. In the `Database` field, type:

   ```text
   postgresql_learning
   ```

5. Leave the other settings as they are for now.
6. Click `Save`.

You should now see `postgresql_learning` under `Databases`.

## Step 4: Open the database

1. Right-click `postgresql_learning`.
2. Choose `Query Tool`.
3. A new SQL editor window will open.

## Step 5: Test the connection

In the SQL editor, write:

```sql
SELECT current_database();
```

Click the Execute or lightning-bolt button at the top.

The result should show:

```text
postgresql_learning
```

You are now connected to the database and can write PostgreSQL queries in the Query Tool.

## If the database already exists

That means it was already created. Right-click `postgresql_learning` and choose `Query Tool` to connect and work with it.
