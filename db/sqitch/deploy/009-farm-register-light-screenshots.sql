-- Deploy alexicourieux-resume-db:009-farm-register-light-screenshots to mysql

START TRANSACTION;

-- New Farm Register screenshots (light theme, taken on a phone): herd, animals list, animal page, record panel, lactation curve, sharing, register and exports.
-- 1-herd.png and 6-sharing.png keep their URI (new picture, new alt text). 2-animal, 3-record, 4-lactation and 5-exports are replaced
-- (their PROJECT_IMAGE_I18N rows cascade). 7-exports.png is new; it takes order 7 so that sharing stays at 6.
DELETE FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` IN (
  '/images/farm-register/2-animal.png',
  '/images/farm-register/3-record.png',
  '/images/farm-register/4-lactation.png',
  '/images/farm-register/5-exports.png'
);

INSERT INTO `PROJECT_IMAGE` (`PROJECT_ID`, `IMAGE_URI`, `DISPLAY_ORDER`) VALUES
('farm-register', '/images/farm-register/2-animals.png', 2),
('farm-register', '/images/farm-register/3-animal.png', 3),
('farm-register', '/images/farm-register/4-record.png', 4),
('farm-register', '/images/farm-register/5-lactation.png', 5),
('farm-register', '/images/farm-register/7-exports.png', 7);

-- 1: herd
UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Farm Register home screen: buttons to register an animal or record an event, a search by work number with a scan mode for stick readers, and a to-do list with deadlines such as a birth to notify and the farm register to print.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/1-herd.png' AND pii.`LANGUAGE` = 'EN';
UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Écran d''accueil de Farm Register : des boutons pour enregistrer un animal ou saisir un événement, une recherche par numéro de travail avec un mode lecteur pour les bâtons de lecture, et une liste de tâches avec des échéances comme une naissance à notifier et le registre d''élevage à imprimer.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/1-herd.png' AND pii.`LANGUAGE` = 'FR';

-- 2: animals list
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Animals list: 47 animals shown with work number, official ID, species, sex and age, with a search box, filters, a scan mode, and buttons to import a spreadsheet or register an animal.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/2-animals.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Liste des animaux : 47 animaux affichés avec leur numéro de travail, leur identifiant officiel, leur espèce, leur sexe et leur âge, avec une recherche, des filtres, un mode lecteur, et des boutons pour importer un tableur ou enregistrer un animal.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/2-animals.png';

-- 3: animal page
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Animal page for Marguerite, a goat: a warning with the meat and milk withdrawal dates after a treatment, then quick buttons to record milk, weighing, treatment, a note, vaccination, birth, a move or an exit.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/3-animal.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Fiche de Marguerite, une chèvre : un avertissement avec les dates de délai d''attente pour la viande et le lait après un traitement, puis des boutons de saisie rapide pour le lait, la pesée, un traitement, une note, une vaccination, une naissance, un déplacement ou une sortie.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/3-animal.png';

-- 4: record panel
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'The "What happened?" screen listing the events that can be recorded: the most used (weighing, treatment, vaccination), then everything else such as birth, prescription and group move.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/4-record.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'L''écran « Que s''est-il passé ? » listant les événements saisissables : les plus utilisés (pesée, traitement, vaccination), puis tout le reste comme la naissance, l''ordonnance et le changement de lot.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/4-record.png';

-- 5: lactation curve
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Lactation curve screen for a single goat: a line chart of her daily milk in litres since the start of lactation, with a selector to show the whole herd, a group or one animal, and the last day''s total.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/5-lactation.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Écran de la courbe de lactation d''une chèvre : un graphique de son lait quotidien en litres depuis le début de la lactation, avec un sélecteur pour afficher tout le troupeau, un lot ou un seul animal, et le total du dernier jour.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/5-lactation.png';

-- 7: register and exports
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Register and exports screen: a date range, a button to download the farm register (registre d''élevage) as a printable PDF, and spreadsheet exports for animals on the farm, entries and exits, and care and treatments.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/7-exports.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Écran Registre et exports : une période, un bouton pour télécharger le registre d''élevage en PDF à imprimer, et des exports tableur pour les animaux présents, les entrées et sorties, et les soins et traitements.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/7-exports.png';

-- 6: sharing
UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'The "Online sharing and copy" settings: a note that the farm is only on this device and works without an account, the benefits of going online, a "Put the farm online" button, and the start of the list of people using the register.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/6-sharing.png' AND pii.`LANGUAGE` = 'EN';
UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Les réglages « Partage en ligne et copie » : une note indiquant que l''élevage n''est que sur cet appareil et fonctionne sans compte, les avantages de la mise en ligne, un bouton « Mettre l''élevage en ligne », et le début de la liste des personnes qui utilisent le registre.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/6-sharing.png' AND pii.`LANGUAGE` = 'FR';

COMMIT;
