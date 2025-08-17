--------------------------------------------------------
--  DDL for View MERGE_DOUBLE_GOOGLE_PLACES_IDS_NEW_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_DOUBLE_GOOGLE_PLACES_IDS_NEW_VW" ("GOOGLE_PLACE_ID_ORIGINAL", "GOOGLE_PLACE_ID_SINGLE", "GOOGLE_PLACE_ID_FIRST", "GOOGLE_PLACE_ID_SECOND", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "WEBSITE") AS 
  SELECT
    tb1.google_place_id_original,
    tb1.google_place_id_single,
    tb1.google_place_id_first,
    tb1.google_place_id_second,
    coalesce(tb2.name, tb3.name) AS name,
    coalesce(tb2.address, tb3.address) AS address,
    coalesce(tb2.city, tb3.city) AS city,
    coalesce(tb2.state, tb3.state) AS state,
    coalesce(tb2.zip, tb3.zip) AS zip,
    coalesce(tb2.phone, tb3.phone) AS phone,
    coalesce(tb2.website, tb3.website) AS website
FROM
    merge_double_google_place_ids_all_mv  tb1
    LEFT JOIN merge_google_places_merged_final_file tb2 ON tb2.google_place_id = tb1.google_place_id_original
    LEFT JOIN merge_google_places_merged_final_file_backup tb3 ON tb3.google_place_id = tb1.google_place_id_original
WHERE
    google_place_id_single IN (
        SELECT
            google_place_id_second
        FROM
            merge_double_google_place_ids_all_mv
        WHERE
            google_place_id_second IS NOT NULL
    )
    OR google_place_id_second IN (
        SELECT
            google_place_id_single
        FROM
            merge_double_google_place_ids_all_mv
        WHERE
            google_place_id_single IS NOT NULL
    )
ORDER BY
    coalesce(google_place_id_single, google_place_id_second)
;
