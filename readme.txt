Assignment 1: Ocean Odyssey – Cruise Booking Database

📌 Overview
This project was developed as part of FIT2094 Databases at Monash University.
It involved designing and implementing a relational database system for Ocean Odyssey, a fictional global cruise company.

🎯 Learning Outcomes
✔ Designed an ERD from business requirements
✔ Applied normalisation (UNF → 1NF → 2NF → 3NF)
✔ Built a logical model in Oracle Data Modeler
✔ Generated SQL DDL scripts and executed schema creation in Oracle
✔ Documented assumptions and design decisions
✔ Used GitLab with structured commits to manage project progress

📂 Project Deliverables
oo_conceptual.pdf – Conceptual ERD (Crow’s Foot notation)
oo_normalisation.pdf – Step-by-step normalisation to 3NF
oo_logical.pdf – Logical ERD (Oracle Data Modeler)
oo_model.zip – Full Oracle Data Modeler project files
oo_schema.sql – SQL DDL script (with DROP + CREATE statements)
oo_schema_output.txt – Execution log from Oracle SQL*Plus
oo_assumptions.pdf – Documented assumptions

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Assignment2: Run Database Project

📌 Overview
This project was developed as part of FIT2094 Databases.
It involves designing and implementing a relational database (Oracle SQL) and applying NoSQL (MongoDB) to meet user requirements for a real-world inspired scenario:
the Run (RM) Carnival, a running event held across different campuses and seasons.

🎯 Learning Outcomes
✔ Applied the theories of the relational database model
✔ Implemented a relational database design with appropriate constraints
✔ Managed data using SQL DML operations and transaction boundaries
✔ Designed and executed SQL queries (basic → advanced)
✔ Compared relational and non-relational database approaches
✔ Implemented MongoDB queries for data extraction and aggregation

📂 Project Tasks
Task 1: DDL
Completed missing CREATE TABLE and CONSTRAINT definitions for:
COMPETITOR
ENTRY
TEAM

Task 2: Populate Sample Data
Inserted 15 competitors, 30 event entries, and 5 teams with realistic relationships.
Ensured data validates schema rules (unique emails, phone numbers, valid start/finish times).

Task 3: DML Operations
Used sequences to auto-generate IDs.
Inserted, updated, and deleted competitors, entries, teams, and charities with proper transaction handling.

Task 4: Database Modifications
Added new attributes (e.g., completed events count).
Supported competitors backing multiple charities with fund allocation percentages.

Task 5: Advanced SQL Queries
Reports included:
Most popular team names across carnivals
Current record holders per event type
Entry distribution per carnival and event type with percentages

Task 6: MongoDB Integration
Exported relational data into JSON documents.
Wrote MongoDB queries for aggregation, team listings, and competitor details.
