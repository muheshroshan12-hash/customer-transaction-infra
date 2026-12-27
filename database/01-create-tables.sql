\connect banking_customer
\i /database-scripts/customer/customer-service.sql

\connect banking_transaction
\i /database-scripts/transaction/transaction-service.sql
\i /database-scripts/transaction/customer-reference.sql
