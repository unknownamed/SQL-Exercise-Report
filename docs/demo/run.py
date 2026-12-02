from pathlib import Path
import sqlite3

folder = Path(__file__).resolve().parent
with sqlite3.connect(":memory:") as db:
    db.execute("PRAGMA foreign_keys = ON")
    db.executescript((folder / "sample.sql").read_text(encoding="utf-8"))
    query = (folder / "query.sql").read_text(encoding="utf-8")
    for course, instructor in db.execute(query):
        print(f"{course} | {instructor}")
