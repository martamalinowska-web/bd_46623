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
	kategoria_id	INTEGER REFERENCES kategorie_norm(id)
);


CREATE TABLE sprzedaz_norm (
	id		SERIAL PRIMARY KEY,
	klient_id	INTEGER REFERENCES klienci_norm(id),
	produkt_id	INTEGER REFERENCES produkty_norm(id),
	data		DATE,
	ilosc		INTEGER
);

INSERT INTO klienci_norm (imie, nazwisko, miasto, email)
SELECT DISTINCT klient_imie, klient_nazwisko, klient_miasto, klient_email
FROM sprzedaz_flat;

INSERT INTO kategorie_norm (nazwa)
SELECT DISTINCT produkt_kategoria
FROM sprzedaz_flat;

INSERT INTO produkty_norm (nazwa, cena, kategoria_id)
SELECT DISTINCT s.produkt_nazwa, s.produkt_cena, kat.id
FROM sprzedaz_flat s
JOIN kategorie_norm kat ON s.produkt_kategoria = kat.nazwa;

INSERT INTO sprzedaz_norm (klient_id, produkt_id, data, ilosc)
SELECT k.id, p.id, s.data_sprzedazy, s.ilosc
FROM sprzedaz_flat s
JOIN klienci_norm k ON s.klient_email = k.email
JOIN produkty_norm p ON s.produkt_nazwa = p.nazwa;

SELECT COUNT(*) FROM sprzedaz_norm;

--Rozbicie zdenormalizowanej tabeli sprzedaz_flat na cztery osobne tabele
--eliminuje powtarzanie się danych (nadmiarowość) i eliminuje problemy
--związane z:
--1. Zmianą danych np klienta czy ceny (nie trzeba zamieniać danych w każdym zamówieniu)
--2. Dodawaniem nowego klienta, produktu itd. (można dodać nowego klienta który jeszcze nic nie kupił
-- we wcześniejszej formie nowy klient pojawiał się w tabeli dopiero po dokonaniu jakiegoś zakupu)
--3. Usuwaniem historii zakupów (usunięcie historii nie usuwa samych klientów czy produktów)
