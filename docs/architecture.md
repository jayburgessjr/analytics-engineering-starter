# Architecture

**Ingest**: Airbyte pulls `orders`, `customers`, `products` into raw tables.  
**Transform**: dbt models implement a layered pattern: staging → intermediate → marts.  
**Serve**: BI tools read certified marts; Sheets get narrow exports for quick analysis.

Data contracts define schemas and owners. SLAs: daily refresh by 6am UTC, dbt tests must pass.
