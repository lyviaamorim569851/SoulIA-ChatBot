#!/bin/sh
set -e

mkdir -p /data/tmp /workspace

mkdir -p /usr/src/app/node-red/credentials
if [ ! -f /usr/src/app/node-red/credentials/flows_cred.json ]; then
  echo '{}' > /usr/src/app/node-red/credentials/flows_cred.json
fi
rm -f /usr/src/app/node-red/flows_cred.json
ln -sf /usr/src/app/node-red/credentials/flows_cred.json /usr/src/app/node-red/flows/flows_cred.json

if [ ! -f /workspace/database.db ]; then
  echo "Initializing SQLite database at /workspace/database.db"
  sqlite3 /workspace/database.db < /usr/src/app/node-red/schema.sql
fi

cd /usr/src/app
exec npm start
