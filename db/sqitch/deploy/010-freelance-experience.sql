-- Deploy alexicourieux-resume-db:010-freelance-experience to mysql

START TRANSACTION;

# End the Antaes assignment, start the freelance activity right after
UPDATE resume.EXPERIENCE SET END_DATE='2026-02-28' WHERE ID='antaes';

INSERT INTO resume.EXPERIENCE (ID, START_DATE, END_DATE) VALUES ('freelance', '2026-03-01', NULL);

INSERT INTO resume.EXPERIENCE_I18N (EXPERIENCE_ID, `POSITION`, SHORT_DESCRIPTION, DESCRIPTION, COMPANY_NAME, `LANGUAGE`, IMAGE_URI, IMAGE_URI_DARK, IMAGE_ALT)
VALUES
    ('freelance', 'Full Stack Developer', 'Freelance full stack developer, from design to deployment.', 'Since March 2026, I run my own business (EI Alexi Courieux) as a freelance full stack developer, working remotely. I take projects from design to deployment: web and mobile applications, SaaS products, cloud-hosted back ends and databases, and custom software.

I also build and publish my own products, such as Farm Register, an open-source, offline-first animal register for small farms built with React, TypeScript, Capacitor, Go and PostgreSQL.', 'EI Alexi Courieux', 'EN', 'images/experience-freelance.svg', 'images/experience-freelance_dark.svg', 'Freelance Logo'),
    ('freelance', 'Développeur Full Stack', 'Développeur full stack freelance, de la conception au déploiement.', 'Depuis mars 2026, j''exerce en entreprise individuelle (EI Alexi Courieux) en tant que développeur full stack freelance, à distance. J''accompagne les projets de la conception au déploiement : applications web et mobiles, produits SaaS, back ends et bases de données hébergés dans le cloud, et logiciels sur mesure.

Je conçois et publie aussi mes propres produits, comme Farm Register, un registre d''élevage open source et hors ligne pour les petits élevages, construit avec React, TypeScript, Capacitor, Go et PostgreSQL.', 'EI Alexi Courieux', 'FR', 'images/experience-freelance.svg', 'images/experience-freelance_dark.svg', 'Logo Freelance');

# Experience is not committed yet when its skills are inserted
SET FOREIGN_KEY_CHECKS = 0;
INSERT INTO resume.EXPERIENCE_SKILL (EXPERIENCE_ID, SKILL_ID) VALUES
    ('freelance', 'typescript'),
    ('freelance', 'react'),
    ('freelance', 'vite'),
    ('freelance', 'tailwindcss'),
    ('freelance', 'capacitor'),
    ('freelance', 'sqlite'),
    ('freelance', 'golang'),
    ('freelance', 'java'),
    ('freelance', 'spring'),
    ('freelance', 'rest'),
    ('freelance', 'postgresql'),
    ('freelance', 'docker'),
    ('freelance', 'aws'),
    ('freelance', 'git'),
    ('freelance', 'github'),
    ('freelance', 'github_actions');
SET FOREIGN_KEY_CHECKS = 1;

COMMIT;
