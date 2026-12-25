# Mastering Databricks Lakebase, January 2027 edition
# Chapter 10 hands-on, Step 3: Run it locally against your branch
# As printed in the book. See ERRATA.md for corrections.

curl localhost:8000/api/customers/customer42@example.com

curl -X POST localhost:8000/api/redeem \
  -H 'Content-Type: application/json' \
  -d '{"customer_id": 42, "points": 100, "request_id": "r-001"}'

# Send the same request again: it must say "already processed"
curl -X POST localhost:8000/api/redeem \
  -H 'Content-Type: application/json' \
  -d '{"customer_id": 42, "points": 100, "request_id": "r-001"}'
