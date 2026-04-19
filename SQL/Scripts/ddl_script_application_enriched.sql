

-- analysis layer:
    -- Created the ddl schema for applications_encriched table

/*

Warning: Don't run the script blindly, it will going to delete the table and all the data from the table.

*/


IF OBJECT_ID('analysis.applications_enriched', 'U') IS NOT NULL
    DROP TABLE analysis.applications_enriched;
GO

CREATE TABLE analysis.applications_enriched (

       app_id           INT not null
       ,seller_id       INT
       ,city            VARCHAR(20)
      ,price_usd        DECIMAL(12,0)
      ,price_flag       VARCHAR(10)
      ,app_status       VARCHAR(20)
      ,category_id      SMALLINT
      ,category_name    VARCHAR(60)
      ,parent_category  VARCHAR(60)
      ,vehicle_type     VARCHAR(20)
      ,item_condition   VARCHAR(20)
      ,app_register_date DATE
  
);


