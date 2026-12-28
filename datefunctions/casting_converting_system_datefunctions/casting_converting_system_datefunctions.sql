SELECT
    order_id,
    customer_name,
    order_date,
    YEAR(order_date)                                  AS order_year,
    MONTH(order_date)                                 AS order_month_num,
    DAY(order_date)                                   AS order_day,
    EOMONTH(order_date)                               AS month_end_date,
    SYSUTCDATETIME()                                  AS sys_utc_date_time,
    GETDATE()                                         AS server_time_datetime, -- same rounded(miliseconds)
    CURRENT_TIMESTAMP                                 AS ansi_server_time_datetime, -- same rounded(miliseconds)
    SYSDATETIME()                                     AS server_time_datetime2 -- same (not rounded - 6 digit milisecond )
FROM dbo.orders;

-- SYSDATETIME() - Preferred clock (local)	
-- Audit columns (created_at, updated_at) when staying on local DB time,
-- Though 
-- SYSUTCDATETIME() is usually safer for multi-region/clinical pipelines.

select
    CAST(order_date AS VARCHAR(30)),
    TRY_CAST(CAST(order_date AS VARCHAR(30)) AS DATE) AS order_date_safe_cast,
    TRY_CONVERT(DATE, CAST(order_date AS VARCHAR(30)), 23) AS order_date_safe_convert_iso
FROM dbo.orders;