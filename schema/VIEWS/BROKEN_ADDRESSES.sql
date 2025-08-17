--------------------------------------------------------
--  DDL for View BROKEN_ADDRESSES
--------------------------------------------------------

  CREATE OR REPLACE FORCE NONEDITIONABLE VIEW "GOOGLE_PLACES_SCH"."BROKEN_ADDRESSES" ("ID", "FULL_ADDRESS", "ADDRESS", "CITY", "STATE", "ZIP", "COUNTRY", "CAUSE") AS 
  SELECT                                                                        
    id,                                                                         
    full_address,                                                               
    address,                                                                    
    city,                                                                       
    state,                                                                      
    zip,                                                                        
    country,                                                                    
    cause                                                                       
FROM                                                                            
    google_places                                                               
WHERE                                                                           
    regexp_like(city, '.*\d.*')                                                 
    or regexp_like(state, '.*\d.*')
;
