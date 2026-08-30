# International Debt Analysis

## 📌 Project Overview

**International Debt Analysis** is a web-based application developed to analyze and visualize international debt and economic data of different countries.

The application connects to a **MySQL database** and displays country-specific information such as:

* Total Debt
* GDP
* Debt Records
* Currency
* Country Details
* SQL Query Results

Users can select different countries from the dashboard and view their corresponding real database information.

---

## 🎯 Objectives

The main objectives of this project are:

1. To analyze international debt data.
2. To display country-wise economic information.
3. To connect a Java web application with a MySQL database.
4. To provide an interactive dashboard for viewing data.
5. To execute predefined SQL queries and display their results.
6. To make large datasets easier to understand through a user-friendly interface.

---

## 🛠️ Technologies Used

### Frontend

* HTML
* CSS
* JavaScript
* JSP

### Backend

* Java
* Jakarta Servlets
* JDBC

### Database

* MySQL

### Build Tool

* Apache Maven

### Server

* Apache Tomcat 10.1+

### Java Version

* Java 21

---

## 📂 Project Structure

```text
InternationalDebtAnalysis
│
├── pom.xml
├── mvnw
├── mvnw.cmd
│
└── src
    ├── main
    │   ├── java
    │   │   └── com
    │   │       └── debtanalysis
    │   │           ├── controller
    │   │           │   ├── HomeServlet.java
    │   │           │   ├── OutputServlet.java
    │   │           │   └── QueryServlet.java
    │   │           │
    │   │           ├── dao
    │   │           │   └── DashboardDAO.java
    │   │           │
    │   │           ├── model
    │   │           │   ├── Country.java
    │   │           │   └── DebtRecord.java
    │   │           │
    │   │           └── util
    │   │               ├── DBConnection.java
    │   │               └── TestConnection.java
    │   │
    │   ├── resources
    │   │
    │   └── webapp
    │       ├── index.jsp
    │       ├── query.jsp
    │       ├── output.jsp
    │       │
    │       ├── css
    │       │   └── style.css
    │       │
    │       ├── js
    │       │   └── script.js
    │       │
    │       ├── images
    │       │
    │       └── WEB-INF
    │           └── web.xml
    │
    └── test
```

---

## 🗄️ Database

The project uses MySQL database:

```text
Database Name:
international_debt_db
```

The Java application connects to MySQL using JDBC.

Default database configuration:

```text
Host: localhost
Port: 3306
Database: international_debt_db
Username: root
Password: empty
```

The database contains country, debt, and GDP-related information.

---

## 📊 Main Features

### 1. Country Dashboard

The dashboard displays information for the selected country.

The application can display:

* Country Name
* Country Flag
* Total Debt
* Number of Debt Records
* Currency
* Latest GDP
* GDP Year

---

### 2. Country Selection

Users can select different countries.

When a country is selected, the application retrieves its information from the MySQL database and dynamically displays the corresponding values.

---

### 3. Debt Analysis

The application calculates the total debt for a selected country using SQL aggregation.

Example:

```sql
SELECT COALESCE(SUM(d.amount_usd),0)
FROM debt_records d
JOIN countries c
ON d.country_id = c.country_id
WHERE c.country_code = ?;
```

---

### 4. GDP Information

The application retrieves the latest available GDP value for the selected country.

```sql
SELECT g.gdp_value, g.gdp_year
FROM gdp g
JOIN countries c
ON g.country_id = c.country_id
WHERE c.country_code = ?
ORDER BY g.gdp_year DESC
LIMIT 1;
```

---

### 5. Currency Information

The most frequently used currency in the debt records for the selected country is displayed.

---

### 6. SQL Query Output

The project provides a query-output page where database results are displayed in a table.

Users can:

* View query results
* Search records
* Show or hide columns
* Navigate back to the dashboard

---

## 🔄 Application Flow

```text
User
  │
  ▼
Dashboard (index.jsp)
  │
  ▼
Select Country
  │
  ▼
Java/JSP
  │
  ▼
DBConnection
  │
  ▼
MySQL Database
  │
  ▼
Retrieve Country / Debt / GDP Data
  │
  ▼
Display Results
```

