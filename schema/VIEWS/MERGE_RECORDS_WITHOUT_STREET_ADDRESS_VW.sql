--------------------------------------------------------
--  DDL for View MERGE_RECORDS_WITHOUT_STREET_ADDRESS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_RECORDS_WITHOUT_STREET_ADDRESS_VW" ("NAME", "SEARCH_QUERY") AS 
  SELECT
    name,
    name || ' in '
    || (select convert_state_abbreviation_to_name(state) from merge_google_places_merged_final_file where state is not null and rownum < 2) search_query
FROM
    merge_google_places_merged_final_file
WHERE
    full_address IS NULL
group by name
;
