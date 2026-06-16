# BookMyShow Database Design Assignment

## Objective

Design a normalized MySQL database schema for a BookMyShow-like ticket booking system.

The application should support the following functionality:

* Display the next 7 available dates for a theatre.
* Allow users to select a date.
* Display all movies running in the selected theatre on the selected date.
* Display all available show timings for each movie.

This assignment includes:

1. Identifying entities and their attributes.
2. Designing normalized database tables.
3. Writing executable MySQL CREATE TABLE statements.
4. Adding sample data.
5. Writing an SQL query to display all shows for a given date at a given theatre.

---

# Assumptions

The following assumptions were made while designing the database:

* One theatre can have multiple screens.
* One screen belongs to only one theatre.
* One movie can have multiple shows.
* One screen can host multiple shows on different dates and times.
* Each show is associated with one movie and one screen.
* The assignment focuses only on displaying movies and show timings and does not include user bookings or seat selection.

---

# Entities and Attributes

## 1. Theatre

| Attribute    | Data Type    | Description       |
| ------------ | ------------ | ----------------- |
| theatre_id   | INT          | Unique identifier |
| theatre_name | VARCHAR(100) | Theatre name      |
| city         | VARCHAR(100) | City              |
| address      | VARCHAR(200) | Theatre address   |

---

## 2. Movie

| Attribute        | Data Type    | Description       |
| ---------------- | ------------ | ----------------- |
| movie_id         | INT          | Unique identifier |
| movie_name       | VARCHAR(100) | Movie name        |
| language         | VARCHAR(50)  | Movie language    |
| certificate      | VARCHAR(10)  | U / UA            |
| duration_minutes | INT          | Movie duration    |

---

## 3. Screen

| Attribute   | Data Type   | Description       |
| ----------- | ----------- | ----------------- |
| screen_id   | INT         | Unique identifier |
| theatre_id  | INT         | Foreign key       |
| screen_name | VARCHAR(50) | Screen name       |
| capacity    | INT         | Number of seats   |

---

## 4. Movie_Show

| Attribute | Data Type | Description       |
| --------- | --------- | ----------------- |
| show_id   | INT       | Unique identifier |
| movie_id  | INT       | Foreign key       |
| screen_id | INT       | Foreign key       |
| show_date | DATE      | Show date         |
| show_time | TIME      | Show time         |

---

# Entity Relationships

The relationships between entities are:

* One Theatre can have multiple Screens.
* One Screen can have multiple Shows.
* One Movie can have multiple Shows.

Relationship diagram:

Theatre (1) -------- (M) Screen

Screen (1) -------- (M) Movie_Show

Movie (1) -------- (M) Movie_Show

---

# Table Structures

## Theatre

Primary Key:

* theatre_id

---

## Movie

Primary Key:

* movie_id

---

## Screen

Primary Key:

* screen_id

Foreign Key:

* theatre_id → theatre(theatre_id)

---

## Movie_Show

Primary Key:

* show_id

Foreign Keys:

* movie_id → movie(movie_id)
* screen_id → screen(screen_id)

---

# Sample Data

## Theatre

| theatre_id | theatre_name | city      | address     |
| ---------- | ------------ | --------- | ----------- |
| 1          | PVR Nexus    | Bangalore | Koramangala |

---

## Movie

| movie_id | movie_name                | language | certificate | duration_minutes |
| -------- | ------------------------- | -------- | ----------- | ---------------- |
| 1        | Dasara                    | Telugu   | UA          | 156              |
| 2        | Kisi Ka Bhai Kisi Ki Jaan | Hindi    | UA          | 145              |
| 3        | Tu Jhoothi Main Makkaar   | Hindi    | UA          | 150              |
| 4        | Avatar: The Way of Water  | English  | U           | 192              |

---

## Screen

| screen_id | theatre_id | screen_name | capacity |
| --------- | ---------- | ----------- | -------- |
| 1         | 1          | Screen 1    | 180      |
| 2         | 1          | Screen 2    | 220      |
| 3         | 1          | Screen 3    | 250      |

---

## Movie_Show

| show_id | movie_id | screen_id | show_date  | show_time |
| ------- | -------- | --------- | ---------- | --------- |
| 1       | 1        | 1         | 2026-04-25 | 12:15:00  |
| 2       | 2        | 2         | 2026-04-25 | 01:00:00  |
| 3       | 2        | 2         | 2026-04-25 | 04:10:00  |
| 4       | 2        | 2         | 2026-04-25 | 06:20:00  |
| 5       | 2        | 2         | 2026-04-25 | 07:20:00  |
| 6       | 2        | 2         | 2026-04-25 | 10:30:00  |
| 7       | 3        | 3         | 2026-04-25 | 01:15:00  |
| 8       | 4        | 1         | 2026-04-25 | 01:20:00  |

---

# Database Normalization

## First Normal Form (1NF)

* Each table contains atomic values.
* Each row has a unique primary key.
* No repeating groups are present.

---

## Second Normal Form (2NF)

* The database is already in 1NF.
* All non-key attributes are fully dependent on their primary key.

---

## Third Normal Form (3NF)

* The database is already in 2NF.
* There are no transitive dependencies.
* Movie information is stored only in the Movie table.
* Theatre information is stored only in the Theatre table.

---

## Boyce-Codd Normal Form (BCNF)

* Every determinant is a candidate key.
* All tables satisfy BCNF rules.

---

# P2 SQL Query

The following query lists all shows running on a given date at a given theatre along with their show timings.

```sql
SELECT
    t.theatre_name,
    m.movie_name,
    ms.show_date,
    ms.show_time

FROM movie_show ms

JOIN movie m
ON ms.movie_id = m.movie_id

JOIN screen s
ON ms.screen_id = s.screen_id

JOIN theatre t
ON s.theatre_id = t.theatre_id

WHERE
t.theatre_name = 'PVR Nexus'

AND
ms.show_date = '2026-04-25'

ORDER BY
m.movie_name,
ms.show_time;
```

---

# Conclusion

A normalized MySQL database schema was designed for a BookMyShow-like ticketing platform. The database follows 1NF, 2NF, 3NF and BCNF rules and efficiently supports displaying movies and show timings for a selected theatre and date.
