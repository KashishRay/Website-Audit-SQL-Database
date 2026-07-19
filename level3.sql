-- 1. Turn off Safe Update Mode
SET SQL_SAFE_UPDATES = 0;

-- 2. Run the Level 3 Performance Score Calculations
UPDATE lcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE tbt SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE cls SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE fcp SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE speed_index SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

-- 3. Turn Safe Update Mode back on (keeps your database secure!)
SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE document_structure SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE color_contrast SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE image_media SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE aria_attributes SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE deprecated_apis SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE console_health SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE image_asset_optimization SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE trust_safety SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE structured_data SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE document_meta_data SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE crawlability_indexing SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

UPDATE mobile_friendliness SET Score = CASE 
    WHEN Type = 'Lower' THEN GREATEST(0, LEAST(100, (CAST(Threshold AS DECIMAL(10,2)) / CAST(Value AS DECIMAL(10,2))) * 100))
    WHEN Type = 'Higher' THEN LEAST(100, (CAST(Value AS DECIMAL(10,2)) / CAST(Threshold AS DECIMAL(10,2))) * 100)
    WHEN Type = 'Zero' THEN GREATEST(0, 100 - (CAST(Value AS DECIMAL(10,2)) * 10))
    WHEN Type = 'Boolean' THEN CASE WHEN Value = 'True' THEN 100 ELSE 0 END
    WHEN Type = 'Boolean_Inverse' THEN CASE WHEN Value = 'False' THEN 100 ELSE 0 END
    ELSE 0 END;

SET SQL_SAFE_UPDATES = 1;