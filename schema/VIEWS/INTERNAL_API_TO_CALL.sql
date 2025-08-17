--------------------------------------------------------
--  DDL for View INTERNAL_API_TO_CALL
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."INTERNAL_API_TO_CALL" ("INTERNAL_CID", "INTERNAL_GOOGLE_PLACE_ID_API", "INTERNAL_WIKIPEDIA_API", "SPONSORED", "FULL_ADDRESS", "NAME") AS 
  select
    internal_cid
    , min(internal_google_place_id_api) internal_google_place_id_api
    , min(internal_wikipedia_api) internal_wikipedia_api
    , min(sponsored) sponsored
    , min(full_address) full_address
    , min(name) name
from google_places
where
google_place_code is null
and (
   cause IS NULL
   OR cause LIKE '2.%'
   OR cause LIKE '6.%'
)
and internal_google_place_id_api is not null
group by internal_cid
;
