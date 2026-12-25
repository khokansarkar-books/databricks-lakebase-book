# Mastering Databricks Lakebase, January 2027 edition
# Section 6.5 Read replicas
# As printed in the book. See ERRATA.md for corrections.

databricks postgres create-endpoint projects/shopstream/branches/production reports \
  --json '{
    "spec": {
      "endpoint_type": "ENDPOINT_TYPE_READ_ONLY",
      "autoscaling_limit_min_cu": 1,
      "autoscaling_limit_max_cu": 4
    }
  }'
