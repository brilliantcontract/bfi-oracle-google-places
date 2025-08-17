--------------------------------------------------------
--  DDL for View MERGE_EXPORT_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_EXPORT_VW" ("ID", "MERGE_REASON", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "COUNTRY", "FULL_ADDRESS", "TYPE", "GOOGLE_PLACE_ID", "CID", "FACEBOOK_LINK", "LATITUDE", "LONGITUDE", "OPENING_HOURS", "PERMANENTLY_CLOSED", "PHONE", "RATE", "REVIEWS", "SNIPPET", "SPONSORED", "UNCLAIMED", "WEBSITE", "WIKIPEDIA_LINK", "WIKIPEDIA_SUMMARY", "ADDITIONAL_INFORMATION", "QUERY", "CAUSE") AS 
  SELECT
    nvl(id, record_id) id,
    merge_reason,
    name,
    address,
    city,
    state,
    zip,
    country,
    full_address,
    type,
    google_place_id,
    cid,
    facebook_link,
    latitude,
    longitude,
    opening_hours,
    permanently_closed,
    phone,
    rate,
    reviews,
    snippet,
    sponsored,
    unclaimed,
    website,
    wikipedia_link,
    wikipedia_summary,
    additional_information,
    query,
    cause
FROM
    merge_google_places_merged_final_file
;
