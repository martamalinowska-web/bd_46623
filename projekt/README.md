# System Dziekanatu – Ewidencja Studentów, Wykładowców, Przedmiotów i Ocen

## Opis projektu
Aplikacja desktopowa służąca do zarządzania dydaktyką na uczelni wyższej. System umożliwia ewidencję studentów, prowadzących, kierunków studiów oraz przypisanych do nich przedmiotów, a także wystawianie i przeglądanie ocen końcowych wraz ze statystykami.

## Wykorzystane technologie
* **Baza danych:** PostgreSQL (uruchamiana w Dockerze)
* **Aplikacja:** Java Swing + JDBC

## Struktura bazy danych (zarys)
* `kierunki` – słownik kierunków studiów (relacja 1:N z przedmiotami)
* `prof` – wykładowcy prowadzący zajęcia (relacja 1:N z przedmiotami)
* `przedmioty` – baza przedmiotów przypisanych do kierunków i prowadzących (relacja N:M ze studentami poprzez tabelę `oceny`)
* `studenci` – rejestr studentów z numerem indeksu i informacją o stypendium (relacja N:M z przedmiotami poprzez tabelę `oceny`)
* `oceny` – tabela łącząca realizująca relację N:M między studentami a przedmiotami, przechowująca wystawione stopnie

## Instrukcja uruchomienia
*(Do uzupełnienia w kolejnych etapach projektu)*

## Diagram ERD
*(Do uzupełnienia po wygenerowaniu finalnego diagramu w dbdiagram.io)*