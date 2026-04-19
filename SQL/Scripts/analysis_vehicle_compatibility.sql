
-- analysis layer:
/*

Inserting data from staging layer ---->> analysis layer 

This is one of the table that will going to use for the Final SQL Analysis.


Warning: Run this script carefully  because it will going to delete all the records from the table.

*/


TRUNCATE TABLE analysis.vehicle_compatibility;

INSERT INTO analysis.vehicle_compatibility(
	app_id,
    vehicles_id,
    model_name,
    manufacturer_name,
    vehicle_type,
    bottom_year,
    top_year

)
SELECT 
    app_id,
    c.vehicles_id,
    COALESCE(v.model_name,'Unknown') AS model_name,
    v.manufacturer_name,
    v.[Vechicle Type],
    c.bottom_year,
    c.top_year
FROM staging.compatibility AS c
left join staging.vehicles AS v
ON c.vehicles_id=v.id