-- Verify alexicourieux-resume-db:010-freelance-experience on mysql

START TRANSACTION;

-- Fail unless the freelance experience is current (no end date)
SELECT 1/(COUNT(*) = 1) FROM resume.EXPERIENCE WHERE ID = 'freelance' AND START_DATE = '2026-03-01' AND END_DATE IS NULL;

-- Fail unless Antaes is closed
SELECT 1/(COUNT(*) = 1) FROM resume.EXPERIENCE WHERE ID = 'antaes' AND END_DATE = '2026-02-28';

-- Fail unless both languages exist
SELECT 1/(COUNT(*) = 2) FROM resume.EXPERIENCE_I18N WHERE EXPERIENCE_ID = 'freelance' AND `LANGUAGE` IN ('EN', 'FR');

-- Fail unless skills are attached
SELECT 1/(COUNT(*) > 0) FROM resume.EXPERIENCE_SKILL WHERE EXPERIENCE_ID = 'freelance';

ROLLBACK;
