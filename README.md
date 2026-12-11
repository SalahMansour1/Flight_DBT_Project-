✈️ Flight Data Warehouse & Analytics Project

A Flight Data Warehouse and Analytics project built using Snowflake, dbt, SQL, and Power BI to transform flight data, analyze flight delays, and evaluate airline performance.

The project demonstrates practical Data Engineering concepts, including data warehousing, SQL transformations, data modeling, data lineage, and analytical reporting.

⸻

📌 Table of Contents

* Project Overview
* Business Objectives
* Technologies Used
* Data Architecture
* Data Modeling
* Data Transformation
* Data Lineage
* Power BI Dashboard
* Repository Structure
* How to Run
* Key Skills Demonstrated

⸻

🎯 Project Overview

This project focuses on developing a structured data warehouse for flight-related data using Snowflake as the cloud data warehouse and dbt for SQL-based data transformations.

The transformed data is prepared for analytical purposes and visualized through Power BI dashboards.

The main goal is to turn raw flight data into structured, meaningful information that helps analyze flight operations, identify delay patterns, and evaluate airline performance.

🎯 Business Objectives

* Analyze flight delays and operational performance.
* Evaluate airline and carrier performance.
* Organize flight data into a structured data warehouse.
* Transform raw data into analytics-ready datasets.
* Provide insights through interactive Power BI dashboards.
* Maintain clear data models and transformation dependencies.

⸻

🛠️ Technologies Used

Technology	Purpose
Snowflake	Cloud Data Warehousing
dbt	Data Transformation and Modeling
SQL	Data Processing and Querying
Power BI	Data Visualization and Reporting
Git & GitHub	Version Control and Documentation

⸻

🏗️ Data Architecture

The project follows a data warehousing and analytics workflow:

1. Source Data: Flight-related data used for analysis.
2. Snowflake: Stores and manages the data in a cloud data warehouse.
3. dbt: Applies SQL transformations and organizes analytical data models.
4. Power BI: Connects to prepared data to build interactive dashboards and reports.

Data Flow

Source Data → Snowflake → dbt Transformations → Analytical Models → Power BI

⸻

🗄️ Data Modeling

Data modeling is an important part of this project.

An Entity Relationship Diagram (ERD) was created to illustrate the data warehouse structure and relationships between entities.

The data modeling process focuses on:

* Organizing data into structured tables.
* Defining relationships between data entities.
* Supporting analytical queries and reporting.
* Creating a data structure suitable for business analysis.

Entity Relationship Diagram (ERD)

⸻

🔄 Data Transformation

dbt is used to manage SQL-based transformations within Snowflake.

The transformation workflow focuses on:

* Organizing SQL transformation logic into dbt models.
* Preparing structured datasets for analytics.
* Managing dependencies between transformation models.
* Maintaining reusable and organized SQL code.

⸻

🔗 Data Lineage

Data lineage provides visibility into how data moves between transformation models and how different models depend on each other.

The dbt lineage graph helps understand:

* Model dependencies.
* Data transformation flow.
* Relationships between upstream and downstream models.
* The overall structure of the transformation pipeline.

dbt Lineage Graph

⸻

📊 Power BI Dashboard

Power BI is used to visualize the transformed flight data and provide analytical insights into flight operations.

The dashboard focuses on:

* Flight delay analysis.
* Airline and carrier performance.
* Operational trends and patterns.
* Interactive data exploration.

Dashboard Screenshots

Dashboard screenshots and the complete Power BI report are available in the Powerbi directory.

View Power BI Dashboard Files

⸻

📁 Repository Structure

Flight_DBT_Project/
│
├── dbt/
│   └── dbt project files and SQL models
│
├── snowflake/
│   └── Snowflake-related project files
│
├── Powerbi/
│   ├── Power BI report (.pbix)
│   └── Screenshots/
│
├── docs/
│   ├── ERD.png
│   └── lineage_graph.png
│
├── .gitignore
│
└── README.md

⸻

⚙️ How to Run

Prerequisites

* Python
* dbt with the Snowflake adapter
* A Snowflake account
* Git

Setup

1. Clone the repository:

git clone https://github.com/SalahMansour1/Flight_DBT_Project-.git

2. Navigate to the dbt project directory:

cd Flight_DBT_Project-/dbt

3. Configure your Snowflake connection in your local dbt profiles configuration.
4. Install project dependencies:

dbt deps

5. Run dbt models:

dbt run

6. Execute configured dbt tests:

dbt test

Note: Successful execution requires the appropriate Snowflake credentials and project configuration.

⸻

💡 Key Skills Demonstrated

* SQL and data transformation.
* Cloud data warehousing with Snowflake.
* Data modeling and database design.
* dbt development and model dependencies.
* Data lineage and documentation.
* Analytical data preparation.
* Power BI dashboard development.
* Git and GitHub version control.

⸻

👨‍💻 Author

Salah Mansour

Computer Science Graduate | Data Engineering

* GitHub: SalahMansour1
* LinkedIn: https://www.linkedin.com/in/salah-mansour11

⸻

⭐ If you find this project useful, feel free to explore the repository.
