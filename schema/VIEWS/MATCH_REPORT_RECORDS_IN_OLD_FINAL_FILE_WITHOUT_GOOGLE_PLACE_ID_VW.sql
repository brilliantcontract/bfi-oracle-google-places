--------------------------------------------------------
--  DDL for View MATCH_REPORT_RECORDS_IN_OLD_FINAL_FILE_WITHOUT_GOOGLE_PLACE_ID_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MATCH_REPORT_RECORDS_IN_OLD_FINAL_FILE_WITHOUT_GOOGLE_PLACE_ID_VW" ("RECORD_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE", "WEBSITE", "IS_IN_MERGED_FILE") AS 
  SELECT
    record_id,
    name,
    address,
    city,
    state,
    zip,
    phone,
    latitude,
    longitude,
    website,
    CASE (
        SELECT
            COUNT(*)
        FROM
            dual
        WHERE
            ( tb1.name, tb1.address, tb1.city ) IN (
                SELECT
                    tb3.name, tb3.address, tb3.city
                FROM
                    merge_google_places_merged_final_file tb3
                WHERE
                    google_place_id IS NULL
            )
    )
        WHEN 0 THEN
            'No'
        ELSE
            'Yes'
    END AS is_in_merged_file
FROM
    merge_google_places_old_final_file tb1
WHERE
    tb1.google_place_id IS NULL
    AND tb1.name IS NOT NULL
    AND tb1.address IS NOT NULL
    AND tb1.city IS NOT NULL
;
