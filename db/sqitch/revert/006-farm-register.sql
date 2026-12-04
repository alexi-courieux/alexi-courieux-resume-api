-- Revert alexicourieux-resume-db:006-farm-register from mysql

START TRANSACTION;

-- PROJECT_I18N and PROJECT_SKILL rows cascade
DELETE FROM `PROJECT` WHERE `ID` = 'farm-register';

-- Skills added by this migration (SKILL_I18N and SKILL_SKILL_CATEGORY rows cascade)
DELETE FROM `SKILL` WHERE `ID` IN ('capacitor', 'sqlite', 'tailwindcss');

COMMIT;
