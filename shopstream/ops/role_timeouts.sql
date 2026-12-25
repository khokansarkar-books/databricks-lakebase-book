-- Section 14.4: timeouts for an app role, so a stuck session cannot hold locks forever.
-- Replace loyalty_app with your app's role (its client ID).
ALTER ROLE loyalty_app SET idle_in_transaction_session_timeout = '30s';
ALTER ROLE loyalty_app SET statement_timeout = '5s';
ALTER ROLE loyalty_app SET lock_timeout = '2s';
