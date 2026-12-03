CREATE DATABASE retail_business;
USE retail_business;
SHOW DATABASES;
USE retail_business;

DROP TABLE IF EXISTS retail_transactions;
USE retail_business;

DROP TABLE IF EXISTS retail_transactions;
SELECT COUNT(*)
FROM retail_business.retail_transactions_cleaned;

USE retail_business;

ALTER TABLE retail_transactions_cleaned
MODIFY COLUMN source_sheet VARCHAR(20);
SHOW tables;

USE retail_business;

ALTER TABLE retail_transactions_cleaned
MODIFY COLUMN source_sheet VARCHAR(20);
DESCRIBE retail_transactions_cleaned;
USE retail_business;
SELECT COUNT(*)
FROM retail_transactions_cleaned;

TRUNCATE TABLE retail_transactions_cleaned;

USE retail_business;

LOAD DATA LOCAL INFILE
'C:/Users/WELCOME/Retail-Business-Intelligence/data/processed/retail_transactions_cleaned.csv'
INTO TABLE retail_transactions_cleaned
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    `Customer ID`,
    Country,
    source_sheet,
    Revenue,
    Transaction_Type
);
