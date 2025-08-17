--------------------------------------------------------
--  DDL for View REPORT_QUERIED_INTERNAL_API
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_QUERIED_INTERNAL_API" ("FIELD_NAME", "FIELD_VALUE") AS 
  with t1 as (
    select
        min(is_api_queried) is_api_queried
    from google_places
    WHERE
        cause IS NULL
        OR cause LIKE '2.%'
        OR cause LIKE '6.%'
    group by internal_cid
)
select
    decode(is_api_queried,
        'TRUE', 'Yes',
        'FALSE', 'No'
    ) field_name
    , count(*) field_value
from t1
group by is_api_queried
;
