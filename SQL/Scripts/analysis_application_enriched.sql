-- analysis layer:
/*

Inserting data from Staging layer ------>>  analysis layer 

This is one of the table that will going to use for the Final SQL Analysis.


Warning: Run this script carefully  because it will going to delete all the records from the table.

*/

TRUNCATE TABLE analysis.applications_enriched;

INSERT INTO analysis.applications_enriched(
        app_id 
       ,seller_id 
       ,city 
      ,price_usd
      ,price_flag
      ,app_status
      ,category_id
      ,category_name 
      ,parent_category 
      ,vehicle_type 
      ,item_condition 
      ,app_register_date
)
SELECT   app_id
        ,seller_id
        ,COALESCE(s.[City ],'Unkonwn') as city
        , CAST (price_usd AS DECIMAL(12,0)) as price_usd
        ,CASE 
            WHEN price_usd<>0   THEN  'Valid'
            ELSE 'Invalid'
         END AS price_flag
        ,status_name
        ,category_id
        ,p.new_category_name  as category_name
        ,p.parent_name as parent_category
        ,vehicle_type
        ,item_condition
        ,app_register_date
  FROM [staging].[applications] as a
  left join staging.seller as s
  ON a.seller_id=s.id
  left join (

    -- applying self join on the product_category to get the parent_name  od the products
      SELECT p.id
            ,p.new_category_name
            ,CASE 
                  WHEN p1.new_category_name IS NULL THEN 'Root Category'
                  ELSE p1.new_category_name
             END AS parent_name

        FROM [staging].[product_category] as p
        left join staging.product_category as p1
        ON p.parent_category_id=p1.id
  ) as  p
  ON a.category_id=p.id
  
