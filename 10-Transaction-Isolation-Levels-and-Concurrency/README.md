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
