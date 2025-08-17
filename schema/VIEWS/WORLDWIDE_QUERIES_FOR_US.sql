--------------------------------------------------------
--  DDL for View WORLDWIDE_QUERIES_FOR_US
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."WORLDWIDE_QUERIES_FOR_US" ("QUERY", "CITY", "STATE_NAME", "STATE_ABBREVIATION", "COUNTRY", "NUMBER_DUPLICATES") AS 
  SELECT
        'churches '
        || nvl(city_ascii, city)
        || ', '
        || admin_name         AS query,
        nvl(city_ascii, city) AS city,
        admin_name            AS state_name,
        admin_code            AS state_abbreviation,
        iso2                  AS country,
        COUNT(*)              AS number_duplicates
    FROM
        worldwide_cities
    WHERE
        iso2 = 'US'
    GROUP BY
        'churches '
        || nvl(city_ascii, city)
        || ', '
        || admin_name,
        nvl(city_ascii, city),
        admin_name,
        admin_code,
        iso2
    ORDER BY
        admin_code,
        city
;
