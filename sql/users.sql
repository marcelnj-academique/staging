CREATE ROLE role_staging;
CREATE ROLE role_intermediate;
CREATE ROLE role_mart;
GO

GRANT SELECT, INSERT
ON SCHEMA::staging TO role_staging;

GRANT SELECT, INSERT
ON SCHEMA::intermediate TO role_intermediate;

GRANT SELECT, INSERT
ON SCHEMA::mart TO role_mart;
GO

DENY SELECT, INSERT, UPDATE, DELETE
ON SCHEMA::staging TO role_intermediate;

DENY SELECT, INSERT, UPDATE, DELETE
ON SCHEMA::staging TO role_mart;
GO
