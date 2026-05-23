SELECT *
FROM recalls2;

-- Q1a. Total recalls per recalling firm - ranked
SELECT recalling_firm,
	COUNT(*)					AS total_recalls,
	ROUND(COUNT(*) * 100 /
		(SELECT COUNT(*) FROM recalls), 1)	 AS pct_of_total
FROM recalls2
WHERE recalling_firm IS NOT NULL
GROUP BY recalling_firm
ORDER BY total_recalls DESC
LIMIT 20;

SELECT recalling_firm, recall_date,
	COUNT(*)					AS total_recalls,
	ROUND(COUNT(*) * 100 /
		(SELECT COUNT(*) FROM recalls), 1)	 AS pct_of_total
FROM recalls2
WHERE recalling_firm IS NOT NULL
GROUP BY recalling_firm, recall_date
ORDER BY total_recalls DESC
LIMIT 20;

-- Q1b: Recall trend by year - is it growing?
SELECT recall_year,
	COUNT(*)   AS total_recall,
    SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END) AS class_1,
    SUM(CASE WHEN classification = 'class II' THEN 1 ELSE 0 END) AS class_2,
    SUM(CASE WHEN classification = 'class III' THEN 1 ELSE 0 END) AS class_3
FROM recalls2
WHERE recall_year IS NOT NULL
GROUP BY recall_year
ORDER BY recall_year;

SELECT recall_year,
	COUNT(*)   AS total_recall,
    SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END) AS class_1,
    SUM(CASE WHEN classification = 'class II' THEN 1 ELSE 0 END) AS class_2,
    SUM(CASE WHEN classification = 'class III' THEN 1 ELSE 0 END) AS class_3,
    ROUND(SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END) *100 / COUNT(*), 1) AS pct_class_1,
    ROUND(SUM(CASE WHEN classification = 'class II' THEN 1 ELSE 0 END) *100 / COUNT(*), 1) AS pct_class_2,
    ROUND(SUM(CASE WHEN classification = 'class III' THEN 1 ELSE 0 END) *100 / COUNT(*), 1) AS pct_class_3
FROM recalls2
WHERE recall_year IS NOT NULL
GROUP BY recall_year
ORDER BY recall_year;

-- Q2a: Recall count and Class I rate by reason category
SELECT reason_category,
	COUNT(*)								AS total_recalls,
    SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END)  AS class_1,
    ROUND(SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END) *100.0 / COUNT(*), 1) AS class_1_pct
FROM recalls2
WHERE reason_category IS NOT NULL
	AND classification IS NOT NULL
GROUP BY reason_category
ORDER BY total_recalls DESC;

-- Q2b: Full severity breakdown per reason_category
SELECT reason_category,
	COUNT(*)   AS total_recall,
    SUM(CASE WHEN classification = 'class I' THEN 1 ELSE 0 END) AS class_1,
    SUM(CASE WHEN classification = 'class II' THEN 1 ELSE 0 END) AS class_2,
    SUM(CASE WHEN classification = 'class III' THEN 1 ELSE 0 END) AS class_3
FROM recalls2
WHERE reason_category IS NOT NULL
	AND classification IS NOT NULL
GROUP BY reason_category
ORDER BY class_1 DESC;

-- Q3a: Recall pattern by month - all years
SELECT recall_month,
	COUNT(*)  										AS total_recalls,
    ROUND(COUNT(*) * 100.0 /
		(SELECT COUNT(*) FROM recalls2), 1)     	AS pct_of_annual
FROM recalls2
WHERE recall_month IS NOT NULL
GROUP BY recall_month
ORDER BY total_recalls DESC;

-- Q3b: Summer months specifically  (June, July, August)
-- Compare to the monthly average
SELECT
	CASE
		WHEN recall_month IN ('June', 'July', 'August') THEN 'Summer'
        WHEN recall_month IN ('December', 'January', 'February') THEN 'Winter'
        WHEN recall_month IN ('March', 'April', 'May') THEN 'Spring'
        ELSE 'Autumn'
	  END												AS season,
      COUNT(*)											AS recalls,
      ROUND(COUNT(*) * 100.0 /
		(SELECT COUNT(*) FROM recalls2), 1)     		AS pct
FROM recalls2
WHERE recall_month IS NOT NULL
GROUP BY season
ORDER BY recalls DESC;
      






