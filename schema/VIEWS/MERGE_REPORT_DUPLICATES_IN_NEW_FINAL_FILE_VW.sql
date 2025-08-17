--------------------------------------------------------
--  DDL for View MERGE_REPORT_DUPLICATES_IN_NEW_FINAL_FILE_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_DUPLICATES_IN_NEW_FINAL_FILE_VW" ("GOOGLE_PLACE_ID", "DUPLICATES_COUNTER") AS 
  SELECT
        google_place_id,
        COUNT(*) duplicates_counter
    FROM
        merge_google_places_new_final_file
    WHERE
        google_place_id IS NOT NULL
    GROUP BY
        google_place_id
    HAVING
        COUNT(*) > 1
    ORDER BY
        google_place_id DESC
;
