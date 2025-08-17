--------------------------------------------------------
--  DDL for View MATCH_REPORT_DUPLICATE_RECORDS_IN_NEW_DATA_GROUP_BY_NAME_ADDRESS_CITY_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MATCH_REPORT_DUPLICATE_RECORDS_IN_NEW_DATA_GROUP_BY_NAME_ADDRESS_CITY_VW" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE") AS 
  SELECT
    COUNT(*) number_of_duplicates,
    LISTAGG(nvl(record_id, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY record_id)        AS record_id,
    LISTAGG(nvl(google_place_id, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY google_place_id)        AS google_place_id,
    name,
    address,
    city,
    LISTAGG(nvl(state, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY state)        AS state,
    LISTAGG(nvl(zip, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY zip)        AS zip,
    LISTAGG(nvl(phone, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY phone)        AS phone,
    LISTAGG(nvl(latitude, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY latitude)        AS latitude,
    LISTAGG(nvl(longitude, '<strong>Blank</strong>'), '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(
    ORDER BY longitude)        AS longitude
FROM
    merge_google_places_new_final_file
WHERE
    name IS NOT NULL
    AND address IS NOT NULL
    AND city IS NOT NULL
GROUP BY
    name,
    address,
    city
HAVING
    COUNT(*) > 1
;
