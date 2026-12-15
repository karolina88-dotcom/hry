-- Struktura databáze ukázkového IS „Školní knihovna“.

DROP TABLE IF EXISTS vypujcky;
DROP TABLE IF EXISTS hraci;
DROP TABLE IF EXISTS hry;

CREATE TABLE hry (
    id          INTEGER PRIMARY KEY,
    nazev       TEXT    NOT NULL CHECK (length(trim(nazev)) > 0),
    pocet_hracu INTEGER NOT NULL,
    zanr        TEXT,
    dostupnost   INTEGER NOT NULL DEFAULT 1 CHECK (dostupnost IN (0, 1))
);

CREATE TABLE hraci (
    id INTEGER PRIMARY KEY,
    hra_id INTEGER REFERENCES hry(id),
    jmeno TEXT NOT NULL,
    prijmeni TEXT NOT NULL
);

CREATE TABLE vypujcky (
    id             INTEGER PRIMARY KEY,
    hra_id       INTEGER NOT NULL REFERENCES hry(id)   ON DELETE RESTRICT,
    hrac_id      INTEGER NOT NULL REFERENCES hraci(id) ON DELETE CASCADE,
    datum_vypujcky TEXT    NOT NULL DEFAULT (date('now'))
);
