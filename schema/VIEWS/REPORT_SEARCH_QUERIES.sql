--------------------------------------------------------
--  DDL for View REPORT_SEARCH_QUERIES
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_SEARCH_QUERIES" ("QUERY", "RECORDS") AS 
  with tb1 as (
    select
        query
        , count(*) records
    from google_places
    group by query
)
select
    query
    , records
from tb1
right join search_queries using (query)
order by records asc nulls first
;
