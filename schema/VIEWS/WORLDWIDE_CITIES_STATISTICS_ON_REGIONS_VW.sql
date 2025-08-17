--------------------------------------------------------
--  DDL for View WORLDWIDE_CITIES_STATISTICS_ON_REGIONS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."WORLDWIDE_CITIES_STATISTICS_ON_REGIONS_VW" ("COUNTRY", "ADMIN_NAME", "ADMIN_CODE", "NUMBER_OF_CITIES", "NUMBER_OF_UNIQUE_CITIES") AS 
  SELECT 
    country,
    admin_name,
    max(admin_code) admin_code,
    COUNT(city) AS number_of_cities,
    COUNT(distinct city) AS number_of_unique_cities
FROM worldwide_cities
GROUP BY country, admin_name
ORDER BY country, admin_name
;
