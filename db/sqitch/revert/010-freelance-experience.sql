-- Revert alexicourieux-resume-db:010-freelance-experience from mysql

START TRANSACTION;

DELETE FROM resume.EXPERIENCE_SKILL WHERE EXPERIENCE_ID = 'freelance';
DELETE FROM resume.EXPERIENCE_I18N WHERE EXPERIENCE_ID = 'freelance';
DELETE FROM resume.EXPERIENCE WHERE ID = 'freelance';

UPDATE resume.EXPERIENCE SET END_DATE = NULL WHERE ID = 'antaes';

COMMIT;
