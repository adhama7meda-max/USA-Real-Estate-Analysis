USE US_RealEstate_DB;
GO

-- 1. Check total rows, missing values (Nulls), and invalid numbers
SELECT 
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN price IS NULL OR price <= 0 THEN 1 ELSE 0 END) AS Invalid_Price,
    SUM(CASE WHEN bed IS NULL OR bed <= 0 THEN 1 ELSE 0 END) AS Null_Or_Zero_Bed,
    SUM(CASE WHEN bath IS NULL OR bath <= 0 THEN 1 ELSE 0 END) AS Null_Or_Zero_Bath,
    SUM(CASE WHEN house_size IS NULL OR house_size <= 0 THEN 1 ELSE 0 END) AS Invalid_HouseSize,
    SUM(CASE WHEN state IS NULL OR city IS NULL THEN 1 ELSE 0 END) AS Missing_Location
FROM [dbo].[realtor-data.zip];

-- 2. Check property status distribution
SELECT status, COUNT(*) AS Count_Status
FROM [dbo].[realtor-data.zip]
GROUP BY status;


USE US_RealEstate_DB;
GO

-- Drop table if it already exists
DROP TABLE IF EXISTS dbo.cleaned_real_estate;
GO

-- Create cleaned table with calculated Price_Per_SqFt and remove duplicates
WITH DeduplicatedData AS (
    SELECT 
        status,
        price,
        CAST(bed AS INT) AS bed,
        bath,
        acre_lot,
        TRIM(city) AS city,
        TRIM(state) AS state,
        zip_code,
        house_size,
        TRY_CAST(prev_sold_date AS DATE) AS prev_sold_date,
        ROUND(price / NULLIF(house_size, 0), 2) AS price_per_sqft,
        ROW_NUMBER() OVER (
            PARTITION BY status, price, bed, bath, city, state, zip_code, house_size 
            ORDER BY (SELECT NULL)
        ) AS row_num
    FROM [dbo].[realtor-data.zip]
    WHERE 
        price > 10000               -- Remove invalid/unrealistic low prices
        AND house_size > 100        -- Remove invalid/tiny house sizes
        AND bed > 0                 -- Remove 0 or null bedrooms
        AND bath > 0                -- Remove 0 or null bathrooms
        AND state IS NOT NULL       -- Ensure valid state
        AND city IS NOT NULL        -- Ensure valid city
)
SELECT 
    status,
    price,
    bed,
    bath,
    acre_lot,
    city,
    state,
    zip_code,
    house_size,
    prev_sold_date,
    price_per_sqft
INTO dbo.cleaned_real_estate
FROM DeduplicatedData
WHERE row_num = 1;

-- Check final cleaned row count
SELECT COUNT(*) AS Cleaned_Total_Rows FROM dbo.cleaned_real_estate;


USE US_RealEstate_DB;
GO

-- 1. Overall Market KPIs
SELECT 
    COUNT(*) AS Total_Properties,
    ROUND(AVG(price), 2) AS Avg_Price,
    ROUND(AVG(house_size), 2) AS Avg_House_Size,
    ROUND(AVG(price_per_sqft), 2) AS Avg_Price_Per_SqFt
FROM dbo.cleaned_real_estate;

-- 2. Status Breakdown (For Sale vs Sold)
SELECT 
    status,
    COUNT(*) AS Property_Count,
    ROUND(AVG(price), 2) AS Avg_Price,
    ROUND(AVG(price_per_sqft), 2) AS Avg_Price_Per_SqFt
FROM dbo.cleaned_real_estate
GROUP BY status
ORDER BY Property_Count DESC;

-- 3. Top 10 States by Average Price (with at least 1,000 listings to avoid outliers)
SELECT TOP 10
    state,
    COUNT(*) AS Listings_Count,
    ROUND(AVG(price), 2) AS Avg_Price,
    ROUND(AVG(price_per_sqft), 2) AS Avg_Price_Per_SqFt
FROM dbo.cleaned_real_estate
GROUP BY state
HAVING COUNT(*) >= 1000
ORDER BY Avg_Price DESC;

-- 4. Impact of Number of Bedrooms (1 to 6 Bedrooms) on Price & Size
SELECT 
    bed,
    COUNT(*) AS Property_Count,
    ROUND(AVG(price), 2) AS Avg_Price,
    ROUND(AVG(house_size), 2) AS Avg_Size
FROM dbo.cleaned_real_estate
WHERE bed BETWEEN 1 AND 6
GROUP BY bed
ORDER BY bed ASC;