--zad.1

UPDATE produkty
SET ilosc_magazyn = ilosc_magazyn + 50
WHERE kategoria_id = 3;

--UPDATE 6
--Query returned successfully in 100 msec.

--zad.2

DELETE FROM pozycje_zamowien
WHERE ilosc = 1 
AND zamowienie_id IN (
	SELECT id FROM zamowienia
	WHERE data_zamowienia < CURRENT_DATE - INTERVAL '180 days'
);

--DELETE 178
--Query returned successfully in 118 msec.

--zad.3

BEGIN;

INSERT INTO zamowienia (klient_id, pracownik_id)
VALUES (1, 2);
INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id, ilosc, cena_jednostkowa)
VALUES (currval('zamowienia_id_seq'),1,4,(SELECT cena FROM produkty WHERE id = 1));
UPDATE produkty
SET ilosc_magazyn = ilosc_magazyn - 4
WHERE id = 1;
INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id, ilosc, cena_jednostkowa)
VALUES (currval('zamowienia_id_seq'),5,2,(SELECT cena FROM produkty WHERE id = 5));
UPDATE produkty
SET ilosc_magazyn = ilosc_magazyn - 2
WHERE id = 5;

COMMIT;

--UPDATE 1
--Query returned successfully in 100 msec.

--zad.4

SELECT klient_id 
FROM zamowienia 
LIMIT 1;

DELETE FROM klienci
WHERE id = (SELECT klient_id FROM zamowienia LIMIT 1);

--ERROR:  update or delete on table "klienci" violates foreign key constraint "zamowienia_klient_id_fkey" on table "zamowienia"
--Key (id)=(83) is still referenced from table "zamowienia". 
--SQL state: 23503
--Detail: Key (id)=(83) is still referenced from table "zamowienia".

--Baza odrzuciła polecenie, ponieważ więzy klucza obcego (FOREIGN KEY) chronią przed usunięciem klienta,
--który posiada powiązane rekordy w tabeli zamowienia.

--zad.5

CREATE TABLE klienci_norm (
	id		SERIAL PRIMARY KEY,
	imie		VARCHAR (50),
	nazwisko	VARCHAR (50),
	miasto		VARCHAR (100),
	email		VARCHAR (150) UNIQUE
);

CREATE TABLE kategorie_norm (
	id		SERIAL PRIMARY KEY,
	nazwa		VARCHAR (100) UNIQUE
);

CREATE TABLE produkty_norm (
	id		SERIAL PRIMARY KEY,
	nazwa		VARCHAR (150) UNIQUE,
	cena		NUMERIC (10,2),
	kategoria_id	INTEGER REFERENCES kategorie_norm(id) ON DELETE SET NULL 
);


CREATE TABLE sprzedaz_norm (
	id		SERIAL PRIMARY KEY,
	klient_id	INTEGER REFERENCES klienci_norm(id) ON DELETE CASCADE,
	produkt_id	INTEGER REFERENCES produkty_norm(id) ON DELETE NO ACTION,
	data		DATE,
	ilosc		INTEGER
);

INSERT INTO klienci_norm (imie, nazwisko, miasto, email) VALUES ('Jan', 'Kowalski', 'Warszawa', 'jankowalski.pl');
INSERT INTO klienci_norm (imie, nazwisko, miasto, email) VALUES ('Maria', 'Kamińska', 'Warszawa', 'kam_maria.pl');

INSERT INTO kategorie_norm (nazwa) VALUES ('Elektronika');
INSERT INTO kategorie_norm (nazwa) VALUES ('Wyprzedaż');

INSERT INTO produkty_norm (nazwa, cena, kategoria_id) VALUES ('Laptop', 3500.00, 1);
INSERT INTO produkty_norm (nazwa, cena, kategoria_id) VALUES ('Klawiatura', 500.00, 1);
INSERT INTO produkty_norm (nazwa, cena, kategoria_id) VALUES ('Laptop outlet', 1199.99, 2);
INSERT INTO produkty_norm (nazwa, cena, kategoria_id) VALUES ('Mysz', 49.99, 2);

