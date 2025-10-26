#!/bin/bash
# wait-for-db.sh

# Use 'nc' (netcat) to check if the database port is open
# 'db' is the hostname, '5432' is the port, and '-z' performs a zero-I/O scan
echo "Waiting for PostgreSQL database at ${POSTGRES_HOST}:${POSTGRES_PORT}..."
while ! nc -z ${POSTGRES_HOST} ${POSTGRES_PORT}; do
  sleep 1
done

echo "PostgreSQL started. Running server..."
# Execute the command passed to the script (which will be 'python manage.py runserver 0.0.0.0:8000')
exec "$@"