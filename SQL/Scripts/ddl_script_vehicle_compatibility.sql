
-- analysis layer:
    -- Created the ddl schema for vehicle_compatibility table

/*

Warning: Don't run the script blindly, it will going to delete the table and all the data from the table.

*/

IF OBJECT_ID('analysis.vehicle_compatibility', 'U') IS NOT NULL
    DROP TABLE analysis.vehicle_compatibility;
GO

CREATE TABLE analysis.vehicle_compatibility(

	  app_id			INT
	 ,vehicles_id		SMALLINT
	 ,model_name		NVARCHAR(50)
	 ,manufacturer_name NVARCHAR(50)
	 ,vehicle_type		VARCHAR(20)
	,bottom_year		SMALLINT
	,top_year			SMALLINT
);