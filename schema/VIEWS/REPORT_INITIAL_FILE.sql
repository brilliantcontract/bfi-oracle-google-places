--------------------------------------------------------
--  DDL for View REPORT_INITIAL_FILE
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "GOOGLE_PLACES_SCH"."REPORT_INITIAL_FILE" ("NAME", "VALUE", "PERCENTAGE") AS 
  WITH number_of_product AS (                                                   
    SELECT                                                                      
        COUNT(*) value                                                          
    FROM google_places                                                          
)                                                                               
SELECT                                                                          
    'Total number of records in table' name                                     
    , (SELECT value from number_of_product) value                               
    , null percentage                                                           
FROM dual                                                                       
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without TYPE field' name                                 
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    name IS NOT NULL                                                            
    AND type IS NULL                                                            
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without NAME field' name                                 
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    name IS NULL                                                                
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without FULL_ADDRESS field' name                         
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    full_address IS NULL                                                        
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without LATITUDE field' name                             
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    latitude IS NULL                                                            
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without LONGITUDE field' name                            
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    longitude IS NULL                                                           
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without RATE field' name                                 
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    rate IS NULL                                                                
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without REVIEWS field' name                              
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    reviews IS NULL                                                             
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without PHONE field' name                                
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    phone IS NULL                                                               
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records without WEBSITE field' name                              
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    website IS NULL                                                             
    AND (                                                                       
        type IS NOT NULL                                                        
        OR phone IS NOT NULL                                                    
        OR name IS NOT NULL                                                     
        OR full_address IS NOT NULL                                             
    )                                                                           
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records with broken data format of LATITUDE field' name          
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    latitude IS NOT NULL                                                        
    AND NOT REGEXP_LIKE(latitude, '^-?[0-9]+(\.[0-9]+|)$')                      
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records with broken data format of LONGITUDE field' name         
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    longitude IS NOT NULL                                                       
    AND NOT REGEXP_LIKE(longitude, '^-?[0-9]+(\.[0-9]+|)$')                     
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records with broken data format of RATE field' name              
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    rate IS NOT NULL                                                            
    AND NOT REGEXP_LIKE(rate, '^[0-9]+([.,][0-9]+|)$')                          
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records with broken data format of REVIEWS field' name           
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE                                                                           
    reviews IS NOT NULL                                                         
    AND NOT REGEXP_LIKE(reviews, '^[0-9]+$')                                    
                                                                                
UNION ALL                                                                       
                                                                                
SELECT                                                                          
    'Number of records with broken data format of PHONE field' name             
    , COUNT(*) value                                                            
    , calculate_percentage_for_report_on_initial_file(COUNT(*), MIN((SELECT value from number_of_product))) percentage                                          
FROM google_places                                                              
WHERE               
    phone is not null
    AND NOT REGEXP_LIKE(phone, '^[0-9+ ()-]+$')
;
