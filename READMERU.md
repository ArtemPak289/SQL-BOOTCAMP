# PostgreSQL Advanced Database Engineering & Analytics (Продвинутое проектирование баз данных и аналитика)

Комплексная коллекция готовых к продакшену архитектурных решений, аналитических запросов, оптимизаций и решений для администрирования баз данных PostgreSQL. Этот репозиторий демонстрирует продвинутые возможности PostgreSQL — от реляционного проектирования до сложных аналитических запросов, уровней изоляции транзакций и хранилищ данных.

---

## 🍕 Схема базы данных (Система доставки пиццы)

Модель базы данных представляет собой систему доставки пиццы, отслеживающую клиентов, пиццерии, меню, визиты клиентов и заказы.

```mermaid
erDiagram
    PERSON {
        bigint id PK
        varchar name
        integer age
        varchar gender
        varchar address
    }
    PIZZERIA {
        bigint id PK
        varchar name
        numeric rating
    }
    MENU {
        bigint id PK
        bigint pizzeria_id FK
        varchar pizza_name
        numeric price
    }
    PERSON_VISITS {
        bigint id PK
        bigint person_id FK
        bigint pizzeria_id FK
        date visit_date
    }
    PERSON_ORDER {
        bigint id PK
        bigint person_id FK
        bigint menu_id FK
        date order_date
    }

    PIZZERIA ||--o{ MENU : "offers"
    PERSON ||--o{ PERSON_VISITS : "visits"
    PIZZERIA ||--o{ PERSON_VISITS : "receives"
    PERSON ||--o{ PERSON_ORDER : "places"
    MENU ||--o{ PERSON_ORDER : "contains"
```

---

## 📂 Структура портфолио

Это портфолио разделено на 12 структурированных модулей, каждый из которых посвящен отдельной теме проектирования SQL:

| Модуль | Название | Направление и ключевые концепции |
| :--- | :--- | :--- |
| **01** | [Relational SQL Basics](./01-Relational-Data-Model-and-SQL-Basics) | Базовые выборки, логические операторы, фильтры, операции с датами и простая сортировка. |
| **02** | [Data Retrieval & Joins](./02-Data-Retrieval-and-Joins) | INNER JOIN, LEFT/RIGHT JOIN, FULL JOIN, перекрестные соединения (cross join) и операции над множествами (`UNION`, `INTERSECT`, `EXCEPT`). |
| **03** | [Advanced Data Retrieval](./03-Advanced-Data-Retrieval) | Сложные условия JOIN, подзапросы в секциях `FROM`/`SELECT` и динамическая сортировка. |
| **04** | [Data Manipulation Language](./04-Data-Manipulation-Language-DML) | Продвинутые запросы `INSERT`, `UPDATE` и `DELETE`, изменения на основе подзапросов, каскадное удаление. |
| **05** | [Database Snapshots & History](./05-Database-Snapshots-and-History) | LATERAL JOIN, вложенные запросы с объединением, исторические записи и реконструкция хронологии. |
| **06** | [Travelling Salesperson Problem](./06-The-Travelling-Salesperson-Problem-in-SQL) | Обход графа, поиск путей и рекурсивное решение задачи коммивояжера с помощью чистого SQL. |
| **07** | [Indexing & Performance Tuning](./07-Database-Indexing-and-Performance-Tuning) | Создание B-tree индексов, анализ планов выполнения запросов (`EXPLAIN ANALYZE`) и оптимизация запросов. |
| **08** | [Data Aggregation & Analysis](./08-Data-Aggregation-and-Analysis) | Группировки (grouping sets), `GROUP BY`, `HAVING`, операции фильтрации и агрегатные функции. |
| **09** | [Online Analytical Processing](./09-On-Line-Analytical-Processing-OLAP) | Оконные функции, скользящие агрегаты, `CUBE`, `ROLLUP` и секционный анализ. |
| **10** | [Transaction Isolation & Concurrency](./10-Transaction-Isolation-Levels-and-Concurrency) | Грязное чтение (dirty reads), фантомное чтение (phantom reads), неповторяющееся чтение (non-repeatable reads), поведение блокировок и пользовательское тестирование изоляции сессий. |
| **11** | [Functions, Procedures & Triggers](./11-Stored-Functions-Procedures-and-Triggers) | Хранимые процедуры PL/pgSQL, пользовательские функции (UDF), триггеры и аудит-логирование. |
| **12** | [Data Warehouse & ETL](./12-Data-Warehouse-Fundamentals-and-ETL) | Размерное моделирование, промежуточные ETL-запросы, агрегаты на основе метаданных и паттерны хранилищ данных. |

