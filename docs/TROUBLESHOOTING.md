# Troubleshooting

## COPY INTO loads zero rows

- Verify the CSV was uploaded to `EVENT_LAB.RAW.EVENT_STAGE`.
- Confirm the staged filename is exactly `registrations.csv`.
- Run `LIST @EVENT_LAB.RAW.EVENT_STAGE;` to inspect staged objects.
- Confirm the file format skips one header row and matches the CSV delimiter / quoting.
- Review the COPY output for parsing errors and load status.

## COPY INTO reports that the file was already loaded

Snowflake tracks staged file load metadata to prevent accidental duplicate loads. For a deliberate test reload, review Snowflake's `FORCE` and load-history behavior. Do not force a production reload without understanding duplicate consequences. For this disposable lab, truncating the raw table and using a newly named staged file is safer than blindly forcing a repeated load.

## Warehouse or object permission errors

- Check the active role with `SELECT CURRENT_ROLE();`.
- Confirm the role has usage on the warehouse and database/schema privileges, plus the required create privileges for each object.
- Ask an account administrator to grant only the permissions required by the lab.

## Dynamic Table is not current yet

A target lag is a freshness target, not a hard real-time SLA. Inspect Dynamic Table metadata and refresh history. Confirm its warehouse is available and the defining query succeeds.

## Semantic View DDL or query fails

Semantic View SQL and feature availability can change. Check the current Snowflake documentation for the exact syntax supported in your account, and validate column names and metric definitions. Confirm privileges on the Semantic View and its underlying objects.

## Cortex Agent / Cortex Analyst is unavailable

- Verify that the feature and chosen model are available in the account's cloud region.
- Verify the role has required Cortex privileges and access to the Semantic View.
- Check the current Snowflake documentation for account setup requirements and supported model names.
- Avoid assuming that the same UI navigation is available in every account.

## CoWork cannot access the agent

Verify that the agent is registered / shared through the supported CoWork flow, and that the invoking user has access to the agent, semantic model, data, warehouse, and tools. Check account-specific release and availability requirements.
