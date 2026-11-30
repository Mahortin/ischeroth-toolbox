INSERT INTO areas (id, name) VALUES
(1, 'Land der Riesen'),
(2, 'Amon'),
(3, 'Tairam'),
(4, 'Akadam'),
(5, 'Echseninseln'),
(6, 'Tsuinsuta'),
(7, 'Zerschmetterte'),
(8, 'diverse');

INSERT INTO languages (id, name, description) VALUES
-- Allgemein
(1, 'Drakkarum', 'Sprache der Drachen'),
(2, 'Koßra', 'Sprache der Echsenwesen'),
(3, 'Kramadûm', 'Alte Sprache der Zwerge'),
(4, 'Lorenya', 'Sprache der Elfen'),
(5, 'Rahadûm', 'Sprache der Zwerge'),
(6, 'Tsakka''aira', 'Niederes Drachisch'),
(7, 'Xal''kaira', 'Alte Sprache der Echsenwesen'),
-- Land der Riesen
(8, 'Jagrath', 'Sprache der Pyanthar'),
(9, 'Kawirikwa', 'Sprache der nomadischen Patar des Land der Riesen'),
(10, 'Krakra', 'Sprache der Corvior'),
(11, 'Lacquesh', 'Sprache der Lorel der Westküste des Land der Riesen'),
(12, 'Oreale', 'Sprache der Lorel der Ostküste des Land der Riesen'),
(13, 'Pachatal', 'Sprache der Adrisya im Land der Riesen'),
(14, 'Simtala', 'Sprache der Singha'),
(15, 'Tchurukwa', 'Sprache der ansässigeren Patar des Land der Riesen'),
(16, 'Thalorai', 'Hochsprache der Satyre'),
(17, 'Thyri', 'Reisesprache der Satyre'),
(18, 'Tlapanji', 'Sprache der Baghira'),
(19, 'Ursvard', 'Sprache der Ursid'),
(20, 'Wulnari', 'Sprache der Wolfire'),
(21, 'Xaltl', 'Sprache der Charaki des Land der Riesen'),
-- Amon
(22, 'Amonal', 'Sprache der Felida von Amon'),
(23, 'Hara-Hara', 'Sprache der Harakhaya'),
(24, 'Kachuckwa', 'Sprache der Patar auf Amon'),
-- Tairam
(25, 'Beyla', 'Sprache der Beylira'),
(26, 'Drakisch', 'Sprache der Drakischen Inseln'),
(27, 'Gorn', 'Gemeine Sprache des Sonnenreichs'),
(28, 'Hansisch', 'Sprache der Menschen Tairams'),
(29, 'Jubnag', 'Sprache der Goblins'),
(30, 'Ogorin', 'Hochsprache der Sonnenreichs'),
(31, 'Tha''Igal', 'Hochsprache der Orks'),
(32, 'Thak', 'Sprache der Orks'),
(33, 'Tyrven', 'Sprache der Tyrvar'),
-- Akadam
(34, 'Meral', 'Sprache der Menschen'),
(35, 'Rosella', 'Sprache der Menschen von Köngireich Rosella'),
-- Echseninseln
-- Tsuinsuta
(36, 'Nezugo', 'Sprache der Nezumi'),
(37, 'Yorn', 'Sprache des Jadereichs'),
-- Zerschmetterte Land
(38, 'Nalakschuv', 'Sprache des Seekönigreichs Larantha'),
(39, 'Naxchuv', 'Sprache der Charaki der zerschmetternden Inseln (Larantha)'),
-- diverse
(40, 'Atamon', 'Sprache der meisten Stämme bei Drelak-Naelor');

-- Store each pair with the smaller language ID first. Age labels describe the second language.
INSERT INTO language_relations (language_id, related_language_id, relation_type) VALUES
(1, 6, 'distant'), -- Drakkarum and Tsakka''aira are distantly related.
(1, 26, 'distant'), -- Drakkarum and Drakisch are distantly related.
(2, 7, 'old'), -- Koßra is younger than Xal'kaira.
(3, 5, 'young'), -- Rahadûm is younger than Kramadûm.
(5, 34, 'distant'), -- Rahadûm and Meral are distantly related.
(5, 35, 'distant'), -- Rahadûm and Rosella are distantly related.
(6, 7, 'distant'), -- Xal'kaira and Tsakka'aira are distantly related.
(9, 15, 'close'), -- Kawirikwa and Tchurukwa are closely related.
(9, 24, 'close'), -- Kawirikwa and Kachuckwa are closely related.
(11, 12, 'close'), -- Lacquesh and Oreale are closely related.
(11, 38, 'distant'), -- Lacquesh and Nalakschuv are distantly related.
(15, 24, 'close'), -- Tchurukwa and Kachuckwa are closely related.
(16, 17, 'young'), -- Thalorai (16) is older than Thyri (17).
(21, 39, 'distant'), -- Xaltl and Naxchuv are distantly related.
(25, 28, 'close'), -- Beyla and Hansisch are closely related.
(25, 33, 'distant'), -- Beyla and Tyrven are distantly related.
(26, 30, 'distant'), -- Drakisch and Ogorin are distantly related.
(27, 30, 'old'), -- Gorn (27) is younger than Ogorin (30).
(28, 33, 'distant'), -- Hansisch and Tyrven are distantly related.
(29, 32, 'close'), -- Thak and Jubnag are closely related.
(31, 32, 'young'), -- Thak (32) is younger than Tha'Igal (31).
(34, 35, 'close'), -- Meral and Rosella are closely related.
(38, 39, 'close'); -- Nalakschuv and Naxchuv are closely related.

