/*
Project Atlas
Author: Reggie Hargrove
Date: July 30, 2026

Description:
Initial environment verification.
Confirms PostgreSQL and DBeaver are configured correctly.
*/

SELECT
    'Project Atlas Environment Ready' AS status,
    CURRENT_DATE AS today,
    CURRENT_TIME AS current_time,
    CURRENT_USER AS database_user,
    version() AS postgres_version;
