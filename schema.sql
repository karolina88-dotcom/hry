-- Struktura databáze ukázkového IS „Školní knihovna“.

DROP TABLE IF EXISTS vypujcky;
DROP TABLE IF EXISTS ctenari;
DROP TABLE IF EXISTS knihy;

CREATE TABLE knihy (
    id          INTEGER PRIMARY KEY,
    nazev       TEXT    NOT NULL CHECK (length(trim(nazev)) > 0),
    autor       TEXT    NOT NULL CHECK (length(trim(autor)) > 0),
    rok         INTEGER CHECK (rok BETWEEN 1400 AND 2100),
    zanr        TEXT,
    pocet_stran INTEGER CHECK (pocet_stran > 0),
    dostupna    INTEGER NOT NULL DEFAULT 1 CHECK (dostupna IN (0, 1))
);

CREATE TABLE ctenari (
    id    INTEGER PRIMARY KEY,
    jmeno TEXT NOT NULL CHECK (length(trim(jmeno)) > 0),
    trida TEXT
);

CREATE TABLE vypujcky (
    id             INTEGER PRIMARY KEY,
    kniha_id       INTEGER NOT NULL REFERENCES knihy(id)   ON DELETE RESTRICT,
    ctenar_id      INTEGER NOT NULL REFERENCES ctenari(id) ON DELETE CASCADE,
    datum_vypujcky TEXT    NOT NULL DEFAULT (date('now'))
);