---

## 🚀 Избранные SQL-решения и кейсы

### 1. Рекурсивное решение задачи коммивояжера (TSP) на SQL
Используя рекурсивные обобщенные табличные выражения (CTE) в PostgreSQL, мы обходим ориентированный граф городов и цен на авиабилеты для поиска кратчайшего гамильтонова пути, проходящего через все узлы:

```sql
WITH RECURSIVE graph_paths AS (
    -- Anchor member: Start at Point 'a'
    SELECT 
        ARRAY['a']::varchar[] AS path, 
        'a'::varchar AS current_node, 
        0 AS total_cost
    UNION ALL
    -- Recursive member: Traverse connections
    SELECT 
        gp.path || f.arrival_char,
        f.arrival_char,
        gp.total_cost + f.cost
    FROM graph_paths gp
    JOIN flights f ON gp.current_node = f.departure_char
    WHERE NOT (f.arrival_char = ANY(gp.path)) -- Prevent visiting cycles
)
SELECT total_cost, path 
FROM graph_paths 
WHERE array_length(path, 1) = 4 AND 'd' = ANY(path) -- Ensure all nodes are visited
ORDER BY total_cost ASC 
LIMIT 1;
```

### 2. Проверка уровней изоляции транзакций
В модуле 10 отслеживается поведение параллельных сессий PostgreSQL, демонстрируя такие аномалии, как **фантомное чтение (Phantom Reads)** и **ошибки сериализации (Serialization Failures)** при различных уровнях изоляции (например, `READ COMMITTED` против `SERIALIZABLE`):

```sql
-- Session #1
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
UPDATE pizzeria SET rating = 4.8 WHERE name = 'Dominos';
COMMIT;

-- Session #2 (Fails with serialization anomaly if trying to modify overlapping rows concurrently)
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT SUM(rating) FROM pizzeria;
-- Attempt update...
UPDATE pizzeria SET rating = 4.5 WHERE rating > 4.0;
COMMIT; -- Throws ERROR: could not serialize access due to read/write dependencies among transactions
```

### 3. Триггеры PL/pgSQL и аудит-логирование
Автоматизированная система аудита, которая записывает переходы состояний и временные метки при изменении критически важных данных:

```sql
CREATE OR REPLACE FUNCTION audit_person_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'UPDATE') THEN
        INSERT into person_audit_log (person_id, old_name, new_name, modified_at)
        VALUES (OLD.id, OLD.name, NEW.name, CURRENT_TIMESTAMP);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

---

## 🛠️ Локальный запуск и инициализация схемы

Для локального развертывания схемы базы данных с помощью pgAdmin, DataGrip или консольной утилиты `psql`:

1. **Установите PostgreSQL**: убедитесь, что у вас установлен и запущен PostgreSQL 14+.
2. **Создайте базу данных**:
   ```sql
   CREATE DATABASE pizza_delivery_db;
   ```
3. **Запустите скрипт модели схемы**:
   Перейдите в папку материалов первого модуля и примените скрипт инициализации:
   ```bash
   psql -U postgres -d pizza_delivery_db -f 01-Relational-Data-Model-and-SQL-Basics/materials/model.sql
   ```
4. **Изучайте модули**: переходите в поддиректории, чтобы изучить конкретные запросы и выполнить их на вашей локальной базе данных.
