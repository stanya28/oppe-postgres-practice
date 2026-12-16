#!/bin/bash
# Starts PostgreSQL and loads the practice databases (university, flisdb, library).
# Runs automatically when the lab opens. Safe to run again: it skips what is already done.

SETUP_DIR="$(cd "$(dirname "$0")" && pwd)"
PGDATA_DIR="$HOME/.pgdata"
PORT=5432
DB_USER=postgres
DB_PASS=postgres

say() { echo "[db-setup] $*"; }

# 1. Find PostgreSQL (install it if it is missing)
find_pgbin() { ls -d /usr/lib/postgresql/*/bin 2>/dev/null | sort -V | tail -1; }
PGBIN="$(find_pgbin)"
if [ -z "$PGBIN" ]; then
  say "PostgreSQL not found, installing it (this takes about a minute)..."
  SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
  $SUDO apt-get update -qq >/dev/null 2>&1
  $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq postgresql >/dev/null 2>&1
  PGBIN="$(find_pgbin)"
fi
if [ -z "$PGBIN" ]; then
  say "ERROR: could not find or install PostgreSQL."
  exit 1
fi
export PATH="$PGBIN:$PATH"

# 2. PostgreSQL refuses to run as root, so use the 'postgres' system user in that case
if [ "$(id -u)" -eq 0 ]; then
  id postgres >/dev/null 2>&1 || useradd -m postgres
  PGDATA_DIR="/var/lib/oppe-pgdata"
  mkdir -p "$PGDATA_DIR" /var/run/postgresql
  chown -R postgres:postgres "$PGDATA_DIR" /var/run/postgresql
  as_pg() { su postgres -s /bin/bash -c "PATH='$PGBIN':\$PATH $*"; }
else
  as_pg() { bash -c "$*"; }
fi

# 3. Create the database cluster (first run only)
if [ ! -f "$PGDATA_DIR/PG_VERSION" ]; then
  say "Creating the database cluster..."
  mkdir -p "$PGDATA_DIR"
  as_pg "initdb -D '$PGDATA_DIR' -U $DB_USER --auth=trust >/dev/null"
fi

# 4. Start the server if it is not running
if ! as_pg "pg_ctl -D '$PGDATA_DIR' status >/dev/null 2>&1"; then
  say "Starting PostgreSQL..."
  as_pg "pg_ctl -D '$PGDATA_DIR' -o \"-p $PORT -k /tmp -c listen_addresses=localhost\" -l '$PGDATA_DIR/server.log' -w start >/dev/null"
fi

PSQL="psql -h localhost -p $PORT -U $DB_USER -v ON_ERROR_STOP=1 -q"
$PSQL -d postgres -c "ALTER USER $DB_USER WITH PASSWORD '$DB_PASS';" >/dev/null

# 5. Load each database (first run only)
for DB in university flisdb library; do
  if ! $PSQL -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$DB'" | grep -q 1; then
    say "Loading database '$DB'..."
    $PSQL -d postgres -c "CREATE DATABASE $DB;" >/dev/null
    $PSQL -d "$DB" -f "$SETUP_DIR/$DB.sql" >/dev/null
  fi
done

# 6. Connection settings used by the OPPE questions (PGUSER, PGPASSWORD, PGHOST, PGPORT)
if ! grep -q "OPPE practice database" "$HOME/.bashrc" 2>/dev/null; then
  cat >> "$HOME/.bashrc" <<EOF

# OPPE practice database
export PGUSER=$DB_USER
export PGPASSWORD=$DB_PASS
export PGHOST=localhost
export PGPORT=$PORT
EOF
fi

# 7. psycopg2 for the Python questions
if command -v python3 >/dev/null 2>&1 && ! python3 -c "import psycopg2" 2>/dev/null; then
  say "Installing psycopg2 for Python..."
  python3 -m pip install -q psycopg2-binary >/dev/null 2>&1 \
    || python3 -m pip install -q --break-system-packages psycopg2-binary >/dev/null 2>&1
fi

say "PostgreSQL is ready. Databases: university, flisdb, library"
say "Open a new terminal and type:  psql flisdb   (or psql university / psql library)"
