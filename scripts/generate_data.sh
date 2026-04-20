#!/usr/bin/env bash
set -euo pipefail

echo "Generating users..."
for i in {1..100000}; do
  echo "INSERT INTO users (name, email) VALUES ('user$i', 'user$i@test.com');"
done > queries/users_data.sql

echo "Generating orders..."
for i in {1..500000}; do
  echo "INSERT INTO orders (user_id, amount) VALUES ($((RANDOM % 100000 + 1)), RANDOM() * 100);"
done > queries/orders_data.sql

echo "Done."
