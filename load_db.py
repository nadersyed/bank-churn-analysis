"""Load the raw bank customer CSV into a SQLite database (bank.db).

Run:  python load_db.py
"""
import csv
import sqlite3
from pathlib import Path

ROOT = Path(__file__).parent
CSV_PATH = ROOT / "data" / "Churn_Modelling.csv"
DB_PATH = ROOT / "bank.db"
SCHEMA = ROOT / "sql" / "01_schema.sql"


def main():
    conn = sqlite3.connect(DB_PATH)
    conn.executescript(SCHEMA.read_text())

    with open(CSV_PATH, newline="") as f:
        rows = [
            (
                int(r["CustomerId"]), r["Surname"], int(r["CreditScore"]),
                r["Geography"], r["Gender"], int(r["Age"]), int(r["Tenure"]),
                float(r["Balance"]), int(r["NumOfProducts"]), int(r["HasCrCard"]),
                int(r["IsActiveMember"]), float(r["EstimatedSalary"]), int(r["Exited"]),
            )
            for r in csv.DictReader(f)
        ]

    conn.executemany(
        "INSERT INTO customers VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)", rows
    )
    conn.commit()

    # Basic data-quality checks before any analysis
    cur = conn.cursor()
    total = cur.execute("SELECT COUNT(*) FROM customers").fetchone()[0]
    dupes = cur.execute(
        "SELECT COUNT(*) - COUNT(DISTINCT customer_id) FROM customers"
    ).fetchone()[0]
    print(f"Loaded {total:,} customers into {DB_PATH.name} ({dupes} duplicate IDs)")
    conn.close()


if __name__ == "__main__":
    main()
