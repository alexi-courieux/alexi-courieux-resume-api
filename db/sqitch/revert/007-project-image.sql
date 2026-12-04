-- Revert alexicourieux-resume-db:007-project-image from mysql

START TRANSACTION;

DROP TABLE `PROJECT_IMAGE_I18N`;
DROP TABLE `PROJECT_IMAGE`;

COMMIT;
