               ## Assignment ##
		## Data Extraction in ETL ##

-- Question 1: Describe different types of data sources used in ETL with suitable examples.
/* ETL can extract data from many kinds of sources, and each source has its own structure and extraction method. The main types are relational databases, flat files, APIs, cloud storage, web pages, and streaming sources. 
•	Relational databases: MySQL, PostgreSQL, Oracle, SQL Server. These store data in tables with rows and columns.
•	Flat files: CSV, TXT, JSON, XML, Excel files. These are common for small to medium data transfer.
•	APIs: REST or SOAP APIs used to fetch live or scheduled data from web services.
•	Cloud storage: Amazon S3, Google Drive, Azure Blob Storage. These store files that can be accessed remotely.
•	Web pages / web scraping: Data extracted from HTML pages when no API is available.
•	Streaming sources: Kafka, IoT sensors, logs, clickstreams. These provide continuous data flow.
Examples:
Sales data from MySQL, customer lists from CSV, live weather data from an API, and logs from server streams.
*/
-- Question 2: What is data extraction? Explain its role in the ETL pipeline.
/* Data extraction is the process of collecting data from source systems and bringing it into a staging area or 
ETL pipeline for further processing. It is the first step in ETL, before transformation and loading. 
Its role is important because:
•	It gathers raw data from different systems.
•	It prepares the data for cleaning and conversion.
•	It ensures data can be moved into a warehouse or target system.
•	It helps organizations combine data from multiple sources.
Example:
A company extracts sales records from its database, customer data from Excel, 
and website logs from an API before transforming and loading them into a data warehouse.
*/
-- Question 3: Explain the difference between CSV and Excel in terms of extraction and ETL usage.
/* CSV and Excel are both commonly used file formats in ETL, but they are different in structure and usage. 
CSV stands for Comma-Separated Values, and it stores data in plain text form where each line usually represents a row and each value is separated by a comma. 
Because of its simple format, CSV files are easy to read, fast to process, and widely supported by ETL tools. They are especially useful when large amounts of 
tabular data need to be transferred from one system to another. CSV files usually contain only one sheet and do not support advanced formatting or formulas.

Excel files, on the other hand, are spreadsheet files that can contain multiple sheets, formulas, formatting, charts, and cell-based data organization. 
This makes Excel very useful for manual data entry, reporting, and business analysis. However, in ETL processes, Excel files can be more complex to 
extract because ETL tools must handle multiple sheets, formulas, merged cells, and different formatting styles. Excel files are also generally larger and slower 
to process compared to CSV files. For this reason, CSV is often preferred for automated ETL tasks, while Excel is more commonly used when human users need to view or edit the data before extraction.
In short, CSV is simpler, faster, and more suitable for automated data extraction, whereas Excel is more flexible and user-friendly but harder to process in ETL workflows.
*/

-- Question 4: Explain the steps involved in extracting data from a relational database.
/* Extracting data from a relational database usually follows a clear sequence. 
1.	Connect to the database. Use a driver, connector, or ETL tool to access the database.
2.	Identify required tables. Select the tables or views that contain the needed data.
3.	Write SQL queries. Use SELECT statements to fetch the required rows and columns.
4.	Apply filters. Use conditions like date ranges or status values to limit the data.
5.	Extract incremental or full data. Full extraction pulls all records, while incremental extraction pulls only new or updated records.
6.	Store in staging area. The extracted data is placed in temporary storage for transformation.
Example:
An ETL job may connect to a customer database, run a query for only active customers, and load the result into staging for processing.
*/

-- Question 5: Explain three common challenges faced during data extraction.
/* Data extraction can face several practical problems. 
•	Data quality issues: Missing values, duplicate records, and inconsistent formats can make extraction difficult.
•	Large data volume: Very large files or tables can slow down extraction and consume memory.
•	Source system limitations: Some systems restrict access, have slow query performance, or limit API requests.
Other challenges may include changing schemas, network failures, and data security concerns.
Example:
If a CSV file has millions of rows and some columns contain mixed date formats, extraction becomes slower and less reliable.
*/

-- Question 6: What are APIs? Explain how APIs help in real-time data extraction.
/* API means Application Programming Interface. It is a way for one software system to communicate with another system using rules and endpoints. 
APIs help in real-time data extraction because:
•	They allow direct access to live data from external systems.
•	They can return data in formats like JSON or XML.
•	They support automated and scheduled data retrieval.
•	They reduce the need for manual file transfers.
Example:
A banking app may use an API to extract the latest account balance from a core banking system instantly.
*/
-- Question 7: Why are databases preferred for enterprise-level data extraction?
/* Databases are preferred in enterprises because they are reliable, scalable, structured, and secure. 
Reasons include:
•	Structured storage: Data is organized into tables, which makes querying easier.
•	Performance: Databases support indexing and optimized queries.
•	Data integrity: Constraints help maintain accuracy and consistency.
•	Security: Access control, roles, and permissions protect sensitive data.
•	Scalability: They can handle large volumes of business data.
Example:
A retail company may store sales, inventory, and customer records in databases because ETL tools can efficiently extract only the needed data using SQL.
*/

-- Question 8: What steps should an ETL developer take when extracting data from large CSV files (1GB+)?
/* When extracting large CSV files, an ETL developer should use memory-efficient and reliable methods. 
1.	Use chunk-based reading. Read the file in small parts instead of loading it fully into memory.
2.	Validate file structure. Check delimiters, encoding, headers, and missing values.
3.	Handle data cleaning early. Remove duplicates, fix broken rows, and standardize column formats.
4.	Use compression if available. Compressed files reduce storage and transfer time.
5.	Optimize storage and processing. Use staging tables, parallel processing, or distributed systems if needed.
6.	Log errors and progress. Keep track of failed rows and processing status.
7.	Test with a sample first. This helps identify issues before processing the full file.
Example:
For a 2 GB sales CSV, the ETL developer can read 100,000 rows at a time, validate them, and then load them into staging tables step by step.
*/
