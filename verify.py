"""Run the lessons against a disposable PostgreSQL database with psycopg 3."""
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import time
import uuid

import psycopg

ROOT = Path(__file__).resolve().parent
DSN = os.environ["DATABASE_URL"]


def connect():
    return psycopg.connect(DSN, autocommit=True, options="-c statement_timeout=10000")


def run_lesson(db, folder):
    # Remove local changes at the end of each independent lesson, even on error.
    with db.transaction(force_rollback=True):
        db.execute("CREATE SCHEMA exercises")
        db.execute("SET LOCAL search_path = exercises")
        for source in sorted(folder.glob("materials/*.sql")):
            db.execute(source.read_text())
        files = sorted(folder.glob("src/ex*/*.sql"))
        for path in files:
            try:
                cur = db.execute(path.read_text())
                while cur.nextset():
                    pass
                check_result(db, path.stem, cur)
            except Exception as exc:
                raise RuntimeError(f"{path.name}: {exc}") from exc
        return len(files)


def check_result(db, name, cur):
    if name.startswith("team00"):
        costs = [row[0] for row in cur]
        expected = [80, 80] if name.endswith("00") else [80, 80, 95, 95, 95, 95]
        assert costs == expected, costs
    if name == "day09_ex08":
        rows = db.execute("SELECT * FROM fnc_fibonacci(10)").fetchall()
        assert [n for n, in rows] == [0, 1, 1, 2, 3, 5, 8]
        assert db.execute("SELECT count(*) FROM person_audit").fetchone() == (4,)
    if name == "day06_ex06":
        db.execute("DELETE FROM person_discounts WHERE id=1")
        current = db.execute("SELECT max(id) FROM person_discounts").fetchone()[0]
        assert db.execute("SELECT nextval('seq_person_discounts')").fetchone()[0] > current


def run_sessions(db, folder):
    # Committed setup is needed for both other connections to see the same data.
    files = sorted(folder.glob("src/ex*/*.sql"))
    for path in files:
        schema = "lesson_" + uuid.uuid4().hex
        db.execute(f"CREATE SCHEMA {schema}")
        try:
            db.execute(f"SET search_path = {schema}")
            db.execute((folder / "materials/model.sql").read_text())
            with connect() as a, connect() as b, ThreadPoolExecutor(1) as worker:
                a.execute(f"SET search_path = {schema}")
                b.execute(f"SET search_path = {schema}")
                replay(path, db, a, b, worker)
        finally:
            db.execute("RESET search_path")
            db.execute(f"DROP SCHEMA {schema} CASCADE")
    return len(files)


def replay(path, observer, a, b, worker):
    lesson = int(path.stem[-2:])
    expected = {2: "40001", 7: "40P01"}.get(lesson)
    failures = []
    pending = None
    snapshots = []

    def execute(conn, sql):
        try:
            cursor = conn.execute(sql)
            if cursor.description:
                snapshots.append(sorted(cursor.fetchall()))
        except psycopg.Error as exc:
            if not expected or exc.sqlstate != expected:
                raise
            failures.append(exc.sqlstate)

    # The second writer blocks until the first commits (or a deadlock is resolved).
    for line in path.read_text().splitlines():
        if line in ("-- A", "-- B"):
            conn = a if line == "-- A" else b
        elif line and not line.startswith("--"):
            if pending and conn is pending_conn:
                pending.result()
                pending = None
            if (conn is b and line.startswith("UPDATE") and lesson in (1, 2)) or (
                lesson == 7 and conn is a and "Summer Pizza" in line
            ):
                pending_conn = conn
                pending = worker.submit(execute, conn, line)
                deadline = time.monotonic() + 5
                while not observer.execute(
                    "SELECT pg_blocking_pids(%s)", (conn.info.backend_pid,)
                ).fetchone()[0]:
                    if pending.done() or time.monotonic() > deadline:
                        raise RuntimeError(f"{path}: expected a blocked update")
                    time.sleep(0.01)
            else:
                execute(conn, line)
    if pending:
        pending.result()
    assert failures == ([expected] if expected else []), (path, failures)
    if lesson == 0:
        assert snapshots[0] == snapshots[-1] != snapshots[1] == snapshots[2]
    if lesson in (3, 4, 5, 6):
        assert (snapshots[0] == snapshots[1]) == (lesson in (4, 6)), path


def main():
    count = 0
    with connect() as db:
        for folder in sorted(ROOT.glob("[0-9][0-9]-*")):
            if folder.name.startswith("10-"):
                n = run_sessions(db, folder)
            else:
                n = run_lesson(db, folder)
            print(f"{folder.name}: {n} passed")
            count += n
    print(f"{count} SQL exercises passed")


if __name__ == "__main__":
    main()
