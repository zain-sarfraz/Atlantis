-- ============================================================
-- FIX LIVE: restore Booked + guest NAMES on Availability calendar
-- HOW: phpMyAdmin → select LIVE DB → SQL → Run
-- Then Admin → Sync Lodgify (imports guest first/last names)
-- Then hard-refresh /admin/availability
-- ============================================================

SET @villa := (
  SELECT id FROM roomType WHERE lodgifyPropertyId = 714507 LIMIT 1
);
SET @villa := IFNULL(
  @villa,
  (SELECT id FROM roomtype WHERE lodgifyPropertyId = 714507 LIMIT 1)
);

-- Nights that belong to a real booking → blockReason=booking (shows as Booked + name)
UPDATE availability a
INNER JOIN booking b
  ON a.date >= DATE(b.checkIn)
 AND a.date < DATE(b.checkOut)
 AND b.status IN ('CONFIRMED', 'PENDING', 'CHECKED_IN')
SET a.available = 0,
    a.blockReason = 'booking'
WHERE a.roomTypeId = @villa;

-- Verify
SELECT a.blockReason, COUNT(*) c
FROM availability a
WHERE a.roomTypeId = @villa
GROUP BY a.blockReason;

SELECT DATE_FORMAT(a.date,'%Y-%m-%d') AS night,
       a.blockReason,
       CONCAT(b.firstName, ' ', b.lastName) AS guest_name,
       b.bookingRef
FROM availability a
JOIN booking b
  ON a.date >= DATE(b.checkIn)
 AND a.date < DATE(b.checkOut)
 AND b.status IN ('CONFIRMED', 'PENDING', 'CHECKED_IN')
WHERE a.roomTypeId = @villa
  AND a.date >= '2026-12-01'
  AND a.date < '2027-01-01'
ORDER BY a.date
LIMIT 40;
