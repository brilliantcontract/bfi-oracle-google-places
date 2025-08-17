--------------------------------------------------------
--  DDL for View EXPORT_GOOGLE_PLACES_MINISTRIES_IN_GARBAGE
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."EXPORT_GOOGLE_PLACES_MINISTRIES_IN_GARBAGE" ("ID", "QUERY", "NAME", "TYPE", "ADDRESS", "CITY", "STATE", "ZIP", "COUNTRY", "RATE", "REVIEWS", "FULL_ADDRESS", "PHONE", "WEBSITE", "WIKIPEDIA_SUMMARY", "WIKIPEDIA_LINK", "SNIPPET", "ADDITIONAL_INFORMATION", "GOOGLE_PLACE_CODE", "CAUSE") AS 
  SELECT
    id
    , query
    , name
    , type
    , address
    , city
    , state
    , zip
    , country
    , rate
    , reviews
    , full_address
    , phone
    , website
    , wikipedia_summary
    , wikipedia_link
    , snippet
    , additional_information
    , google_place_code
    , cause
FROM export_google_places_with_causes
WHERE
    cause LIKE '2.%'
    --OR cause LIKE '6.%'
    OR cause LIKE '6B.%'
    OR cause LIKE '1B.%'
;
