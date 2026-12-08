CREATE TABLE prof (
    id		SERIAL PRIMARY KEY,
    imie        VARCHAR(50) NOT NULL,
    nazwisko    VARCHAR(50) NOT NULL
);

CREATE TABLE kierunki(
    id			SERIAL PRIMARY KEY,
    nazwa		VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE przedmioty (
    id			SERIAL PRIMARY KEY,
    kierunek_id 	INTEGER NOT NULL REFERENCES kierunki(id),
    nazwa		VARCHAR(150) NOT NULL,
    prof_id		INTEGER NOT NULL REFERENCES prof(id),
    kod_classroom	VARCHAR(10) NOT NULL UNIQUE,
    ilosc_godzin	INTEGER NOT NULL CHECK (ilosc_godzin > 0)
);

CREATE TABLE studenci (
    id			SERIAL PRIMARY KEY,
    imie		VARCHAR(50) NOT NULL,
    nazwisko		VARCHAR(50) NOT NULL,
    nr_indeksu		INTEGER NOT NULL UNIQUE CHECK (nr_indeksu > 0),
    data_urodzenia	DATE NOT NULL CHECK (data_urodzenia < CURRENT_DATE),
    czy_stypendium	BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE oceny (
    student_id		INTEGER NOT NULL REFERENCES studenci(id) ON DELETE CASCADE,
    przedmiot_id	INTEGER NOT NULL REFERENCES przedmioty(id) ON DELETE CASCADE,
    ocena       	 NUMERIC(2,1) NOT NULL CHECK (ocena IN (2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0)),
    PRIMARY KEY (student_id, przedmiot_id)
);