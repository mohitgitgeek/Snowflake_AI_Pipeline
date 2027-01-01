# CoCo, Cortex Agent, and CoWork setup

This guide covers the UI-driven parts of the lab. These steps are account- and region-dependent; verify the current Snowflake UI and documentation.

## 1. CoCo: AI-assisted SQL authoring

1. Open Snowsight and navigate to the CoCo experience available in your account.
2. Ensure the active role can access `EVENT_LAB.RAW.REGISTRATIONS`.
3. Submit the prompt below and ask CoCo to explain its generated SQL before running it.

Prompt:

> Analyze EVENT_LAB.RAW.REGISTRATIONS. Generate SQL that calculates total registrations, total ticket revenue, average ticket price, and the number of free registrations for each event. Sort by revenue descending. Explain the SQL before executing it.

Expected query shape:

```sql
SELECT
  EVENT_NAME,
  COUNT(*) AS TOTAL_REGISTRATIONS,
  SUM(TICKET_PRICE) AS TOTAL_REVENUE,
  AVG(TICKET_PRICE) AS AVG_TICKET_PRICE,
  COUNT_IF(TICKET_PRICE = 0) AS FREE_TICKETS
FROM EVENT_LAB.RAW.REGISTRATIONS
GROUP BY EVENT_NAME
ORDER BY TOTAL_REVENUE DESC;
```

Treat generated SQL as untrusted until you have reviewed the object names, joins, filters, aggregation grain, and permissions. Use a read-only role for exploration where practical.

## 2. Cortex Agent

In Snowsight, locate the Agents experience (the navigation label may vary by account).

Create an agent with the following suggested configuration:

- Name: `EVENT_INSIGHTS_AGENT`
- Purpose: Answer event registration and ticket revenue questions.
- Tool: Cortex Analyst, connected to the semantic model / Semantic View `EVENT_LAB.SEMANTIC.EVENT_INSIGHTS`.
- Warehouse: `EVENT_LAB_WH`, or another warehouse approved for the workload.
- Model: Select a model enabled and supported in the account's region.

Suggested agent instructions:

> You are an event analytics assistant. Answer questions about registrations, revenue, and event performance using the EVENT_INSIGHTS semantic model. Use Cortex Analyst for numerical questions. Never invent figures. Explain results clearly and mention when data is insufficient. State the aggregation grain and any assumptions when they matter.

Grant the required role access to the semantic object, underlying data, warehouse, and agent. Follow Snowflake's current Cortex Agent setup documentation for exact grants and object registration steps.

## 3. Agent test prompts

- Which event generated the highest ticket revenue?
- How many registrations did each event receive?
- What percentage of registrations were free?
- Compare total revenue across all events.
- Which event had the highest average revenue per registration?

The first, second, and fourth questions map directly to the supplied metrics. The free-ticket percentage can be calculated as free tickets / total registrations. The average revenue per registration is already derivable from total revenue / total registrations. Check the generated SQL and result values.

## 4. Snowflake CoWork

1. Open the CoWork experience available in your Snowflake account.
2. Make the agent available to the intended user / workspace through the supported agent registration and access flow.
3. Verify that the user has privileges to use the agent and its underlying tools, semantic model, data objects, and warehouse.
4. Start a CoWork task that invokes `EVENT_INSIGHTS_AGENT`.
5. Ask one of the test prompts above, then inspect the SQL, citations / source context, and result for correctness.

CoWork availability and the exact way agents are registered can vary by release and account configuration. Consult current Snowflake documentation rather than assuming a fixed UI path.

## 5. Security and cost

- Do not put passwords, account identifiers, access tokens, or private data into prompts or repository files.
- Grant least-privilege access; do not use ACCOUNTADMIN for routine agent interaction.
- Use small warehouses for this lab and monitor warehouse and AI feature consumption.
- Suspend or drop lab resources when finished.
