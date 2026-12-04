-- Revert alexicourieux-resume-db:008-farm-register-screenshots from mysql

START TRANSACTION;

-- PROJECT_IMAGE_I18N rows cascade
DELETE FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` IN ('/images/farm-register/4-lactation.png', '/images/farm-register/5-exports.png', '/images/farm-register/6-sharing.png');

COMMIT;
