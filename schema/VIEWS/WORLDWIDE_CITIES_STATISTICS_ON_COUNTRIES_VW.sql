--------------------------------------------------------
--  DDL for View WORLDWIDE_CITIES_STATISTICS_ON_COUNTRIES_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."WORLDWIDE_CITIES_STATISTICS_ON_COUNTRIES_VW" ("COUNTRY", "NUMBER_OF_CITIES", "NUMBER_OF_UNIQUE_CITIES", "DIFFERENCE") AS 
  SELECT 
    country,
    COUNT(city) AS number_of_cities,
    COUNT(distinct city) AS number_of_unique_cities,
    COUNT(city) - COUNT(distinct city) AS difference
FROM worldwide_cities
GROUP BY country
ORDER BY country
;
