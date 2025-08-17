--------------------------------------------------------
--  DDL for View REPORT_PLACE_FIELDS
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_PLACE_FIELDS" ("FIELD_NAME", "TOTAL", "FILLED", "NOT_FILLED", "PERCENTAGE") AS 
  SELECT
    'id' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and id is not null) filled
    , (select count(*) from export_google_places where cause is null and id is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and id is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'query' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and query is not null) filled
    , (select count(*) from export_google_places where cause is null and query is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and query is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'name' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and name is not null) filled
    , (select count(*) from export_google_places where cause is null and name is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and name is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'type' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and type is not null) filled
    , (select count(*) from export_google_places where cause is null and type is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and type is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'address' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and address is not null) filled
    , (select count(*) from export_google_places where cause is null and address is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and address is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'city' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and city is not null) filled
    , (select count(*) from export_google_places where cause is null and city is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and city is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'state' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and state is not null) filled
    , (select count(*) from export_google_places where cause is null and state is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and state is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'zip' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and zip is not null) filled
    , (select count(*) from export_google_places where cause is null and zip is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and zip is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'country' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and country is not null) filled
    , (select count(*) from export_google_places where cause is null and country is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and country is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'rate' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and rate is not null) filled
    , (select count(*) from export_google_places where cause is null and rate is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and rate is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'full_address' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and full_address is not null) filled
    , (select count(*) from export_google_places where cause is null and full_address is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and full_address is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'phone' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and phone is not null) filled
    , (select count(*) from export_google_places where cause is null and phone is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and phone is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'website' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and website is not null) filled
    , (select count(*) from export_google_places where cause is null and website is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and website is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL
/*
SELECT
    'wikipedia_summary' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and wikipedia_summary is not null) filled
    , (select count(*) from export_google_places where cause is null and wikipedia_summary is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and wikipedia_summary is not null)/(select count(*) from export_google_places
where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'wikipedia_link' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and wikipedia_link is not null) filled
    , (select count(*) from export_google_places where cause is null and wikipedia_link is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and wikipedia_link is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'additional_information' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and additional_information is not null) filled
    , (select count(*) from export_google_places where cause is null and additional_information is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and additional_information is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL
*/
SELECT
    'google_place_code' field_name
    , (select count(*) from export_google_places where cause is null and name IS NOT NULL and full_address IS NOT NULL) total
    , (select count(*) from export_google_places where cause is null and name IS NOT NULL and full_address IS NOT NULL and google_place_code is not null) filled
    , (select count(*) from export_google_places where cause is null and name IS NOT NULL and full_address IS NOT NULL and google_place_code is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and google_place_code is not null and name IS NOT NULL and full_address IS NOT NULL)/(select count(*) from export_google_places where cause is null and name IS NOT NULL and full_address IS NOT NULL)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'cause' field_name
    , (select count(*) from google_places) total
    , (select count(*) from google_places where cause is not null) filled
    , (select count(*) from google_places where cause is null) not_filled
    , round(((select count(*) from google_places where cause is not null)/(select count(*) from google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL
/*
SELECT
    'filename' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and filename is not null) filled
    , (select count(*) from export_google_places where cause is null and filename is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and filename is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL
*/
SELECT
    'latitude' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and latitude is not null) filled
    , (select count(*) from export_google_places where cause is null and latitude is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and latitude is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'longitude' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and longitude is not null) filled
    , (select count(*) from export_google_places where cause is null and longitude is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and longitude is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual
/*
UNION ALL

SELECT
    'sponsored' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and sponsored is not null) filled
    , (select count(*) from export_google_places where cause is null and sponsored is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and sponsored is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual
*/
UNION ALL

SELECT
    'reviews' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and reviews is not null) filled
    , (select count(*) from export_google_places where cause is null and reviews is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and reviews is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual
/*
UNION ALL

SELECT
    'unclaimed' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and unclaimed is not null) filled
    , (select count(*) from export_google_places where cause is null and unclaimed is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and unclaimed is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'opening_hours' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and opening_hours is not null) filled
    , (select count(*) from export_google_places where cause is null and opening_hours is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and opening_hours is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'permanently_closed' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and permanently_closed is not null) filled
    , (select count(*) from export_google_places where cause is null and permanently_closed is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and permanently_closed is not null)/(select count(*) from export_google_places
 where cause is null)) * 100) percentage
FROM
    dual

UNION ALL

SELECT
    'facebook_link' field_name
    , (select count(*) from export_google_places where cause is null) total
    , (select count(*) from export_google_places where cause is null and facebook_link is not null) filled
    , (select count(*) from export_google_places where cause is null and facebook_link is null) not_filled
    , round(((select count(*) from export_google_places where cause is null and facebook_link is not null)/(select count(*) from export_google_places where cause is null)) * 100) percentage
FROM
    dual
*/
;
