-- ─────────────────────────────────────────────────────────────────────────────
-- Slot Booking App — MySQL Schema
-- Run: mysql -u root -p < schema.sql
-- ─────────────────────────────────────────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS slotbooking;
USE slotbooking;

DROP TABLE IF EXISTS slots;

CREATE TABLE slots (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    slot_date    DATE         NOT NULL,
    slot_time    TIME         NOT NULL,
    status       ENUM('available', 'booked') DEFAULT 'available',
    booked_by    VARCHAR(100),
    phone        VARCHAR(20),
    email        VARCHAR(100),
    service_type VARCHAR(50),
    booked_at    DATETIME,
    UNIQUE KEY uq_slot (slot_date, slot_time)
);

-- ── Seed: generate slots for the next 5 days ─────────────────────────────────
INSERT INTO slots (slot_date, slot_time) VALUES
-- Today
(CURDATE(), '09:00:00'), (CURDATE(), '09:30:00'), (CURDATE(), '10:00:00'),
(CURDATE(), '10:30:00'), (CURDATE(), '11:00:00'), (CURDATE(), '11:30:00'),
(CURDATE(), '14:00:00'), (CURDATE(), '14:30:00'), (CURDATE(), '15:00:00'),
(CURDATE(), '15:30:00'), (CURDATE(), '16:00:00'), (CURDATE(), '16:30:00'),
-- Tomorrow
(CURDATE() + INTERVAL 1 DAY, '09:00:00'), (CURDATE() + INTERVAL 1 DAY, '09:30:00'),
(CURDATE() + INTERVAL 1 DAY, '10:00:00'), (CURDATE() + INTERVAL 1 DAY, '10:30:00'),
(CURDATE() + INTERVAL 1 DAY, '11:00:00'), (CURDATE() + INTERVAL 1 DAY, '11:30:00'),
(CURDATE() + INTERVAL 1 DAY, '14:00:00'), (CURDATE() + INTERVAL 1 DAY, '14:30:00'),
(CURDATE() + INTERVAL 1 DAY, '15:00:00'), (CURDATE() + INTERVAL 1 DAY, '15:30:00'),
(CURDATE() + INTERVAL 1 DAY, '16:00:00'), (CURDATE() + INTERVAL 1 DAY, '16:30:00'),
-- Day +2
(CURDATE() + INTERVAL 2 DAY, '09:00:00'), (CURDATE() + INTERVAL 2 DAY, '09:30:00'),
(CURDATE() + INTERVAL 2 DAY, '10:00:00'), (CURDATE() + INTERVAL 2 DAY, '10:30:00'),
(CURDATE() + INTERVAL 2 DAY, '11:00:00'), (CURDATE() + INTERVAL 2 DAY, '11:30:00'),
(CURDATE() + INTERVAL 2 DAY, '14:00:00'), (CURDATE() + INTERVAL 2 DAY, '14:30:00'),
(CURDATE() + INTERVAL 2 DAY, '15:00:00'), (CURDATE() + INTERVAL 2 DAY, '15:30:00'),
(CURDATE() + INTERVAL 2 DAY, '16:00:00'), (CURDATE() + INTERVAL 2 DAY, '16:30:00'),
-- Day +3
(CURDATE() + INTERVAL 3 DAY, '09:00:00'), (CURDATE() + INTERVAL 3 DAY, '09:30:00'),
(CURDATE() + INTERVAL 3 DAY, '10:00:00'), (CURDATE() + INTERVAL 3 DAY, '10:30:00'),
(CURDATE() + INTERVAL 3 DAY, '11:00:00'), (CURDATE() + INTERVAL 3 DAY, '11:30:00'),
(CURDATE() + INTERVAL 3 DAY, '14:00:00'), (CURDATE() + INTERVAL 3 DAY, '14:30:00'),
(CURDATE() + INTERVAL 3 DAY, '15:00:00'), (CURDATE() + INTERVAL 3 DAY, '15:30:00'),
(CURDATE() + INTERVAL 3 DAY, '16:00:00'), (CURDATE() + INTERVAL 3 DAY, '16:30:00'),
-- Day +4
(CURDATE() + INTERVAL 4 DAY, '09:00:00'), (CURDATE() + INTERVAL 4 DAY, '09:30:00'),
(CURDATE() + INTERVAL 4 DAY, '10:00:00'), (CURDATE() + INTERVAL 4 DAY, '10:30:00'),
(CURDATE() + INTERVAL 4 DAY, '11:00:00'), (CURDATE() + INTERVAL 4 DAY, '11:30:00'),
(CURDATE() + INTERVAL 4 DAY, '14:00:00'), (CURDATE() + INTERVAL 4 DAY, '14:30:00'),
(CURDATE() + INTERVAL 4 DAY, '15:00:00'), (CURDATE() + INTERVAL 4 DAY, '15:30:00'),
(CURDATE() + INTERVAL 4 DAY, '16:00:00'), (CURDATE() + INTERVAL 4 DAY, '16:30:00');
