# Rozszerzenie bazy danych „Sklep” — tabele zwroty i pozycje_zwrotow

Rozszerzenie dodaje do bazy sklepu obsługę zwrotów i reklamacji za pomocą dwóch nowych tabel: `zwroty` oraz `pozycje_zwrotow`. Zastosowano relację **1:N** między **klientami** a **zwrotami** (jeden klient może złożyć wiele zgłoszeń zwrotu).
Zastosowno także relację wiele do wielu **N:M** między **zwrotami** a **pozycjami zamówień** zrealizowaną przez tabelę łączącą `pozycje_zwrotow`, ponieważ w ramach jednego zgłoszenia klient może zwrócić wiele różnych pozycji z zamówienia, a jedna pozycja zamówienia (np. przy zakupie kilku sztuk) może być zwracana w częściach w ramach osobnych zgłoszeń.

Pole `powod_ogolny` w tabeli `zwroty` pozwala rozróżnić zwykły zwrot od reklamacji

Pole `stan_produktu` w tabeli `pozycje_zwrotow` określa stan każdej zwracanej paczki co jest ważne szczególnie przy rozpatrywaniu reklamacji.

Pole `status` w tabeli `zwroty` pozwala śledzić przebieg zwrotu lub reklamacji.
