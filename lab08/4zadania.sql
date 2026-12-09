--zad.1

CREATE TABLE zwroty (
    id                  SERIAL PRIMARY KEY,
    klient_id           INTEGER NOT NULL REFERENCES klienci(id),
    data_zgloszenia     DATE NOT NULL DEFAULT CURRENT_DATE,
    status              VARCHAR(20) NOT NULL DEFAULT 'oczekujacy'
                        CHECK (status IN ('oczekujacy', 'zaakceptowany', 'odrzucony', 'zakonczony')),
    powod_ogolny        TEXT
);

CREATE TABLE pozycje_zwrotow (
    zwrot_id                INTEGER NOT NULL REFERENCES zwroty(id) ON DELETE CASCADE,
    pozycja_zamowienia_id   INTEGER NOT NULL REFERENCES pozycje_zamowien(id),
    ilosc_zwracana          INTEGER NOT NULL CHECK (ilosc_zwracana > 0),
    stan_produktu           VARCHAR(30) NOT NULL DEFAULT 'nienaruszony'
                            CHECK (stan_produktu IN ('nienaruszony', 'otwarte_opakowanie', 'uszkodzony')),
    PRIMARY KEY (zwrot_id, pozycja_zamowienia_id)
);

--zad.2

INSERT INTO zwroty (klient_id, data_zgloszenia, status, powod_ogolny) VALUES
    (1, CURRENT_DATE - INTERVAL '10 days', 'zakonczony', 'Odstąpienie od umowy bez podania przyczyny'),
    (2, CURRENT_DATE - INTERVAL '7 days',  'zaakceptowany', 'Reklamacja – produkt nie włącza się'),
    (1, CURRENT_DATE - INTERVAL '5 days',  'oczekujacy', 'Towar niezgodny z opisem na stronie'),
    (3, CURRENT_DATE - INTERVAL '3 days',  'odrzucony', 'Uszkodzenie mechaniczne'),
    (4, CURRENT_DATE - INTERVAL '1 day',   'oczekujacy', NULL),
    (5, CURRENT_DATE,                      'oczekujacy', 'Zły rozmiar');

INSERT INTO pozycje_zwrotow (zwrot_id, pozycja_zamowienia_id, ilosc_zwracana, stan_produktu) VALUES
    (1, 1, 1, 'nienaruszony'),
    (1, 2, 1, 'otwarte_opakowanie'),
    (2, 3, 1, 'uszkodzony'),
    (3, 4, 2, 'nienaruszony'),
    (3, 5, 1, 'nienaruszony'),
    (4, 1, 1, 'uszkodzony'),
    (5, 6, 1, 'otwarte_opakowanie');

--zad.3

INSERT INTO pozycje_zwrotow (zwrot_id, pozycja_zamowienia_id, ilosc_zwracana, stan_produktu)
VALUES (100, 1, 1, 'nienaruszony');

--ERROR:  insert or update on table "pozycje_zwrotow" violates foreign key constraint "pozycje_zwrotow_zwrot_id_fkey"
--Key (zwrot_id)=(100) is not present in table "zwroty". 
--SQL state: 23503
--Detail: Key (zwrot_id)=(100) is not present in table "zwroty".


--zad.4

SELECT 
    z.id AS nr_zgloszenia,
    k.imie || ' ' || k.nazwisko AS klient,
    z.data_zgloszenia,
    z.status,
    p.nazwa AS zwracany_produkt,
    pz.ilosc_zwracana,
    pz.stan_produktu,
    z.powod_ogolny
FROM pozycje_zwrotow pz
JOIN zwroty z ON z.id = pz.zwrot_id
JOIN klienci k ON k.id = z.klient_id
JOIN pozycje_zamowien poz ON poz.id = pz.pozycja_zamowienia_id
JOIN produkty p ON p.id = poz.produkt_id
ORDER BY z.id;

--Wynik zapytania w pliku zad4_screen.png
