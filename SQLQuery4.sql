USE PerformanceGarageDB;
GO

/* Backfill DEFECT_STATUS_HISTORY for all 68 defect reports */
INSERT INTO DEFECT_STATUS_HISTORY (ReportID, ChangedBy, OldStatus, NewStatus, ChangedAt, Note)
SELECT ReportID,
       ReporterID,
       NULL,
       Status,
       DATEADD(HOUR, 10, CAST(ReportDate AS DATETIME2)),
       'Initial defect status logged.'
FROM DEFECT_REPORT
WHERE ReportID NOT IN (SELECT DISTINCT ReportID FROM DEFECT_STATUS_HISTORY);
GO

/* Verify all 17 table row counts */
SELECT t.name AS TableName, SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY TotalRows DESC, t.name ASC;
GO