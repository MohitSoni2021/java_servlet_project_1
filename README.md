# Student Manager — Java Servlet + JSP Web App

A simple full-stack web application built with **Java Servlets**, **JSP**, **JDBC**, and **MySQL**. It lets you add and view student records through both a REST-like servlet endpoint and a server-rendered JSP page.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 8+ |
| Web | Java Servlet API 4.0, JSP |
| Database | MySQL 8 |
| JDBC Driver | MySQL Connector/J 8.4.0 |
| Build | Apache Maven |
| Server | Apache Tomcat |
| Styling | Tailwind CSS (CDN) |

---

## Project Structure

```
project_1/
├── src/
│   └── main/
│       ├── java/com/user/
│       │   ├── DBconnection.java       # JDBC connection factory
│       │   ├── ConnectionCheck.java    # Standalone DB connectivity tester
│       │   └── StudentServlet.java     # Servlet handling GET and POST for /students
│       └── webapp/
│           ├── index.jsp               # Client-rendered SPA (Fetch API + Tailwind)
│           ├── server.jsp              # Server-rendered student table (JSP + JDBC)
│           └── WEB-INF/
│               └── web.xml            # Servlet mappings and welcome file
├── schema.sql                          # MySQL database and table DDL
├── pom.xml                             # Maven build descriptor
└── run.js                              # Helper script: build + Tomcat deploy
```

---

## Prerequisites

- Java 8 or later
- Apache Maven 3.x
- Apache Tomcat 9.x
- MySQL 8.x server running locally

---

## Database Setup

Run the provided SQL script against your MySQL instance to create the database and table:

```bash
mysql -u root -p < schema.sql
```

This creates:
- **Database:** `project_1_java`
- **Table:** `users` with columns `id`, `name`, `marks`

### Default DB credentials (see `DBconnection.java`)

```
Host: localhost:3306
Database: project_1_java
Username: root
Password: root
```

> **Note:** Change these credentials in `src/main/java/com/user/DBconnection.java` before deploying to any non-local environment.

---

## Build

```bash
mvn clean package
```

This produces `target/project_1.war`.

---

## Deploy to Tomcat

### Manual

Copy the WAR to your Tomcat `webapps/` directory:

```bash
cp target/project_1.war $CATALINA_HOME/webapps/
```

### With the helper script

```bash
node run.js
```

This runs `mvn clean package`, then issues Tomcat `clean` and `deploy` commands sequentially.

---

## Usage

Once deployed, open your browser and navigate to:

| URL | Description |
|---|---|
| `http://localhost:8080/project_1/` | Client-rendered home page (`index.jsp`) |
| `http://localhost:8080/project_1/serverfile` | Server-rendered student list (`server.jsp`) |
| `http://localhost:8080/project_1/students` | REST endpoint (JSON — GET / POST) |

### REST API — `/students`

**GET** — Retrieve all students

```bash
curl http://localhost:8080/project_1/students
```

Response:
```json
[
  { "id": 1, "name": "Alice", "marks": 92 },
  { "id": 2, "name": "Bob",   "marks": 74 }
]
```

**POST** — Add a new student

```bash
curl -X POST http://localhost:8080/project_1/students \
  -d "name=Alice&marks=92"
```

Response:
```json
{ "message": "Student added successfully" }
```

---

## Grading Logic

| Marks | Grade |
|---|---|
| ≥ 90 | A+ |
| ≥ 75 | A  |
| ≥ 60 | B  |
| ≥ 45 | C  |
| < 45 | F  |

---

## Testing the DB Connection

Run `ConnectionCheck` directly to verify your JDBC connection without starting Tomcat:

```bash
mvn compile exec:java -Dexec.mainClass="com.user.ConnectionCheck"
```

Expected output: `DB connected: true`

---

## License

This project is intended for learning purposes.