INSERT INTO scripts (id, name, description) VALUES
-- allgemein
(1, 'Echsische Zeichen', 'Schrift der Echsenkulturen'),
(2, 'Erenya', 'Schrift der Elfen'),
(3, 'Seerunen', 'Runenschrift der Seevölker (Runen, Spiral-/Kreisförmig mit Punkten)'),
(4, 'Zwergenrunen', 'Runenschrift (~Furthark)'),
-- Land der Riesen
(5, 'Thyri-Ikonografie', 'Zeichenschrift der Satyre'),
(6, 'Pachatal-Knoten', 'Knotenschrift der Adrisya'),
-- Amon
(7, 'Amonale-Linien', 'Krallenschrift der Felida (~Keilschrift)'),
-- Tairam
(8, 'Drakkische Lettern', 'Buchstabenschrift Tairams'),
(9, 'Linien der Erleuchtung', 'Ligaturschrift'),
(10, 'Orkglyphen', 'Schrift der Orks und Goblins'),
-- Akadam
(11, 'Ilargia', 'Buchstabenschrift der Menschen von Akadam'),
-- Echseninseln
-- Tsuinsuta
(12, 'Yorsho', 'Zeichenschrift des Jadereichs');
-- Zerschmetterte Lande
-- divers

INSERT INTO language_scripts (language_id, script_id) VALUES
-- allgemein
(2, 1), -- Koßra / Echsische Zeichen
(6, 1), -- Tsakka''aira / Echsische Zeichen
(7, 1), -- Xal''kaira / Echsische Zeichen
(4, 2), -- Lorenya / Erenya
(11, 3), -- Lacquesh / Seerunen
(38, 3), -- Nalakschuv / Seerunen
(3, 4), -- Kramadûm / Zwergenrunen
(5, 4), -- Rahadûm / Zwergenrunen
-- Land der Riesen
(16, 5), -- Thalorai / Thyri-Ikonografie
(17, 5), -- Thyri / Thyri-Ikonografie
(13, 6), -- Pachatal / Pachatal-Knoten
-- Amon
(22, 7), -- Amonal / Amonale-Linien
-- Tairam
(25, 8), -- Beyla / Drakkische Lettern
(26, 8), -- Drakisch / Drakkische Lettern
(28, 8), -- Hansisch / Drakkische Lettern
(27, 9), -- Gorn / Linien der Erleuchtung
(30, 9), -- Ogorin / Linien der Erleuchtung
(29, 10), -- Jubnag / Orkglyphen
(31, 10), -- Tha''Igal / Orkglyphen
(32, 10), -- Thak / Orkglyphen
-- Akadam
(34, 11), -- Meral / Ilargia
(35, 11), -- Rosella / Ilargia
-- Echseninseln
-- Tsuinsuta
(37, 12); -- Yorn / Yorsho
-- Zerschmetterte Lande
-- divers


INSERT INTO language_areas (language_id, area_id, important) VALUES