For SQL analysis:

```text
User
  │
  ▼
Select Query
  │
  ▼
QueryServlet
  │
  ▼
DashboardDAO
  │
  ▼
MySQL
  │
  ▼
output.jsp
  │
  ▼
Display Query Results
```

---

## ⚙️ Requirements

Before running the project, install:

* Java JDK 21
* Apache Maven
* MySQL Server
* Apache Tomcat 10.1+
* IntelliJ IDEA / Eclipse / another Java IDE

---

## 🚀 How to Run

### Step 1: Start MySQL

Start MySQL using XAMPP or your MySQL installation.

Make sure MySQL is running on:

```text
localhost:3306
```

---

### Step 2: Create the Database

Create:

```sql
CREATE DATABASE international_debt_db;
```

Then import/create the required project tables and data.

---

### Step 3: Check Database Connection

The database connection is configured in:

```text
src/main/java/com/debtanalysis/util/DBConnection.java
```

Current configuration:

```java
private static final String URL =
    "jdbc:mysql://localhost:3306/international_debt_db";

private static final String USER = "root";

private static final String PASSWORD = "";
```

Change the username or password if your MySQL configuration is different.

---

### Step 4: Build the Project

Open the project folder in IntelliJ IDEA and run:

```bash
mvn clean package
```

The WAR file will be generated in:

```text
target/InternationalDebtAnalysis.war
```

---

### Step 5: Deploy to Tomcat

Deploy:

```text
InternationalDebtAnalysis.war
```

to the Tomcat `webapps` folder.

Start Apache Tomcat.

---

### Step 6: Open the Application

Open the application in a browser using your Tomcat URL, for example:

```text
http://localhost:8080/InternationalDebtAnalysis/
```

---

## 🔐 Database Connection

The project uses **JDBC** to communicate with MySQL.

The MySQL Connector/J dependency is included in `pom.xml`:

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>
```

---

## 📦 Maven Dependencies

The project uses:

### Jakarta Servlet API

```xml
<dependency>
    <groupId>jakarta.servlet</groupId>
    <artifactId>jakarta.servlet-api</artifactId>
    <version>6.1.0</version>
    <scope>provided</scope>
</dependency>
```

### MySQL Connector/J

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>
```

---

## 🧩 Important Classes

### `DBConnection.java`

Responsible for establishing the connection between the Java application and MySQL database.

### `DashboardDAO.java`

Responsible for executing SQL queries and retrieving database results.

### `Country.java`

Model class representing country information.

### `DebtRecord.java`

Model class representing debt information.

### `HomeServlet.java`

Handles the home/dashboard-related request processing.

### `QueryServlet.java`

Handles SQL query-related requests.

### `OutputServlet.java`

Handles query output requests.

---

## 🎨 User Interface

The application provides a dashboard-style interface with:

* Country selection
* Country flags
* Debt statistics
* GDP information
* Currency information
* SQL query pages
* Search functionality
* Dynamic table columns

CSS is located at:

```text
src/main/webapp/css/style.css
```

JavaScript is located at:

```text
src/main/webapp/js/script.js
```

---

## 🔍 Data Analysis

The project uses SQL operations such as:

* `SELECT`
* `JOIN`
* `SUM()`
* `COUNT()`
* `GROUP BY`
* `ORDER BY`
* `LIMIT`
* `COALESCE()`

These operations allow the application to analyze debt and economic information efficiently.

---

## 🌟 Future Enhancements

Possible future improvements include:

* Interactive charts and graphs
* Debt-to-GDP ratio analysis
* Year-wise debt trends
* Country comparison
* Export results to CSV/PDF
* Advanced filtering
* Admin panel
* User authentication
* Real-time economic data integration

---

## 👩‍💻 Project Type

**Project:** International Debt Analysis
**Type:** Java Web Application
**Architecture:** JSP + Servlet + JDBC + MySQL
**Build:** Maven
**Deployment:** WAR
**Java:** JDK 21

---

## 📄 License

This project is developed for educational and academic purposes.

```

You can save this as **`README.md`** in the main `InternationalDebtAnalysis` folder, at the same level as `pom.xml`.
```
