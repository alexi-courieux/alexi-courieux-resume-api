-- Deploy alexicourieux-resume-db:007-project-image to mysql

START TRANSACTION;

-- Gallery images shown in the project detail panel, displayed by DISPLAY_ORDER (ties broken alphabetically by IMAGE_URI)
CREATE TABLE `PROJECT_IMAGE` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `PROJECT_ID` varchar(100) NOT NULL,
  `IMAGE_URI` varchar(255) NOT NULL,
  `DISPLAY_ORDER` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `PROJECT_IMAGE_UNIQUE` (`PROJECT_ID`,`IMAGE_URI`),
  CONSTRAINT `PROJECT_IMAGE_PROJECT_fk` FOREIGN KEY (`PROJECT_ID`) REFERENCES `PROJECT` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `PROJECT_IMAGE_I18N` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `PROJECT_IMAGE_ID` int NOT NULL,
  `LANGUAGE` varchar(2) NOT NULL DEFAULT 'EN',
  `ALT` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `PROJECT_IMAGE_I18N_UNIQUE` (`PROJECT_IMAGE_ID`,`LANGUAGE`),
  CONSTRAINT `PROJECT_IMAGE_I18N_PROJECT_IMAGE_fk` FOREIGN KEY (`PROJECT_IMAGE_ID`) REFERENCES `PROJECT_IMAGE` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Farm Register screenshots
INSERT INTO `PROJECT_IMAGE` (`PROJECT_ID`, `IMAGE_URI`, `DISPLAY_ORDER`) VALUES
('farm-register', '/images/farm-register/1-herd.png', 1),
('farm-register', '/images/farm-register/2-animal.png', 2),
('farm-register', '/images/farm-register/3-record.png', 3);

INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'EN', 'Farm Register home screen: a to-do list with upcoming deadlines, low stock and expected births, a search by work number or ear tag, and buttons to register an animal or record an event.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/1-herd.png';
INSERT INTO `PROJECT_IMAGE_I18N` (`PROJECT_IMAGE_ID`, `LANGUAGE`, `ALT`)
SELECT `ID`, 'FR', 'Écran d''accueil de Farm Register : une liste de tâches avec les échéances à venir, les stocks bas et les naissances attendues, une recherche par numéro de travail ou boucle, et des boutons pour enregistrer un animal ou saisir un événement.'
FROM `PROJECT_IMAGE` WHERE `PROJECT_ID` = 'farm-register' AND `IMAGE_URI` = '/images/farm-register/1-herd.png';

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

COMMIT;
