--------------------------------------------------------
--  DDL for View MATCH_REPORT_DUPLICATE_RECORDS_IN_MERGED_DATA_GROUP_BY_GOOGLE_PLACE_ID
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MATCH_REPORT_DUPLICATE_RECORDS_IN_MERGED_DATA_GROUP_BY_GOOGLE_PLACE_ID" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE") AS 
  SELECT
    COUNT(*) number_of_duplicates,
    LISTAGG(nvl(record_id, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS record_id,
    google_place_id,
    LISTAGG(nvl(name, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS name,
    LISTAGG(nvl(address, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS address,
    LISTAGG(nvl(city, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS city,
    LISTAGG(nvl(state, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS state,
    LISTAGG(nvl(zip, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS zip,
    LISTAGG(nvl(phone, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS phone,
    LISTAGG(nvl(latitude, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS latitude,
    LISTAGG(nvl(longitude, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS longitude
FROM
    merge_google_places_merged_final_file
WHERE
    google_place_id IS NOT NULL
GROUP BY
    google_place_id
HAVING
    COUNT(*) > 1
;
