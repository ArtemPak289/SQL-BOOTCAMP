# Module 10: Transaction Isolation Levels & Concurrency

This module explores transaction concurrency controls, lock mechanics, and anomalies under varying isolation levels.

## 🧠 Key Learnings
- Configuring transaction parameters in PostgreSQL (`BEGIN ISOLATION LEVEL ...`).
- Identifying transaction anomalies:
  - **Dirty Reads** (reading uncommitted writes).
  - **Non-Repeatable Reads** (re-reading rows modified/committed by concurrent sessions).
  - **Phantom Reads** (observing newly inserted rows committed by concurrent sessions).
  - **Serialization Failures** (overlapping concurrent modifications on serialized tables).
- Observing the behavior of `READ COMMITTED`, `REPEATABLE READ`, and `SERIALIZABLE` isolation models.
- Analyzing lock states and transaction rollback resolution.

## 📂 Subdirectory Structure
- `/src`: Contains transaction logs (`day08_ex00.sql` to `day08_ex07.sql`) simulating multi-session database environments.

## Replaying the exercises

Start from a fresh copy of `materials/model.sql` **for each exercise**. Open
two PostgreSQL connections to that database. Execute each statement in the
session marked by the preceding `-- A` or `-- B`. When an update blocks,
leave it running and issue the next step in the other session.

- 00 checks visibility before rollback and after commit.
- 01 and 02 compare concurrent writes. In 02 the second writer should get
  SQLSTATE 40001 when the first commits.
- 03 through 06 compare repeated reads and aggregates under different
  isolation levels.
- 07 locks the two rows in reverse order. PostgreSQL should abort one
  transaction with SQLSTATE 40P01. Either connection can be the victim.

The root `verify.py` runs these steps automatically, using a separate
observer to wait for actual lock contention before proceeding.
