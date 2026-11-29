INSERT INTO areas (id, name) VALUES
(1, 'Land der Riesen'),
(2, 'Amon'),
(3, 'Tairam'),
(4, 'Akadam');

INSERT INTO languages (id, name, description) VALUES
(1, 'Thyri', 'Reisesprache der Satyre'),
(2, 'Amonal', 'Sprache der Felida von Amon'),
(3, 'Thalorai', 'Hochsprache der Satyre'),
(4, 'Wulnari', 'Sprache der Wolfire im Land der Riesen'),
(5, 'Meral', 'Sprache der Menschen'),
(6, 'Rosella', 'Sprache der Menschen von Köngireich Rosella'),
(7, 'Pachatal', 'Sprache der Adrisya im Lan der Riesen');

INSERT INTO scripts (id, name, description) VALUES
(1, 'Thyri-Ikonografie', 'Zeichenschrift der Satyre'),
(2, 'Amonale-Linien', 'Krallenschrift der Felida (~Keilschrift)'),
(3, 'Pachatal-Knoten', 'Knotenschrift der Adrisya'),
(4, 'Ilargia', 'Buchstabenschrift der Menschen von Akadam'),
(5, 'Malereien', NULL);

INSERT INTO language_scripts (language_id, script_id) VALUES
(1, 1), -- Thyri / Thyri-Ikonografie
(2, 2), -- Amonal / Amonale-Linien
(3, 1), -- Thalorai / Thyri-Ikonografie
(4, 1), -- Wulnari / Thyri-Ikonografie
(4, 5), -- Wulnari / Malereien
(7, 3), -- Pachatal / Pachatal-Knoten
(5, 4), -- Meral / Ilargia
(6, 4); -- Rosella / Ilargia

INSERT INTO language_areas (language_id, area_id, important) VALUES
-- LdR
(1, 1, TRUE), -- Thyri / Land der Riesen
(2, 1, TRUE), -- Amonal / Land der Riesen
(3, 1, FALSE), -- Thalorai / Land der Riesen
(4, 1, FALSE), -- Wulnari / Land der Riesen
(7, 1, FALSE), -- Pachatal / Land der Riesen
-- Amon
(2, 2, TRUE), -- Amonal / Land der Riesen
(1, 2, FALSE), -- Thyri / Land der Riesen
(3, 2, FALSE), -- Thalorai / Land der Riesen
(4, 2, FALSE), -- Wulnari / Land der Riesen
(7, 2, FALSE), -- Pachatal / Land der Riesen
-- Akadam
(5, 4, TRUE), -- Meral / Akadam
(6, 4, TRUE); -- Rosella / Akadam

INSERT INTO script_areas (script_id, area_id, important) VALUES
-- LdR
(1, 1, TRUE), -- Thyri-Ikonografie / Land der Riesen
(2, 1, TRUE), -- Amonale-Linien / Land der Riesen
(3, 1, FALSE), -- Pachatal-Knoten / Land der Riesen
-- Amon
(2, 2, TRUE), -- Amonale-Linien / Amon
-- Tairam
-- Akadam
(4, 4, TRUE); -- Ilargia / Akadam
