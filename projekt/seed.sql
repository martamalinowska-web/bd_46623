INSERT INTO kierunki (nazwa) VALUES
    ('Informatyka'),
    ('Energetyka'),
    ('Zarządzanie'),
    ('Zarządzanie i inżynieria produkcji'),
    ('Finanse, rachunkowość i podatki');

INSERT INTO prof (imie, nazwisko) VALUES
    ('Andrzej', 'Magier'),
    ('Antoni', 'Myśliński'),
    ('Paweł', 'Zieliński'),
    ('Grzegorz', 'Borowski'),
    ('Michał', 'Nowak'),
    ('Anna', 'Kowalczyk'),
    ('Beata', 'Królikowska'),
    ('Dawid', 'Łysoń'),
    ('Michał', 'Gieruń'),
    ('Maria', 'Waściszakowska'),
    ('Zenon', 'Grzybialski'),
    ('Krystian', 'Kubik'),
    ('Adam', 'Wójcik'),
    ('Jakub', 'Kowalski'),
    ('Sabina', 'Lipka'),
    ('Benon', 'Chrzan'),
    ('Romualda', 'Opatek'),
    ('Janusz', 'Trombalski'),
    ('Adrianna', 'Mazurek'),
    ('Krzysztof', 'Łysoń');

INSERT INTO przedmioty (kierunek_id, nazwa, prof_id, kod_classroom, ilosc_godzin) VALUES
    -- Kierunek 1: Informatyka
    (1, 'Podstawy Metod Probabilistycznych', 1, 'io3sem', 45),
    (1, 'Programowanie Obiektowe I', 16, 'bg432a', 45),
    (1, 'Programowanie Obiektowe II', 2, 'po3sem', 45),
    (1, 'Systemy Operacyjne', 4, 'mtp3s', 30),
    (1, 'Sieci Komputerowe', 3, 'infst', 30),
    (1, 'Bazy Danych', 3, 'bdsi3', 30),
    (1, 'Język Angielski', 5, 'abc341', 15),
    -- Kierunek 2: Energetyka
    (2, 'Termodynamika Techniczna', 8, 'en101a', 45),
    (2, 'Elektrotechnika i Elektronika', 9, 'en102b', 45),
    (2, 'Odnawialne Źródła Energii', 11, 'en201c', 30),
    (2, 'Mechanika Płynów', 20, 'en205d', 30),
    -- Kierunek 3: Zarządzanie
    (3, 'Podstawy Zarządzania', 6, 'za101a', 30),
    (3, 'Zarządzanie Zasobami Ludzkimi', 7, 'za104b', 30),
    (3, 'Marketing i Badania Rynku', 10, 'za202c', 30),
    (3, 'Negocjacje w Biznesie', 15, 'za208d', 15),
    -- Kierunek 4: Zarządzanie i inżynieria produkcji
    (4, 'Lean Management', 12, 'zp101a', 30),
    (4, 'Logistyka i Transport', 13, 'zp105b', 30),
    (4, 'Zarządzanie Jakością', 17, 'zp203c', 30),
    -- Kierunek 5: Finanse, rachunkowość i podatki
    (5, 'Mikroekonomia', 14, 'fr101a', 30),
    (5, 'Rachunkowość Finansowa', 18, 'fr109b', 45),
    (5, 'System Podatkowy w Polsce', 19, 'fr204c', 30);

INSERT INTO studenci (imie, nazwisko, nr_indeksu, data_urodzenia, czy_stypendium) VALUES
    ('Maria', 'Miłkowska', 46623, '2004-05-15', TRUE),
    ('Jan', 'Kowalski', 46624, '2003-11-22', FALSE),
    ('Anna', 'Nowak', 46625, '2004-01-10', TRUE),
    ('Piotr', 'Zieliński', 46626, '2002-08-30', FALSE),
    ('Katarzyna', 'Szymańska', 46627, '2003-03-05', TRUE),
    ('Krzysztof', 'Woźniak', 46628, '2004-07-19', FALSE),
    ('Maria', 'Dąbrowska', 46629, '2003-12-12', TRUE),
    ('Tomasz', 'Kamiński', 46630, '2001-04-25', FALSE),
    ('Agnieszka', 'Wójcik', 46631, '2004-09-02', TRUE),
    ('Michał', 'Krawczyk', 46632, '2003-06-14', FALSE),
    ('Rafał', 'Zaraza', 46633, '2006-06-10', TRUE),
    ('Janina', 'Kowalska', 46634, '2005-01-30', FALSE),
    ('Piotr', 'Kapuścik', 46635, '2004-02-08', TRUE),
    ('Jakub', 'Szukała', 46636, '2005-09-17', FALSE),
    ('Lidia', 'Zielińska', 46637, '2005-06-28', TRUE),
    ('Marianna', 'Wnuk', 46638, '2006-07-25', FALSE),
    ('Joanna', 'Kuszpa', 46639, '2006-10-10', TRUE),
    ('Tomasz', 'Lufa', 46640, '2004-03-13', FALSE),
    ('Michał', 'Dąbrowski', 46641, '2005-09-02', TRUE),
    ('Anna', 'Krakowska', 46642, '2005-07-14', FALSE);


INSERT INTO oceny (student_id, przedmiot_id, ocena) VALUES
    (1, 1, 5.0), (1, 3, 4.5), (1, 6, 4.5),
    (2, 2, 3.0), (2, 4, 3.5),
    (3, 1, 4.0), (3, 5, 4.5), (3, 7, 5.0),
    (4, 4, 2.0), (4, 6, 3.0),
    (5, 6, 5.0), (5, 3, 4.5), (5, 7, 5.0),
    (6, 5, 3.5), (6, 2, 4.0),
    (7, 3, 4.5), (7, 7, 4.5), (7, 6, 5.0),
    (8, 4, 3.0), (8, 8, 3.5),
    (9, 8, 4.5), (9, 9, 4.0), (9, 10, 5.0),
    (10, 8, 3.0), (10, 11, 3.5),
    (11, 9, 4.5), (11, 10, 4.0), (11, 11, 4.5),
    (12, 12, 3.5), (12, 13, 4.0),
    (13, 12, 5.0), (13, 14, 4.5), (13, 15, 5.0),
    (14, 13, 3.0), (14, 14, 3.5),
    (15, 16, 4.5), (15, 17, 5.0), (15, 18, 4.5),
    (16, 16, 3.5), (16, 17, 3.0),
    (17, 17, 4.5), (17, 18, 5.0),
    (18, 19, 3.0), (18, 20, 3.5),
    (19, 19, 4.5), (19, 20, 5.0), (19, 21, 4.5),
    (20, 20, 4.0), (20, 21, 3.5);
