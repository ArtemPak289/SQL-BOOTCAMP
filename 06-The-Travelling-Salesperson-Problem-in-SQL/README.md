# Module 06: The Travelling Salesperson Problem in SQL

This module demonstrates advanced graph traversal capabilities using recursive Common Table Expressions (CTEs) to solve the Travelling Salesperson Problem (TSP) directly inside PostgreSQL.

## 🧠 Key Learnings
- Constructing recursive queries with base and recursive members (`WITH RECURSIVE`).
- Simulating graph traversals (nodes, edges, weights) using relational models.
- Tracking array collections in SQL (`path || next_node`) to detect loops.
- Determining Hamiltonian paths (visiting all nodes exactly once) and calculating the global minimum cost path.

## 📂 Subdirectory Structure
- `/src`: Contains recursive pathfinding scripts.
