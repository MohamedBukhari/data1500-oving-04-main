# 📝 Oppgavesett 1.4 – Databasesystem for Nettbasert Undervisning

---

## Del 1 – Conceptual Data Model


The system consists of the following entities:

- USERS
- STUDENTS
- TEACHERS
- CLASSROOMS
- GROUPS
- MESSAGES
- POSTS

*Relationships and Cardinalities:*

1. A USER can be either a STUDENT or a TEACHER (specialization).
2. A TEACHER is responsible for one or more CLASSROOMS, and each CLASSROOM has exactly one responsible TEACHER (1:N).
3. A GROUP contains many USERS, and a USER can belong to many GROUPS (M:N).
4. A GROUP can have access to many CLASSROOMS, and a CLASSROOM can be accessed by many GROUPS (M:N).
5. A CLASSROOM contains many MESSAGES, and each MESSAGE belongs to one CLASSROOM (1:N).
6. A CLASSROOM contains many POSTS, and each POST belongs to one CLASSROOM (1:N).
7. A USER can send many MESSAGES, and each MESSAGE has exactly one sender (1:N).
8. A USER can write many POSTS, and each POST has exactly one author (1:N).
9. A POST can reply to another POST, forming a recursive relationship (1:N).

*ER Diagram (Mermaid):*

```mermaid
erDiagram
    USERS ||--o{ STUDENTS : is
    USERS ||--o{ TEACHERS : is
    TEACHERS ||--o{ CLASSROOMS : responsible_for
    GROUPS }o--o{ USERS : contains
    GROUPS }o--o{ CLASSROOMS : has_access_to
    CLASSROOMS ||--o{ MESSAGES : contains
    CLASSROOMS ||--o{ POSTS : contains
    USERS ||--o{ MESSAGES : sender
    USERS ||--o{ POSTS : author
    POSTS ||--o{ POSTS : replies_to