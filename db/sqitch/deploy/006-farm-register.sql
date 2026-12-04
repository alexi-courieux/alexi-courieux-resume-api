-- Deploy alexicourieux-resume-db:006-farm-register to mysql

START TRANSACTION;

INSERT INTO `PROJECT` (`ID`, `LINK_URL`, `REPOSITORY_URL`, `PROJECT_DATE`, `DISPLAY_ORDER`, `FEATURED`) VALUES
('farm-register', 'https://farmregister.alexicourieux.com', 'https://github.com/alexi-courieux/farm-register', '2026-11-25', 0, 1);

INSERT INTO `PROJECT_I18N` (`PROJECT_ID`, `LANGUAGE`, `TITLE`, `SHORT_DESCRIPTION`, `DESCRIPTION`, `LINK_LABEL`, `THUMBNAIL_URI`, `THUMBNAIL_ALT`) VALUES
('farm-register', 'EN', 'Farm Register', 'An open-source, offline-first animal register for small farms.', 'Farm Register is an open-source, offline-first animal register for small farms, starting with goats and cattle in France. Births, weighings, treatments, vaccinations, movements and sales are recorded from a phone in the barn, with or without signal, and the official register can be printed when an inspector or vet asks for it. The register is an append-only log: nothing is silently changed or deleted, corrections are new entries, which also gives a full audit trail. The app is built with React and TypeScript, packaged for Android and iOS with Capacitor, and stores its data in SQLite on the device. A Go and PostgreSQL server, shipped with Docker Compose for self-hosting, handles sync between devices. The project is in active development.', 'Visit Farm Register', '/images/portfolio_farm_register_thumbnail.png', 'Farm Register on a phone: the page of a goat named Marguerite, with buttons to record milk, start of lactation, drying off, weighing, treatment and vaccination.'),
('farm-register', 'FR', 'Farm Register', 'Un registre d''élevage open source et hors ligne pour les petits élevages.', 'Farm Register est un registre d''élevage open source, pensé pour fonctionner hors ligne, destiné aux petits élevages, à commencer par les chèvres et les bovins en France. Naissances, pesées, traitements, vaccinations, mouvements et ventes sont saisis depuis un téléphone dans la bergerie, avec ou sans réseau, et le registre officiel peut être imprimé à la demande d''un contrôleur ou d''un vétérinaire. Le registre est un journal en ajout seul : rien n''est modifié ni supprimé silencieusement, les corrections sont de nouvelles entrées, ce qui donne aussi une piste d''audit complète. L''application est construite avec React et TypeScript, empaquetée pour Android et iOS avec Capacitor, et stocke ses données dans SQLite sur l''appareil. Un serveur Go et PostgreSQL, livré avec Docker Compose pour l''auto-hébergement, gère la synchronisation entre appareils. Le projet est en développement actif.', 'Visiter Farm Register', '/images/portfolio_farm_register_thumbnail.png', 'Farm Register sur un téléphone : la fiche d''une chèvre nommée Marguerite, avec des boutons pour saisir le lait, le début de lactation, le tarissement, une pesée, un traitement et une vaccination.');

-- Skills used by the project but not yet in the catalog
-- ('typescript', 'react', 'vite', 'golang', 'postgresql' and 'docker' already exist, with a category)
INSERT INTO `SKILL` (`ID`) VALUES
('capacitor'),
('sqlite'),
('tailwindcss');

INSERT INTO `SKILL_I18N` (`SKILL_ID`, `LANGUAGE`, `NAME`) VALUES
('capacitor', 'EN', 'Capacitor'),
('capacitor', 'FR', 'Capacitor'),
('sqlite', 'EN', 'SQLite'),
('sqlite', 'FR', 'SQLite'),
('tailwindcss', 'EN', 'Tailwind CSS'),
('tailwindcss', 'FR', 'Tailwind CSS');

INSERT INTO `SKILL_SKILL_CATEGORY` (`SKILL_ID`, `SKILL_CATEGORY_ID`) VALUES
('capacitor', 'mobile'),
('sqlite', 'db'),
('tailwindcss', 'frontend');

INSERT INTO `PROJECT_SKILL` (`PROJECT_ID`, `SKILL_ID`) VALUES
('farm-register', 'typescript'),
('farm-register', 'react'),
('farm-register', 'vite'),
('farm-register', 'tailwindcss'),
('farm-register', 'capacitor'),
('farm-register', 'sqlite'),
('farm-register', 'golang'),
('farm-register', 'postgresql'),
('farm-register', 'docker');

COMMIT;
