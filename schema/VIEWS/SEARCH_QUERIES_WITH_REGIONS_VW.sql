--------------------------------------------------------
--  DDL for View SEARCH_QUERIES_WITH_REGIONS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."SEARCH_QUERIES_WITH_REGIONS_VW" ("SEARCH_QUERY") AS 
  SELECT
    (select churches from worldwide_countries_and_languages tb2 where tb2.country_code = tb1.iso2) ||
    ' ' ||
    city ||
    ', ' ||
    admin_name
    || ', '
    || country AS search_query
FROM
    worldwide_cities tb1
WHERE
    country IN (
        SELECT
            country
        FROM
            worldwide_cities_statistics_on_countries_vw
        WHERE
            difference > 0
    )
ORDER BY
    country,
    city
;
