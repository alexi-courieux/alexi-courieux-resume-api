-- Verify alexicourieux-resume-db:009-farm-register-light-screenshots on mysql

START TRANSACTION;

-- Farm Register has exactly these 7 images in this order (fails if not)
SELECT 1/(COUNT(*) = 7) FROM `PROJECT_IMAGE` WHERE PROJECT_ID = 'farm-register';
SELECT 1/(COUNT(*) = 7) FROM `PROJECT_IMAGE` WHERE (PROJECT_ID, IMAGE_URI, DISPLAY_ORDER) IN (
  ('farm-register', '/images/farm-register/1-herd.png', 1),
  ('farm-register', '/images/farm-register/2-animals.png', 2),
  ('farm-register', '/images/farm-register/3-animal.png', 3),
  ('farm-register', '/images/farm-register/4-record.png', 4),
  ('farm-register', '/images/farm-register/5-lactation.png', 5),
  ('farm-register', '/images/farm-register/6-sharing.png', 6),
  ('farm-register', '/images/farm-register/7-exports.png', 7)
);

-- Every image of the project has an alt text in both languages (fails if not)
SELECT 1/(COUNT(*) = 0) FROM `PROJECT_IMAGE` pi
WHERE pi.PROJECT_ID = 'farm-register'
  AND (SELECT COUNT(*) FROM `PROJECT_IMAGE_I18N` pii WHERE pii.PROJECT_IMAGE_ID = pi.ID AND pii.`LANGUAGE` IN ('EN', 'FR')) < 2;

ROLLBACK;
