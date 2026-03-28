-- Bank Fraud Detection Project
-- By: Amit Vishwakarma

-- 1. Table Creation
CREATE TABLE bank_transaction (
    TransactionID VARCHAR(50),
    AccountID VARCHAR(50),
    TransactionAmount NUMERIC(10,2),
    TransactionDate TIMESTAMP,
    TransactionType VARCHAR(20),
    Location VARCHAR(100),
    DeviceID VARCHAR(50),
    IP_Address VARCHAR(50),
    MerchantID VARCHAR(50),
    Channel VARCHAR(20),
    CustomerAge INT,
    CustomerOccupation VARCHAR(50),
    TransactionDuration INT,
    LoginAttempts INT,
    AccountBalance NUMERIC(15,2),
    PreviousTransactionDate TIMESTAMP
);

-- 2. Basic Analysis
SELECT * FROM bank_transaction LIMIT 5;

SELECT COUNT(*) FROM bank_transaction;

-- 3. Transaction Type Analysis
SELECT TransactionType,
       COUNT(*) AS Total_Transactions,
       SUM(TransactionAmount) AS Total_Amount
FROM bank_transaction
GROUP BY TransactionType;

-- 4. High Value Transactions
SELECT * FROM bank_transaction
WHERE TransactionAmount > 1000;

-- 5. High Value Debit Transactions
SELECT * FROM bank_transaction
WHERE TransactionAmount > 1000
AND TransactionType = 'Debit';

-- 6. Location wise Transactions
SELECT Location, COUNT(Location) AS total_count
FROM bank_transaction
GROUP BY Location
ORDER BY total_count DESC;

-- 7. Aggregate Analysis
SELECT AVG(TransactionAmount) AS avg_amount,
       MAX(TransactionAmount) AS max_amount,
       MIN(TransactionAmount) AS min_amount,
       COUNT(TransactionAmount) AS total_count
FROM bank_transaction;

-- 8. Occupation wise Average Amount
SELECT CustomerOccupation,
       AVG(TransactionAmount) AS average_amount
FROM bank_transaction
GROUP BY CustomerOccupation
ORDER BY average_amount DESC;

-- 9. High Value Accounts CTE
WITH account_total AS (
    SELECT AccountID, SUM(TransactionAmount) AS total_amount
    FROM bank_transaction
    GROUP BY AccountID
)
SELECT * FROM account_total
WHERE total_amount > 1000;

-- 10. Fraud Detection
WITH fraud_detection AS (
    SELECT 
        TransactionID,
        AccountID,
        TransactionAmount,
        LoginAttempts,
        Channel,
        CustomerOccupation,
        ROW_NUMBER() OVER(ORDER BY TransactionAmount DESC) AS amount_rank
    FROM bank_transaction
    WHERE LoginAttempts > 3
    AND TransactionAmount > 500
    AND Channel = 'Online'
)
SELECT * FROM fraud_detection
ORDER BY amount_rank;