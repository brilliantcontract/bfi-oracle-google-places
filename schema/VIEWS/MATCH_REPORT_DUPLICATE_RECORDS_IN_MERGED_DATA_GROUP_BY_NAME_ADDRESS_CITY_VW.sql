--------------------------------------------------------
--  DDL for View MATCH_REPORT_DUPLICATE_RECORDS_IN_MERGED_DATA_GROUP_BY_NAME_ADDRESS_CITY_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MATCH_REPORT_DUPLICATE_RECORDS_IN_MERGED_DATA_GROUP_BY_NAME_ADDRESS_CITY_VW" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE") AS 
  SELECT
    COUNT(*) number_of_duplicates,
    LISTAGG(nvl(record_id, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS record_id,
    LISTAGG(nvl(google_place_id, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY pk)        AS google_place_id,
    name,
    address,
    city,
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
    name IS NOT NULL
    AND address IS NOT NULL
    AND city IS NOT NULL
    AND google_place_id IS NULL
GROUP BY
    name,
    address,
    city
HAVING
    COUNT(*) > 1
;
