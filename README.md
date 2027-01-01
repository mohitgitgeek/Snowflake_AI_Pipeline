# Snowflake AI Pipeline — End-to-End Hands-on Lab

Build an event analytics pipeline on Snowflake, from staged batch ingestion to natural-language analytics with Cortex Agents and Snowflake CoWork.

> **Status:** Educational reference implementation. SQL is provided for execution in a Snowflake account; this repository has not been deployed against a live account. Snowflake feature availability, role grants, model availability, and CoWork integration can vary by cloud region, edition, and account configuration.

## What you will build

1. Batch ingest CSV data with `COPY INTO`.
2. Use Snowflake CoCo for AI-assisted SQL authoring and explanation.
3. Create a reusable SQL UDF for ticket categorization.
4. Build a Dynamic Table for event performance.
5. Define a Semantic View over the analytical model.
6. Configure a Cortex Agent with Cortex Analyst.
7. Use Snowflake CoWork to explore the agent and business metrics.

## Architecture

```text
CSV file(s)
   |
   v
Internal stage -- COPY INTO --> RAW.REGISTRATIONS
                                  |
                    +-------------+-------------+
                    |                           |
               SQL UDF                    CoCo-assisted SQL
                    |                           |
                    +-------------+-------------+
                                  |
                                  v
                       ANALYTICS.EVENT_PERFORMANCE
                            (Dynamic Table)
                                  |
                                  v
                       SEMANTIC.EVENT_INSIGHTS
                                  |
                                  v
                     Cortex Agent / Cortex Analyst
                                  |
                                  v
                         Snowflake CoWork
```

## Repository layout

- `sql/00_setup.sql` — database, schemas, warehouse, file format, stage, and raw table.
- `data/registrations.csv` — small demonstration dataset.
- `sql/01_load_data.sql` — staged file loading with `COPY INTO`.
- `sql/02_transformations.sql` — UDF and analytical Dynamic Table.
- `sql/03_semantic_view.sql` — business-friendly dimensions and metrics.
- `sql/04_validation.sql` — data quality and expected-result checks.
- `docs/COCO_AND_AGENT_SETUP.md` — CoCo, Cortex Agent, and CoWork configuration.
- `docs/TROUBLESHOOTING.md` — common setup and execution issues.

## Prerequisites

- A Snowflake account and access to Snowsight.
- A role permitted to create/use a database, schema, warehouse, stage, file format, table, function, Dynamic Table, and Semantic View.
- Permission to use the selected warehouse.
- Access to required Cortex AI features and models for the Agent / CoWork portion.
- A supported Snowflake region and account configuration for the AI features you intend to use.

Use a development account and a small warehouse. Cortex AI features and warehouse compute can incur consumption charges. Suspend or drop resources when finished.

## Quick start

1. Open [Snowflake Snowsight](https://app.snowflake.com).
2. Open a SQL worksheet and execute `sql/00_setup.sql`.
3. Upload `data/registrations.csv` to the stage `EVENT_LAB.RAW.EVENT_STAGE` using the Snowsight stage file interface. The staged object must be named `registrations.csv`.
4. Execute `sql/01_load_data.sql`.
5. Execute `sql/02_transformations.sql`.
6. Execute `sql/03_semantic_view.sql`.
7. Execute `sql/04_validation.sql`.
8. Follow `docs/COCO_AND_AGENT_SETUP.md` to use CoCo, configure a Cortex Agent, and connect it to CoWork where supported.

Run the scripts in order. The setup script is designed for a clean lab database; review it before re-running in an account containing data you need to keep.

## Expected sample result

The CSV contains five registrations across three events. Expected aggregation:

| Event | Registrations | Revenue |
|---|---:|---:|
| AI Summit Chennai | 2 | 1,498 |
| Cloud Developer Day | 2 | 799 |
| Data Engineering Meetup | 1 | 299 |
| **Total** | **5** | **2,596** |

Currency is represented as a numeric ticket price in the sample. Adapt the data model with an explicit currency column before combining currencies.

## CoCo exploration prompt

Paste this into CoCo:

> Analyze EVENT_LAB.RAW.REGISTRATIONS. Generate SQL that calculates total registrations, total ticket revenue, average ticket price, and the number of free registrations for each event. Sort by revenue descending. Explain the SQL before executing it.

## Cortex Agent test questions

- Which event generated the highest ticket revenue?
- How many registrations did each event receive?
- What percentage of registrations were free?
- Compare total revenue across all events.
- Which event had the highest average revenue per registration?

The Semantic View in this lab includes event, total revenue, total registrations, and free tickets. For a percentage calculation, ask the agent to derive it from those metrics or extend the semantic model with a suitable calculated metric where supported.

## Important implementation notes

- `COPY INTO` loads from the named staged CSV. Snowflake load metadata helps prevent reloading the same staged file in the normal load-history window; use the appropriate validation / force options deliberately when testing reload behavior.
- Dynamic Tables are refreshed by Snowflake according to their target lag and refresh mode. A target lag is a freshness objective, not a guaranteed exact refresh interval.
- Semantic View DDL evolves. Check the current Snowflake SQL reference for the account's supported syntax before adapting this lab.
- CoCo, Cortex Agents, Cortex Analyst, and CoWork may have different availability and UI labels across accounts. Follow the account-specific setup instructions and grant only the necessary privileges.
- No credentials, account identifiers, tokens, or private data belong in this repository.

## Official documentation

- [Snowflake documentation](https://docs.snowflake.com/)
- [Loading data with COPY INTO](https://docs.snowflake.com/en/sql-reference/sql/copy-into-table)
- [CREATE DYNAMIC TABLE](https://docs.snowflake.com/en/sql-reference/sql/create-dynamic-table)
- [User-defined functions](https://docs.snowflake.com/en/developer-guide/udf/udf-overview)
- [Semantic Views](https://docs.snowflake.com/en/user-guide/views-semantic/overview)
- [Cortex Agents](https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-agents)
- [Cortex Analyst](https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-analyst)
- [Snowflake CoWork](https://docs.snowflake.com/)

## License

Add a license before redistributing this project or its contents. Until then, all rights are reserved by the repository owner.
