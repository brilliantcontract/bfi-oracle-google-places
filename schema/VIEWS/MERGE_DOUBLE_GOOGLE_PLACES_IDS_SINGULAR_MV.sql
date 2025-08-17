--------------------------------------------------------
--  DDL for View MERGE_DOUBLE_GOOGLE_PLACES_IDS_SINGULAR_MV
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_DOUBLE_GOOGLE_PLACES_IDS_SINGULAR_MV" ("GOOGLE_PLACE_ID_ORIGINAL", "GOOGLE_PLACE_ID_SINGLE", "GOOGLE_PLACE_ID_FIRST", "GOOGLE_PLACE_ID_SECOND", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "WEBSITE") AS 
  SELECT
    tb1."GOOGLE_PLACE_ID_ORIGINAL",
    tb1."GOOGLE_PLACE_ID_SINGLE",
    tb1."GOOGLE_PLACE_ID_FIRST",
    tb1."GOOGLE_PLACE_ID_SECOND",
    tb2.name,
    tb2.address,
    tb2.city,
    tb2.state,
    tb2.zip,
    tb2.phone,
    tb2.website
FROM
    merge_double_google_place_ids_all_mv  tb1
    LEFT JOIN merge_google_places_merged_final_file tb2 ON tb2.google_place_id = tb1.google_place_id_original
WHERE
    google_place_id_original NOT IN (
        SELECT
            google_place_id_original
        FROM
            merge_double_google_places_ids_old_vw
        UNION ALL
        SELECT
            google_place_id_original
        FROM
            merge_double_google_places_ids_new_vw
    )
;
