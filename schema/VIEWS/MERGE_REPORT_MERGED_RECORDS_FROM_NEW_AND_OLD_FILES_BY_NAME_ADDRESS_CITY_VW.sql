--------------------------------------------------------
--  DDL for View MERGE_REPORT_MERGED_RECORDS_FROM_NEW_AND_OLD_FILES_BY_NAME_ADDRESS_CITY_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_MERGED_RECORDS_FROM_NEW_AND_OLD_FILES_BY_NAME_ADDRESS_CITY_VW" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE", "WEBSITE") AS 
  WITH tb1 AS (
    SELECT
        record_id,
        google_place_id,
        name,
        address,
        city,
        state,
        zip,
        phone,
        latitude,
        longitude,
        website,
        pk
    FROM
        merge_google_places_old_final_file
    WHERE
        -- Full address should be the same as in table with actually merged file in order to show really matched records.
        -- In real merge most records have been merged by Google place ID and then only few by name/address/city as a second merge step.
        full_address in (
            select full_address
            from merge_google_places_merged_final_file
            where merge_reason = 'Merge by name, address, and city'
        )
    UNION ALL
    SELECT
        record_id,
        google_place_id,
        name,
        address,
        city,
        state,
        zip,
        phone,
        latitude,
        longitude,
        website,
        pk
    FROM
        merge_google_places_new_final_file tb2
    WHERE
        -- Full address should be the same as in table with actually merged file in order to show really matched records.
        -- In real merge most records have been merged by Google place ID and then only few by name/address/city as a second merge step.
        full_address in (
            select full_address
            from merge_google_places_merged_final_file
            where merge_reason = 'Merge by name, address, and city'
        )
)
SELECT
    COUNT(*) number_of_duplicates,
    LISTAGG(nvl(record_id, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS record_id,
    LISTAGG(nvl(google_place_id, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS google_place_id,
    name,
    address,
    city,
    LISTAGG(nvl(state, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS state,
    LISTAGG(nvl(zip, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS zip,
    LISTAGG(nvl(phone, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS phone,
    LISTAGG(nvl(latitude, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS latitude,
    LISTAGG(nvl(longitude, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS longitude,
    LISTAGG(nvl(website, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS website
FROM
    tb1
GROUP BY
    name, address, city
HAVING
    COUNT(*) > 1
ORDER BY
    google_place_id
;
