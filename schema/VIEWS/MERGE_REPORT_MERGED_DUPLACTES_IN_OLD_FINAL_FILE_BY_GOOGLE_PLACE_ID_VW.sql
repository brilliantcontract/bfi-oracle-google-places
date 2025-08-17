--------------------------------------------------------
--  DDL for View MERGE_REPORT_MERGED_DUPLACTES_IN_OLD_FINAL_FILE_BY_GOOGLE_PLACE_ID_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."MERGE_REPORT_MERGED_DUPLACTES_IN_OLD_FINAL_FILE_BY_GOOGLE_PLACE_ID_VW" ("NUMBER_OF_DUPLICATES", "RECORD_ID", "GOOGLE_PLACE_ID", "NAME", "ADDRESS", "CITY", "STATE", "ZIP", "PHONE", "LATITUDE", "LONGITUDE", "WEBSITE", "SEARCH_QUERY_FOR_GOOGLE_MAPS") AS 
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
    ORDER BY pk)        AS website,
    LISTAGG(name, '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(ORDER BY pk) || ', ' || regexp_replace(LISTAGG(city, '|' ON OVERFLOW TRUNCATE) WITHIN GROUP(ORDER BY pk), '([^|]*)(\|\1)+($|\|)', '\1\3', 1, 0, 'i') || ', ' || MAX(state) AS search_query_for_google_maps
FROM
    merge_google_places_old_final_file tb1
WHERE
    tb1.google_place_id IS NOT NULL
GROUP BY
    tb1.google_place_id
HAVING count(*) > 1
ORDER BY
    tb1.google_place_id
;
