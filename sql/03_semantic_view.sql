-- 03_semantic_view.sql
-- Semantic View for Cortex Analyst / Cortex Agent.
-- Confirm the current CREATE SEMANTIC VIEW syntax and privileges for your account.

USE DATABASE EVENT_LAB;

CREATE OR REPLACE SEMANTIC VIEW SEMANTIC.EVENT_INSIGHTS
  TABLES (
    events AS EVENT_LAB.ANALYTICS.EVENT_PERFORMANCE
  )
  DIMENSIONS (
    events.event_name AS EVENT_NAME
      WITH SYNONYMS = ('event', 'conference')
  )
  METRICS (
    events.total_revenue AS SUM(TOTAL_REVENUE),
    events.total_registrations AS SUM(TOTAL_REGISTRATIONS),
    events.free_tickets AS SUM(FREE_TICKETS)
  )
  COMMENT = 'Event registrations and revenue analytics';

-- Validate that the semantic object exists and inspect its definition.
SHOW SEMANTIC VIEWS IN SCHEMA EVENT_LAB.SEMANTIC;
DESCRIBE SEMANTIC VIEW EVENT_LAB.SEMANTIC.EVENT_INSIGHTS;

-- Query the Semantic View. If your account uses a different semantic query
-- interface or syntax version, follow the current Snowflake documentation.
SELECT *
FROM SEMANTIC_VIEW(
  EVENT_LAB.SEMANTIC.EVENT_INSIGHTS
  METRICS (
    events.total_revenue,
    events.total_registrations,
    events.free_tickets
  )
  DIMENSIONS (events.event_name)
);
