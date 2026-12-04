-- Verify alexicourieux-resume-db:008-farm-register-screenshots on mysql

START TRANSACTION;

-- Farm Register has 6 images with distinct orders 1 to 6 (fails if not)
SELECT 1/(COUNT(*) = 6) FROM `PROJECT_IMAGE` WHERE PROJECT_ID = 'farm-register' AND DISPLAY_ORDER BETWEEN 1 AND 6;
SELECT 1/(COUNT(DISTINCT DISPLAY_ORDER) = 6) FROM `PROJECT_IMAGE` WHERE PROJECT_ID = 'farm-register';
SELECT 1/(COUNT(*) = 3) FROM `PROJECT_IMAGE` WHERE (PROJECT_ID, IMAGE_URI, DISPLAY_ORDER) IN (('farm-register', '/images/farm-register/4-lactation.png', 4), ('farm-register', '/images/farm-register/5-exports.png', 5), ('farm-register', '/images/farm-register/6-sharing.png', 6));

-- Every image of the project has an alt text in both languages (fails if not)
SELECT 1/(COUNT(*) = 0) FROM `PROJECT_IMAGE` pi
WHERE pi.PROJECT_ID = 'farm-register'
  AND (SELECT COUNT(*) FROM `PROJECT_IMAGE_I18N` pii WHERE pii.PROJECT_IMAGE_ID = pi.ID AND pii.`LANGUAGE` IN ('EN', 'FR')) < 2;

ROLLBACK;
