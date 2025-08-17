--------------------------------------------------------
--  DDL for View INTERNAL_API_CALLED
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."INTERNAL_API_CALLED" ("INTERNAL_CID", "WIKIPEDIA_LINK", "FACEBOOK_LINK", "GOOGLE_PLACE_CODE", "UNVERIFIED_WIKIPEDIA_LINK", "UNVERIFIED_FACEBOOK_LINK", "WIKIPEDIA_SUMMARY", "OPENING_HOURS", "PERMANENTLY_CLOSED", "UNCLAIMED", "FULL_ADDRESS", "ADDITIONAL_INFORMATION") AS 
  select
    internal_cid,
    min(wikipedia_link) wikipedia_link,
    min(facebook_link) facebook_link,
    min(google_place_code) google_place_code,
    min(unverified_wikipedia_link) unverified_wikipedia_link,
    min(unverified_facebook_link) unverified_facebook_link,
    min(wikipedia_summary) wikipedia_summary,
    min(opening_hours) opening_hours,
    min(permanently_closed) permanently_closed,
    min(unclaimed) unclaimed,
    min(full_address) full_address,
    min(additional_information) additional_information
from google_places
where
google_place_code is not null
and (
   cause IS NULL
   OR cause LIKE '2.%'
   OR cause LIKE '6.%'
)
and internal_google_place_id_api is not null
group by internal_cid
;
