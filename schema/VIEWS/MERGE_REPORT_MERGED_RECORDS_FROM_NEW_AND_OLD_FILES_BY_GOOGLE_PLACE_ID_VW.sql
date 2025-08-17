--------------------------------------------------------
--  DDL for View MERGE_REPORT_MERGED_RECORDS_FROM_NEW_AND_OLD_FILES_BY_GOOGLE_PLACE_ID_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_MERGED_RECORDS_FROM_NEW_AND_OLD_FILES_BY_GOOGLE_PLACE_ID_VW" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE", "WEBSITE") AS 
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
        google_place_id IS NOT NULL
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
        google_place_id IS NOT NULL
)
SELECT
    COUNT(*) number_of_duplicates,
    LISTAGG(nvl(record_id, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS record_id,
    google_place_id,
    LISTAGG(nvl(name, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS name,
    LISTAGG(nvl(address, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS address,
    LISTAGG(nvl(city, '<strong>Blank</strong>'), '<span style="color: red;">|</span>' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS city,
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
    google_place_id
HAVING
    COUNT(*) > 1
ORDER BY
    google_place_id
;
