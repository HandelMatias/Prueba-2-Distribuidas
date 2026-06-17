#!/bin/bash
set -e

# Wait until the master is ready to accept connections.
until mysql -h mysql_maestro -u root -p"$MYSQL_ROOT_PASSWORD" -e "SELECT 1" >/dev/null 2>&1; do
  echo "Waiting for mysql_maestro..."
  sleep 2
 done

# Configure replication once the master is available.
mysql -u root -p"$MYSQL_ROOT_PASSWORD" <<-EOSQL
  STOP SLAVE;
  CHANGE MASTER TO
    MASTER_HOST='mysql_maestro',
    MASTER_USER='repl',
    MASTER_PASSWORD='replpass',
    MASTER_PORT=3306,
    MASTER_AUTO_POSITION=1;
  START SLAVE;
EOSQL

echo "MySQL slave configuration complete."
