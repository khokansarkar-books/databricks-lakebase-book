# Mastering Databricks Lakebase, January 2027 edition
# Section 7.2 Project permissions
# As printed in the book. See ERRATA.md for corrections.

databricks permissions update database-projects <project-id> \
  --json '{
    "access_control_list": [
      {"group_name": "shopstream-developers", "permission_level": "CAN_USE"},
      {"group_name": "platform-team", "permission_level": "CAN_MANAGE"}
    ]
  }'
