"""Ukázkový informační systém „Školní knihovna“ – Flask + SQLite.

Spuštění:
    python init_db.py     (jen poprvé nebo po změně schema.sql / data.sql)
    python app.py         → otevřít http://127.0.0.1:5000
"""
import sqlite3
from pathlib import Path

from flask import Flask, abort, render_template, request, redirect, url_for

app = Flask(__name__)
DATABAZE = Path(__file__).parent / "databaze.db"


def get_db():
    """Otevře spojení s databází."""
    db = sqlite3.connect(DATABAZE)
    db.row_factory = sqlite3.Row            # sloupce jménem: radek["nazev"]
    db.execute("PRAGMA foreign_keys = ON")  # bez toho SQLite cizí klíče nehlídá
    return db


# ---------- Seznam: READ všech záznamů ----------
@app.route("/", methods=["GET", "POST"])
def index():
    db = get_db()
    hry = db.execute(
        "SELECT id, nazev, pocet_hracu, zanr, dostupnost FROM hry ORDER BY nazev"
    ).fetchall()
    db.close()
    return render_template("index.html", hry=hry)

@app.route("/nova-hra", methods=["POST"])
def nova_hra():
    if request.method == "POST":
        nazev = request.form.get("nazev")
        pocet_hracu = int(request.form.get("pocet_hracu"))
        zanr = request.form.get("zanr")
        dostupnost = 1 

        db = get_db()
        db.execute(
            "INSERT INTO hry (nazev, pocet_hracu, zanr, dostupnost) VALUES (?, ?, ?, ?)",
            (nazev, pocet_hracu, zanr, dostupnost)
        )
        db.commit()
        db.close()
        return redirect(url_for("index"))  # Přesměrování zpět na hlavní stránku



@app.route("/hraci")
def hraci():
    db = get_db()
    hraci = db.execute(
        "SELECT id, jmeno, prijmeni FROM hraci ORDER BY jmeno"
    ).fetchall()
    db.close()
    return render_template("hraci.html", hraci=hraci)



# ---------- Detail: READ jednoho záznamu podle id v URL ----------
@app.route("/hra/<int:hra_id>")
def hra(hra_id):
    db = get_db()
    hra = db.execute(
        "SELECT * FROM hry WHERE id = ?", (hra_id,)
    ).fetchone()

    if hra is None:
        db.close()
        abort(404)  # hra s tímto id neexistuje

    # JOIN: místo čísla ctenar_id chceme zobrazit jméno čtenáře
    vypujcky = db.execute(
        """
        SELECT v.datum_vypujcky, c.jmeno, c.prijmeni
        FROM vypujcky AS v
        JOIN hraci AS c ON c.id = v.hrac_id
        WHERE v.hra_id = ?
        ORDER BY v.datum_vypujcky DESC
        """,
        (hra_id,),
    ).fetchall()
    db.close()
    return render_template("hra.html", hra=hra, vypujcky=vypujcky)


# ---------- Seznam s JOINem přes tři tabulky ----------
@app.route("/vypujcky")
def vypujcky():
    db = get_db()
    radky = db.execute(
        """
        SELECT v.datum_vypujcky, h.id AS hra_id, h.nazev, c.jmeno, c.prijmeni
        FROM vypujcky AS v
        JOIN hry   AS h ON h.id = v.hra_id
        JOIN hraci AS c ON c.id = v.hrac_id
        ORDER BY v.datum_vypujcky DESC
        """
    ).fetchall()
    db.close()
    return render_template("vypujcky.html", vypujcky=radky)

@app.template_filter("dostupnost")
def format_dostupnost(dostupnost):

    if dostupnost == 1:
        return "Dostupná"
    else:
        return "Nedostupná"

if __name__ == "__main__":
    app.run(debug=True)
