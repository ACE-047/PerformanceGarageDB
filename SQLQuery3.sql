USE PerformanceGarageDB;
GO
INSERT INTO DEFECT_STATUS_HISTORY (ReportID, ChangedBy, OldStatus, NewStatus, ChangedAt, Note)
SELECT ReportID, ReporterID, NULL, Status, DATEADD(HOUR, 10, CAST(ReportDate AS DATETIME2)), 'Initial defect status logged.'
FROM DEFECT_REPORT
WHERE ReportID NOT IN (SELECT DISTINCT ReportID FROM DEFECT_STATUS_HISTORY);
GO