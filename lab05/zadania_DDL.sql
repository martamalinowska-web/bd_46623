--p.1
CREATE TABLE recenzje(
	id		SERIAL PRIMARY KEY,
	produkt_id	INTEGER REFERENCES produkty(id),
	klient_id	INTEGER REFERENCES klienci(id),
	ocena		INTEGER NOT NULL,
	tresc_recenzji	VARCHAR(1500)
);

--p.2
ALTER TABLE recenzje 
ADD CONSTRAINT ocena_zakres 
CHECK (ocena BETWEEN 1 AND 5);

--p.3
ALTER TABLE recenzje 
ADD CONSTRAINT unikalna_recenzja 
UNIQUE (produkt_id, klient_id);

--p.4
ALTER TABLE recenzje 
ADD COLUMN data_recenzji DATE DEFAULT CURRENT_DATE;

ALTER TABLE recenzje 
ALTER COLUMN tresc_recenzji TYPE TEXT;

ALTER TABLE recenzje 
RENAME COLUMN data_recenzji TO data;

--p.5
INSERT INTO recenzje(produkt_id, klient_id, ocena, tresc_recenzji) VALUES
	(20, 1, 5, 'Super');

INSERT INTO recenzje(produkt_id, klient_id, ocena, tresc_recenzji) VALUES
	(20, 1, 0, 'Mniej niż 1');

--ERROR:  new row for relation "recenzje" violates check constraint "ocena_zakres"
--Failing row contains (2, 20, 1, 0, Mniej niż 1, 2026-12-08). 
--SQL state: 23514
--Detail: Failing row contains (2, 20, 1, 0, Mniej niż 1, 2026-12-08).

INSERT INTO recenzje(produkt_id, klient_id, ocena, tresc_recenzji) VALUES
	(20, 1, 2, 'Zmieniam - Jednak słabe');

--ERROR:  duplicate key value violates unique constraint "unikalna_recenzja"
--Key (produkt_id, klient_id)=(20, 1) already exists. 
--SQL state: 23505
--Detail: Key (produkt_id, klient_id)=(20, 1) already exists.