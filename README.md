#  Sports Events Management — Database Architecture

This project encompasses the full lifecycle of designing, normalizing, and programming a relational database for a **Sports Events Management System**. It was developed as a two-phase project for the **Databases (Bases de Dados)** course at **Instituto Politécnico de Setúbal (IPS)**.

The system focuses strictly on the **Data Layer** (OLTP architecture) and the **Application Logic Layer** implemented directly within the DBMS (MySQL), ensuring data integrity, security, and abstraction before any frontend application interacts with it.

---

## Phase 1 — Conceptual & Logical Design

The first phase was dedicated to understanding the business model and designing the relational structure.

- **Business Rules & Requirements** — Modeled a system to handle sports championships, including teams, athletes, professional vs. amateur roles, and hierarchical structures (e.g., Captains).
- **Entity-Relationship Diagram (ERD)** — Developed using Crow's Foot notation, featuring complex relationships such as ternary associations, weak entities, generalizations, and recursive relationships.
- **Relational Model** — Translated the ERD into a highly normalized relational schema.

---

## Phase 2 — Physical Implementation & PL/SQL Programming

The second phase brought the model to life in **MySQL**, shifting focus from simple table creation to building a robust API at the database level.

- **Schema Creation & Data Population** — DDL scripts enforcing strict referential integrity, populated with mock data.
- **Advanced Querying** — Complex queries using `HAVING`, multiple `JOIN`s, subqueries, and statistical aggregations (e.g., team ranking, athlete performance, event participation metrics).
- **Application Logic (Stored Procedures & Functions)** — Routines such as `sp_criar_prova` and `sp_registar_resultado` abstract `INSERT` and `UPDATE` operations, preventing SQL Injection and encapsulating business logic.
- **Auditing & Monitoring (Triggers)** — Automated triggers to log structural changes (e.g., tracking previous vs. new race results) and maintain an audit trail of deleted records, avoiding raw `ON DELETE CASCADE` risks.

---

## Tech Stack

![MySQL](https://img.shields.io/badge/mysql-%2300000f.svg?style=for-the-badge&logo=mysql&logoColor=white)

| Tool | Purpose |
|---|---|
| **MySQL** | DBMS (OLTP architecture) |
| **ERDPlus** | Data modeling & ERD design |
| **SQL (DDL/DML)** | Schema creation and data manipulation |
| **PL/SQL** | Stored Procedures, Functions, Views, Triggers |

---

## Repository Structure

| File | Description |
|---|---|
| `create.sql` | DDL script to generate the database schema and constraints |
| `populate.sql` | DML script for the initial data load |
| `logic.sql` | All Views, Functions, Stored Procedures, and Triggers |
| `queries.sql` | Advanced data extraction and statistical queries |
| `results.sql` | Test scripts simulating real-world operations |
| `test_triggers.sql` | Scripts to validate stored procedures and triggers |

---

## Authors

- **Gonçalo Barracha** 