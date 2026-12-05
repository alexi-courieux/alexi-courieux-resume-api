-- Revert alexicourieux-resume-db:009-farm-register-light-screenshots from mysql

START TRANSACTION;

-- PROJECT_IMAGE_I18N rows cascade
DELETE FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` IN ('/images/farm-register/2-animals.png', '/images/farm-register/3-animal.png', '/images/farm-register/4-record.png', '/images/farm-register/5-lactation.png', '/images/farm-register/7-exports.png');

INSERT INTO `PROJECT_IMAGE` (`PROJECT_ID`, `IMAGE_URI`, `DISPLAY_ORDER`) VALUES
('farm-register', '/images/farm-register/2-animal.png', 2),
('farm-register', '/images/farm-register/3-record.png', 3),
('farm-register', '/images/farm-register/4-lactation.png', 4),
('farm-register', '/images/farm-register/5-exports.png', 5);

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Animal page for Marguerite, a female Alpine goat: quick buttons to record an event (milk, weighing, treatment, vaccination...), then her details and identifiers.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/2-animal.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Fiche de Marguerite, une chèvre alpine : boutons de saisie rapide d''un événement (lait, pesée, traitement, vaccination...), puis ses détails et ses identifiants.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/2-animal.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'The "What happened?" screen listing the events that can be recorded: birth, weighing, treatment, vaccination, prescription, group move, movement, exit and mating.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/3-record.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'L''écran « Que s''est-il passé ? » listant les événements saisissables : naissance, pesée, traitement, vaccination, ordonnance, changement de lot, mouvement, sortie et saillie.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/3-record.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Lactation curve screen: a line chart of the milk sent to the tank each day over two weeks, with a selector to show the whole herd or a single animal, and the last day''s total in litres.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/4-lactation.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Écran de la courbe de lactation : un graphique du lait envoyé à la cuve chaque jour sur deux semaines, avec un sélecteur pour afficher tout le troupeau ou un seul animal, et le total du dernier jour en litres.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/4-lactation.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Register and exports screen: a date range, a button to download the farm register (registre d''élevage) as a printable PDF, and spreadsheet exports for animals on the farm, entries and exits, and care and treatments.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/5-exports.png';

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Écran Registre et exports : une période, un bouton pour télécharger le registre d''élevage en PDF à imprimer, et des exports tableur pour les animaux présents, les entrées et sorties, et les soins et traitements.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/5-exports.png';

UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Farm Register home screen: a to-do list with upcoming deadlines, low stock and expected births, a search by work number or ear tag, and buttons to register an animal or record an event.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/1-herd.png' AND pii.`LANGUAGE` = 'EN';

UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Écran d''accueil de Farm Register : une liste de tâches avec les échéances à venir, les stocks bas et les naissances attendues, une recherche par numéro de travail ou boucle, et des boutons pour enregistrer un animal ou saisir un événement.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/1-herd.png' AND pii.`LANGUAGE` = 'FR';

UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Online sharing settings: a note that the farm is only on this device, a button to put the farm online, and the list of people using the register with their roles (owner, employee, vet) and a form to add someone.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/6-sharing.png' AND pii.`LANGUAGE` = 'EN';

UPDATE `PROJECT_IMAGE_I18N` pii JOIN `PROJECT_IMAGE` pi ON pi.`ID` = pii.`PROJECT_IMAGE_ID`
SET pii.`ALT` = 'Réglages du partage en ligne : une note indiquant que l''élevage n''est que sur cet appareil, un bouton pour le mettre en ligne, la liste des personnes avec leur rôle (propriétaire, employé, vétérinaire) et un formulaire d''ajout.'
WHERE pi.`PROJECT_ID` = 'farm-register' AND pi.`IMAGE_URI` = '/images/farm-register/6-sharing.png' AND pii.`LANGUAGE` = 'FR';

COMMIT;
