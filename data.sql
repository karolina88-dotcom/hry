-- Testovací data

INSERT INTO hry (id, nazev, pocet_hracu, zanr, dostupnost) VALUES
    (1, 'Člověče nezlob se', 4, 'desková hra', 1),
    (2, 'Z pohádky do pohádky', 5, 'desková hra', 0),
    (3, 'UNO', 10, 'karetní hra', 0),
    (4, 'Prší', 5, 'karetní hra', 1),
    (5, 'Mariáš', 4, 'karetní hra', 0),
    (6, 'Dostihy a sázky', 6, 'desková hra', 1),
    (7, 'Osadníci z Katanu', 4, 'strategická hra', 1),
    (8, 'Bang!', 7, 'karetní hra', 0),
    (9, 'Carcassonne', 5, 'desková hra', 1),
    (10, 'Krycí jména', 8, 'párty hra', 1);

INSERT INTO hraci (id, hra_id, jmeno, prijmeni) VALUES
    (1, NULL, 'Anežka', 'Novotná'),
    (2, 3, 'Adam', 'Novák'),
    (3, NULL, 'Anděla', 'Nová'),
    (4, 2, 'Bára', 'Svobodová'),
    (5, NULL, 'Cyril', 'Dvořák'),
    (6, 5, 'Dita', 'Horáková'),
    (7, 8, 'Eva', 'Marková'),
    (8, NULL, 'Filip', 'Kučera');

INSERT INTO vypujcky (id, hra_id, hrac_id, datum_vypujcky) VALUES
    (1, 3, 2, '2026-09-05'),
    (2, 6, 4, '2026-09-07'),
    (3, 9, 1, '2026-09-10'),
    (4, 1, 3, '2026-09-12'),
    (5, 4, 5, '2026-09-15'),
    (6, 2, 4, '2026-09-18'),
    (7, 8, 7, '2026-09-20'),
    (8, 10, 8, '2026-09-24'),
    (9, 5, 6, '2026-10-01'),
    (10, 7, 1, '2026-10-03'),
    (11, 1, 2, '2026-10-06'),
    (12, 8, 7, '2026-10-09');