-- Land der Riesen
(8, 1, FALSE), -- Jagrath / Land der Riesen
(9, 1, FALSE), -- Kawirikwa / Land der Riesen
(10, 1, FALSE), -- Krakra / Land der Riesen
(11, 1, FALSE), -- Lacquesh / Land der Riesen
(12, 1, FALSE), -- Oreale / Land der Riesen
(13, 1, FALSE), -- Pachatal / Land der Riesen
(14, 1, FALSE), -- Simtala / Land der Riesen
(15, 1, FALSE), -- Tchurukwa / Land der Riesen
(16, 1, FALSE), -- Thalorai / Land der Riesen
(17, 1, TRUE), -- Thyri / Land der Riesen
(18, 1, FALSE), -- Tlapanji / Land der Riesen
(19, 1, FALSE), -- Ursvard / Land der Riesen
(20, 1, FALSE), -- Wulnari / Land der Riesen
(21, 1, FALSE), -- Xaltl / Land der Riesen
(22, 1, TRUE), -- Amonal / Land der Riesen
(23, 1, FALSE), -- Hara-Hara / Land der Riesen
-- Amon
(12, 2, FALSE), -- Oreale / Amon
(13, 2, FALSE), -- Pachatal / Amon
(14, 2, FALSE), -- Simtala / Amon
(16, 2, FALSE), -- Thalorai / Amon
(17, 2, FALSE), -- Thyri / Amon
(19, 2, FALSE), -- Ursvard / Amon
(20, 2, FALSE), -- Wulnari / Amon
(21, 2, FALSE), -- Xaltl / Amon
(22, 2, TRUE), -- Amonal / Amon
(23, 2, FALSE), -- Hara-Hara / Amon
(24, 2, FALSE), -- Kachuckwa / Amon
-- Tairam
(5, 3, FALSE), -- Rahadûm / Tairam
(25, 3, FALSE), -- Beyla / Tairam
(26, 3, TRUE), -- Drakisch / Tairam
(27, 3, TRUE), -- Gorn / Tairam
(28, 3, TRUE), -- Hansisch / Tairam
(29, 3, FALSE), -- Jubnag / Tairam
(30, 3, FALSE), -- Ogorin / Tairam
(31, 3, FALSE), -- Tha'Igal / Tairam
(32, 3, TRUE), -- Thak / Tairam
(33, 3, FALSE), -- Tyrven / Tairam
-- Akadam
(3, 4, FALSE), -- Kramadûm / Akadam
(5, 4, FALSE), -- Rahadûm / Akadam
(34, 4, TRUE), -- Meral / Akadam
(35, 4, FALSE), -- Rosella / Akadam
-- Echseninseln
(2, 5, TRUE), -- Koßra / Echseninseln
(7, 5, FALSE), -- Xal'kaira / Echseninseln
(34, 5, FALSE), -- Meral / Echseninseln
(35, 5, FALSE), -- Rosella / Echseninseln
(37, 5, FALSE), -- Yorn / Echseninseln
-- Tsuinsuta
(6, 6, FALSE), -- Tsakka''aira / Tsuinsuta
(36, 6, FALSE), -- Nezugo / Tsuinsuta
(37, 6, TRUE), -- Yorn / Tsuinsuta
-- Zerschmetterte Land
(22, 7, FALSE), -- Amonal / Zerschmetterte Land
(37, 7, TRUE), -- Yorn / Zerschmetterte Land
(38, 7, TRUE), -- Nalakschuv / Zerschmetterte Land
(39, 7, FALSE), -- Naxchuv / Zerschmetterte Land
-- diverse
(40, 8, FALSE); -- Atamon / diverse

INSERT INTO script_areas (script_id, area_id, important) VALUES
-- Land der Riesen
(5, 1, TRUE), -- Thyri-Ikonografie / Land der Riesen
(7, 1, TRUE), -- Amonale-Linien / Land der Riesen
(6, 1, FALSE), -- Pachatal-Knoten / Land der Riesen
-- Amon
(7, 2, TRUE), -- Amonale-Linien / Amon
-- Tairam
(8, 3, TRUE), -- Drakkische Lettern / Tairam
(9, 3, TRUE), -- Linien der Erleuchtung / Tairam
(10, 3, FALSE), -- Orkglyphen / Tairam
(1, 3, FALSE), -- Echsische Zeichen / Tairam
(2, 3, FALSE), -- Erenya / Tairam
(3, 3, FALSE), -- Seerunen / Tairam
(4, 3, FALSE), -- Zwergenrunen / Tairam
-- Akadam
(11, 4, TRUE), -- Ilargia / Akadam
(2, 4, FALSE), -- Erenya / Akadam
(3, 4, FALSE), -- Seerunen / Akadam
(4, 4, FALSE), -- Zwergenrunen / Akadam
-- Echseninseln
(1, 5, TRUE), -- Echsische Zeichen / Echseninseln
(3, 5, FALSE), -- Seerunen / Echseninseln
-- Tsuinsuta
(12, 6, TRUE), -- Yorsho / Tsuinsuta
-- Zerschmetterte Land
(12, 7, TRUE), -- Yorsho / Zerschmetterte Land
(3, 7, TRUE), -- Seerunen / Zerschmetterte Land
(7, 7, FALSE); -- Amonale-Linien / Zerschmetterte Land
-- diverse