USE EngineerOS;

CREATE OR REPLACE VIEW engineering_kpis AS
SELECT
    -- Basic counts
    (SELECT COUNT(*) FROM Employee) AS total_employees,

    (SELECT COUNT(*) FROM Task) AS total_tasks,

    (SELECT COUNT(*)
     FROM Task
     WHERE status = 'Completed') AS completed_tasks,

    -- Task performance
    (SELECT COUNT(*)
     FROM Task
     WHERE actual_hours > estimated_hours) AS delayed_tasks,

    ROUND(
        (SELECT COUNT(*)
         FROM Task
         WHERE actual_hours > estimated_hours)
        * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Task), 0),
        2
    ) AS delay_rate_percent,

    ROUND(
        (SELECT COUNT(*)
         FROM Task
         WHERE status = 'Completed')
        * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Task), 0),
        2
    ) AS completion_rate_percent,

    -- Effort analysis
    (SELECT COALESCE(SUM(estimated_hours), 0)
     FROM Task) AS total_estimated_hours,

    (SELECT COALESCE(SUM(actual_hours), 0)
     FROM Task) AS total_actual_hours,

    (
        (SELECT COALESCE(SUM(actual_hours), 0) FROM Task)
        -
        (SELECT COALESCE(SUM(estimated_hours), 0) FROM Task)
    ) AS total_variance_hours,

    ROUND(
        (
            (SELECT COALESCE(SUM(actual_hours), 0) FROM Task)
            -
            (SELECT COALESCE(SUM(estimated_hours), 0) FROM Task)
        ) * 100.0 /
        NULLIF(
            (SELECT COALESCE(SUM(estimated_hours), 0) FROM Task),
            0
        ),
        2
    ) AS effort_variance_percent,

    -- Bug analysis
    (SELECT COUNT(*) FROM Bug) AS total_bugs,

    (SELECT COUNT(*)
     FROM Bug
     WHERE status = 'Open') AS open_bugs,

    (SELECT COUNT(*)
     FROM Bug
     WHERE status = 'Closed') AS closed_bugs,

    (SELECT COUNT(*)
     FROM Bug
     WHERE severity = 'Critical') AS critical_bugs,

    ROUND(
        (SELECT COUNT(*)
         FROM Bug
         WHERE status = 'Closed')
        * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Bug), 0),
        2
    ) AS bug_closure_rate_percent,

    ROUND(
        (SELECT COUNT(*)
         FROM Bug
         WHERE severity = 'Critical')
        * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Bug), 0),
        2
    ) AS critical_bug_rate_percent;