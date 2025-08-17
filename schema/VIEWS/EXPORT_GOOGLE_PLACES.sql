--------------------------------------------------------
--  DDL for View EXPORT_GOOGLE_PLACES
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."EXPORT_GOOGLE_PLACES" ("ID", "QUERY", "NAME", "TYPE", "ADDRESS", "CITY", "STATE", "ZIP", "COUNTRY", "RATE", "REVIEWS", "FULL_ADDRESS", "PHONE", "WEBSITE", "WIKIPEDIA_SUMMARY", "WIKIPEDIA_LINK", "SNIPPET", "ADDITIONAL_INFORMATION", "GOOGLE_PLACE_CODE", "CAUSE", "FILENAME", "LATITUDE", "LONGITUDE", "SPONSORED", "UNCLAIMED", "OPENING_HOURS", "PERMANENTLY_CLOSED", "FACEBOOK_LINK") AS 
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
    , filename
    , latitude
    , longitude
    , decode((select count(*) from google_places t1 where sponsored = 'true' and t1.internal_cid = google_places.internal_cid)
        , 0, 'false'
        , 'true') sponsored
    , unclaimed
    , opening_hours
    , permanently_closed
    , facebook_link
FROM
    google_places
WHERE cause is null
ORDER BY
    unified_name
    , city
;
