-- Verify alexicourieux-resume-db:006-farm-register on mysql

START TRANSACTION;

-- The 'farm-register' project exists with its EN and FR translations and 9 skills (fails if counts are wrong)
SELECT 1/(COUNT(*) = 1) FROM `PROJECT` WHERE ID = 'farm-register';
SELECT 1/(COUNT(*) = 2) FROM `PROJECT_I18N` WHERE PROJECT_ID = 'farm-register' AND `LANGUAGE` IN ('EN', 'FR');
SELECT 1/(COUNT(*) = 9) FROM `PROJECT_SKILL` WHERE PROJECT_ID = 'farm-register';

-- The 3 new skills exist, with a name in both languages and a category
SELECT 1/(COUNT(*) = 3) FROM `SKILL` WHERE ID IN ('capacitor', 'sqlite', 'tailwindcss');
SELECT 1/(COUNT(*) = 6) FROM `SKILL_I18N` WHERE SKILL_ID IN ('capacitor', 'sqlite', 'tailwindcss');
SELECT 1/(COUNT(*) = 3) FROM `SKILL_SKILL_CATEGORY`
WHERE (SKILL_ID = 'capacitor' AND SKILL_CATEGORY_ID = 'mobile')
   OR (SKILL_ID = 'sqlite' AND SKILL_CATEGORY_ID = 'db')
   OR (SKILL_ID = 'tailwindcss' AND SKILL_CATEGORY_ID = 'frontend');

-- Every skill used by the project exists, has a name in both languages and a category (fails if not)
SELECT 1/(COUNT(*) = 0) FROM `PROJECT_SKILL` ps
WHERE ps.PROJECT_ID = 'farm-register'
  AND (NOT EXISTS (SELECT 1 FROM `SKILL` s WHERE s.ID = ps.SKILL_ID)
   OR (SELECT COUNT(*) FROM `SKILL_I18N` si WHERE si.SKILL_ID = ps.SKILL_ID AND si.`LANGUAGE` IN ('EN', 'FR')) < 2
   OR NOT EXISTS (SELECT 1 FROM `SKILL_SKILL_CATEGORY` ssc WHERE ssc.SKILL_ID = ps.SKILL_ID));

ROLLBACK;
