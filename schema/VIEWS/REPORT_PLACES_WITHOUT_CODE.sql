--------------------------------------------------------
--  DDL for View REPORT_PLACES_WITHOUT_CODE
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_PLACES_WITHOUT_CODE" ("FIELD_NAME", "FIELD_VALUE") AS 
  SELECT
    'Total places without code' field_name,
    count(count(*)) field_value
FROM google_places
WHERE
    full_address IS NOT NULL AND
    name IS NOT NULL AND
    (
        cause IS NULL
        OR cause LIKE '2.%'
        OR cause LIKE '6.%'
    )
    AND google_place_code IS NULL
GROUP BY
    internal_cid

union all

SELECT
    'Total places with code' field_name,
    count(count(*)) field_value
FROM google_places
WHERE
    full_address IS NOT NULL AND
    name IS NOT NULL AND
    (
        cause IS NULL
        OR cause LIKE '2.%'
        OR cause LIKE '6.%'
    )
    AND google_place_code IS NOT NULL
GROUP BY
    internal_cid
;
