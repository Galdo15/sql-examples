# 🗄️ SQL Examples

A collection of SQL database examples demonstrating schema design, data modeling, and practical queries.
Written for SQLite — compatible with MySQL and PostgreSQL with minor adjustments.

---

## 📂 Examples

### `movies_db.sql` — Movie Database

A sample entertainment database with movies, directors, actors, and genres.

**Schema (4 tables):**

```
genres          directors
───────         ──────────
id              id
name            full_name
                nationality

movies                      actors
──────                      ──────
id                          id
title                       full_name
release_year                birth_year
rating
duration_min        movie_cast (junction table)
genre_id ──┐        ──────────────────────────
director_id─┘       movie_id
box_office_m        actor_id
                    role_name
```

**Includes 10 example queries covering:**

| Query | Concepts Used |
|---|---|
| All movies by rating | `ORDER BY` |
| Movies rated above 8.5 | `WHERE` filter |
| Movies per genre | `JOIN` + `GROUP BY` |
| Movies with director name | `INNER JOIN` |
| Top 5 highest-grossing | `ORDER BY` + `LIMIT` |
| Avg rating per director | `AVG()` + `HAVING` |
| Cast list for a movie | Multi-table `JOIN` |
| Actors in multiple movies | `GROUP BY` + `HAVING COUNT` |
| Recent high-rated movies | Multiple `WHERE` conditions |
| Box office per director | `SUM()` + `AVG()` aggregates |

---

## ▶️ How to Run

**Option 1 — SQLite (command line):**
```bash
# Install SQLite if needed: https://sqlite.org/download.html
sqlite3 movies.db < movies_db.sql
sqlite3 movies.db

# Then run any query, for example:
SELECT title, rating FROM movies ORDER BY rating DESC;
```

**Option 2 — DB Browser for SQLite (GUI, recommended for beginners):**
1. Download free from: https://sqlitebrowser.org
2. Open the app → *New Database* → name it `movies.db`
3. Go to *Execute SQL* tab
4. Paste the contents of `movies_db.sql` and click ▶️ Run

**Option 3 — Online (no install needed):**
1. Go to https://sqliteonline.com
2. Paste the file contents and run

---

## 🔧 Compatibility

| Database | Status |
|---|---|
| SQLite | ✅ Fully compatible |
| MySQL | ✅ Compatible (change `AUTOINCREMENT` → `AUTO_INCREMENT`) |
| PostgreSQL | ✅ Compatible (change `AUTOINCREMENT` → `SERIAL`) |

---

## 🚀 Getting Started

```bash
git clone https://github.com/your-username/sql-examples.git
cd sql-examples
sqlite3 movies.db < movies_db.sql
```

---

## 👤 Author

**Jose Alvarez**  
Available for freelance SQL work: database design, queries, data analysis, and data entry.  
📧 galdo0720@gmail.com
github.com/Galdo15
