--------------------------------------------------------
--  DDL for View MERGE_DOUBLE_GOOGLES_IDS_MATCH_BOTH_IDS
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_DOUBLE_GOOGLES_IDS_MATCH_BOTH_IDS" ("GOOGLE_PLACE_ID_ORIGINAL", "GOOGLE_PLACE_ID_FIRST", "GOOGLE_PLACE_ID_SECOND", "NAME_OF_1ST_RECORD", "FULL_ADDRESS_OF_1ST_RECORD", "NAME_OF_2ND_RECORD", "FULL_ADDRESS_OF_2ND_RECORD") AS 
  SELECT
    tb1.google_place_id_original,
    tb1.google_place_id_first,
    tb1.google_place_id_second,
    tb2.name as name_of_1st_record,
    tb2.full_address full_address_of_1st_record,
    tb2.name as name_of_2nd_record,
    tb2.full_address full_address_of_2nd_record
FROM
    merge_double_google_place_ids_all_mv tb1
LEFT JOIN merge_google_places_merged_final_file tb2 ON tb2.google_place_id = tb1.google_place_id_first
LEFT JOIN merge_google_places_merged_final_file_backup tb3 ON tb3.google_place_id = tb1.google_place_id_original
WHERE
    tb1.google_place_id_first IS NOT NULL
    AND google_place_id_first IN (
        SELECT
            google_place_id_single
        FROM
            merge_double_google_place_ids_all_mv
        WHERE
            google_place_id_single IS NOT NULL
    )
    AND tb1.google_place_id_second IN (
        SELECT
            google_place_id_single
        FROM
            merge_double_google_place_ids_all_mv
        WHERE
            google_place_id_single IS NOT NULL
    )
;
