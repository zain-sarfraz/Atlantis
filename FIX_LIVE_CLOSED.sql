-- ============================================================
-- FIX LIVE: set blockReason='closed' for current Lodgify closed days
-- + ensure column exists
-- HOW: phpMyAdmin → select LIVE database → SQL → Run this file
-- THEN: deploy latest backend with LODGIFY_API_KEY so cron/Sync
--       Lodgify keeps FUTURE closed dates correct automatically.
-- ============================================================

SET @col_exists := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME IN ('availability','Availability')
    AND COLUMN_NAME = 'blockReason'
);
SET @sql := IF(@col_exists = 0,
  'ALTER TABLE `availability` ADD COLUMN `blockReason` VARCHAR(20) NULL AFTER `available`',
  'SELECT ''blockReason already exists'' AS info');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @villa := (
  SELECT id FROM roomType WHERE lodgifyPropertyId = 714507 LIMIT 1
);
-- fallback lowercase table name (some hosts)
SET @villa := IFNULL(@villa, (SELECT id FROM roomtype WHERE lodgifyPropertyId = 714507 LIMIT 1));

UPDATE availability
SET blockReason = 'closed', available = 0
WHERE roomTypeId = @villa
  AND date IN (
  '2026-09-11',
  '2026-10-01',
  '2026-10-02',
  '2026-10-03',
  '2026-10-04',
  '2026-10-05',
  '2026-10-06',
  '2026-10-07',
  '2026-10-08',
  '2026-10-09',
  '2026-10-10',
  '2026-10-11',
  '2026-10-12',
  '2026-10-13',
  '2026-10-14',
  '2026-10-15',
  '2026-10-16',
  '2026-10-17',
  '2026-10-18',
  '2026-10-19',
  '2026-10-20',
  '2026-10-21',
  '2026-10-22',
  '2026-10-23',
  '2026-10-24',
  '2026-10-25',
  '2026-10-26',
  '2026-10-27',
  '2026-10-28',
  '2026-10-29',
  '2026-10-30',
  '2026-10-31',
  '2026-11-01',
  '2026-11-02',
  '2026-11-03',
  '2026-11-04',
  '2026-11-05',
  '2026-11-06',
  '2026-11-07',
  '2026-11-08',
  '2026-11-09',
  '2026-11-10',
  '2026-11-11',
  '2026-11-12',
  '2026-11-13',
  '2026-11-14',
  '2026-11-15',
  '2026-11-16',
  '2026-11-17',
  '2026-11-18',
  '2026-11-19',
  '2026-11-24',
  '2026-11-25',
  '2026-11-26',
  '2026-11-27',
  '2026-11-28',
  '2026-11-29',
  '2026-11-30',
  '2027-02-13',
  '2027-02-14',
  '2027-02-15',
  '2027-02-16',
  '2027-02-17',
  '2027-02-18',
  '2027-02-19',
  '2027-02-20'
);

SELECT blockReason, available, COUNT(*) c
FROM availability
WHERE roomTypeId = @villa
GROUP BY blockReason, available;

SELECT DATE_FORMAT(date,'%Y-%m-%d') AS closed_day
FROM availability
WHERE roomTypeId = @villa AND available=0 AND blockReason='closed'
ORDER BY date;
