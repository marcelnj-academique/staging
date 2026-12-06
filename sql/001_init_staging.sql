CREATE SCHEMA staging;
GO

CREATE SCHEMA intermediate;
GO

CREATE SCHEMA mart;
GO

CREATE TABLE staging.github_issues_raw
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    source VARCHAR(100) NOT NULL,
    endpoint VARCHAR(500) NOT NULL,
    external_id VARCHAR(200) NOT NULL,
    ingested_at DATETIMEOFFSET NOT NULL
        DEFAULT SYSDATETIMEOFFSET(),
    run_id VARCHAR(100) NOT NULL,
    payload NVARCHAR(MAX) NOT NULL,
    payload_hash VARCHAR(64) NOT NULL,

    CONSTRAINT CK_payload_json
        CHECK (ISJSON(payload) = 1),

    CONSTRAINT UQ_github_issues_raw
        UNIQUE (source, external_id, payload_hash)
);
