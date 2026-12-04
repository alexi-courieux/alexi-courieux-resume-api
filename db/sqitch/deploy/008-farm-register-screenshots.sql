-- Deploy alexicourieux-resume-db:008-farm-register-screenshots to mysql

START TRANSACTION;

-- Screenshots 4 to 6 of Farm Register (1 to 3 come with 007): lactation curve, register and exports, sharing
INSERT INTO `PROJECT_IMAGE` (`PROJECT_ID`, `IMAGE_URI`, `DISPLAY_ORDER`) VALUES
('farm-register', '/images/farm-register/4-lactation.png', 4),
('farm-register', '/images/farm-register/5-exports.png', 5),
('farm-register', '/images/farm-register/6-sharing.png', 6);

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

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Online sharing settings: a note that the farm is only on this device, a button to put the farm online, and the list of people using the register with their roles (owner, employee, vet) and a form to add someone.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/6-sharing.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Réglages du partage en ligne : une note indiquant que l''élevage n''est que sur cet appareil, un bouton pour le mettre en ligne, la liste des personnes avec leur rôle (propriétaire, employé, vétérinaire) et un formulaire d''ajout.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/6-sharing.png';

COMMIT;
