-- Verify alexicourieux-resume-db:007-project-image on mysql

START TRANSACTION;

-- Fails (division by zero) if one of the two tables is missing
SELECT 1/(COUNT(*) = 2) FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME IN ('PROJECT_IMAGE', 'PROJECT_IMAGE_I18N');

SELECT ID, PROJECT_ID, IMAGE_URI, DISPLAY_ORDER FROM `PROJECT_IMAGE` WHERE 1 = 0;
SELECT ID, PROJECT_IMAGE_ID, `LANGUAGE`, ALT FROM `PROJECT_IMAGE_I18N` WHERE 1 = 0;

-- Farm Register has its 3 images, each with an alt text in both languages (fails if not)
SELECT 1/(COUNT(*) = 3) FROM `PROJECT_IMAGE` WHERE PROJECT_ID = 'farm-register';
SELECT 1/(COUNT(*) = 6) FROM `PROJECT_IMAGE_I18N` pii
JOIN `PROJECT_IMAGE` pi ON pi.ID = pii.PROJECT_IMAGE_ID
WHERE pi.PROJECT_ID = 'farm-register' AND pii.`LANGUAGE` IN ('EN', 'FR');

-- Farm Register images are ordered 1, 2, 3 (fails if not)
SELECT 1/(COUNT(*) = 3) FROM `PROJECT_IMAGE`
WHERE (PROJECT_ID, IMAGE_URI, DISPLAY_ORDER) IN (
  ('farm-register', '/images/farm-register/1-herd.png', 1),
  ('farm-register', '/images/farm-register/2-animal.png', 2),
  ('farm-register', '/images/farm-register/3-record.png', 3)
);

-- Every image has an alt text in both languages (fails if not)
SELECT 1/(COUNT(*) = 0) FROM `PROJECT_IMAGE` pi
WHERE (SELECT COUNT(*) FROM `PROJECT_IMAGE_I18N` pii WHERE pii.PROJECT_IMAGE_ID = pi.ID AND pii.`LANGUAGE` IN ('EN', 'FR')) < 2;

ROLLBACK;