INSERT INTO sprzedaz_norm (klient_id, produkt_id, data, ilosc) VALUES (1, 1, CURRENT_DATE, 1);
INSERT INTO sprzedaz_norm (klient_id, produkt_id, data, ilosc) VALUES (1, 4, CURRENT_DATE, 2);
INSERT INTO sprzedaz_norm (klient_id, produkt_id, data, ilosc) VALUES (2, 2, CURRENT_DATE, 1);
INSERT INTO sprzedaz_norm (klient_id, produkt_id, data, ilosc) VALUES (2, 3, CURRENT_DATE, 1);

--usuwamy kat. Wyprzedaż
DELETE FROM kategorie_norm WHERE id = 2;
--DELETE 1

SELECT * FROM produkty_norm;
--Laptop outlet i Mysz zostały, ale mają kategoria_id = NULL

-- usuwamy klienta Jan
DELETE FROM klienci_norm WHERE id = 1;
--DELETE 1

SELECT * FROM sprzedaz_norm;
-- zamówienia Jana zostają usunięte automatycznie przez CASCADE

--usuwamy produkt Laptop outle
DELETE FROM produkty_norm WHERE id = 3;

--ERROR:  update or delete on table "produkty_norm" violates foreign key constraint "sprzedaz_norm_produkt_id_fkey" on table "sprzedaz_norm"
--Key (id)=(3) is still referenced from table "sprzedaz_norm". 
--SQL state: 23503
--Detail: Key (id)=(3) is still referenced from table "sprzedaz_norm".

SELECT * FROM produkty_norm;
SELECT * FROM sprzedaz_norm;
--zarówno produkt jak i jego sprzedaże zostają ze względu na zakup nr. 4

--zad.6

UPDATE zamowienia
SET status = 'w realizacji'
WHERE status = 'nowe'
AND data_zamowienia < CURRENT_DATE - INTERVAL '7 days';

--UPDATE 175
--Query returned successfully in 114 msec.

--zad.7

DELETE FROM pozycje_zamowien
WHERE produkt_id IN (
	SELECT id FROM produkty
	WHERE ilosc_magazyn < 5
);

--DELETE 34
--Query returned successfully in 93 msec.

--Moim zdaniem nie jest to bezpieczne działanie, ponieważ usuwa dane z historii
--na podstawie chwilowego braku towaru w magazynie co fałszuje raporty finansowe.

--zad.8

SELECT COUNT(*) FROM zamowienia;

BEGIN;
INSERT INTO zamowienia (klient_id, pracownik_id)
VALUES (1,2);
INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id, ilosc, cena_jednostkowa)
VALUES (currval('zamowienia_id_seq'), 1, 1, (SELECT cena FROM produkty WHERE id =1));
COMMIT;

--Liczba zamówień wzrosła o 1

BEGIN;
INSERT INTO zamowienia (klient_id, pracownik_id)
VALUES (1,2);
INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id, ilosc, cena_jednostkowa)
VALUES (currval('zamowienia_id_seq'), 999999, 1, 100.00);

ROLLBACK;

--Liczba zamówień pozostała bez zmian

--ERROR:  insert or update on table "pozycje_zamowien" violates foreign key constraint "pozycje_zamowien_produkt_id_fkey"
--Key (produkt_id)=(999999) is not present in table "produkty". 
--SQL state: 23503
--Detail: Key (produkt_id)=(999999) is not present in table "produkty".


-- OBSERWACJE:
-- Transakcje (BEGIN...COMMIT/ROLLBACK) zapewniają niepodzielność operacji – w przypadku błędu klucza obcego podczas dodawania pozycji zamówienia wycofywany jest również sam nagłówek zamówienia, dzięki czemu w bazie nie zostają niekompletne rekordy tak jak w przykładzie b w zad 8.
-- Więzy integralności referencyjnej (FOREIGN KEY) skutecznie chronią spójność danych przed przypadkowym usunięciem rekordów nadrzędnych (np. klienta z zamówieniami) lub pozwalają zautomatyzować reakcję bazy za pomocą reguł ON DELETE CASCADE oraz ON DELETE SET NULL.
