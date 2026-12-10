# Studentai (v3.0)

C++20 konsolinė programa studentų duomenų apdorojimui, konteinerių ir skirstymo strategijų spartos analizei bei `Zmogus` ir `studentas` klasių funkcionalumo demonstracijai.

## Diegimas ir paleidimas

Programa platinama per diegimo paketą (`setup.exe`, sugeneruotą naudojant `diegimas.iss` skriptą):

* **Diegimo vieta:** 64 bitų sistemoje diegiama į `C:\Program Files\VU\Emilija-Litvinavičiūtė`
* **Nuorodos:** diegimo metu sukuriamos nuorodos į `studentai.exe` Start meniu (`VU\Emilija-Litvinavičiūtė\Studentai`) ir darbalaukyje (`Studentai`, jei pasirinkta atitinkama užduotis)
* **Administravimo teisės:** diegimui naudojama `PrivilegesRequired=admin`, o paleidžiamam failui `{app}\studentai.exe` registre (`AppCompatFlags\Layers`) priskiriama reikšmė `~ RUNASADMIN`
* **Darbinis aplankas:** nuorodose nurodytas darbinis aplankas `C:\StudentaiDuomenys`

## Programos režimai

Paleidus `studentai.exe`, pasirenkamas vienas iš trijų darbo režimų:

1. **Spartos analizė** — pasirenkamas konteineris (`std::vector<studentas>` arba `std::list<studentas>`) ir skirstymo strategija (1, 2 arba 3) studentams dalinti į „vargšiukus“ (`galutinis_vid < 5.0`) ir „kietiakius“ (`galutinis_vid >= 5.0`), testuojant su įvairiais įrašų kiekiais
2. **Įprastas darbas** — studentų duomenis galima nuskaityti iš failo, sugeneruoti naują failą arba įvesti rankiniu būdu per konsolę (`std::cin`), pasirinkti rūšiavimo kriterijų (vardas, pavardė, galutinis balas pagal vidurkį arba medianą) ir išvesti rezultatus
3. **Klasės demonstracija** — demonstruojamas abstrakčios klasės `Zmogus` paveldėjimas, `studentas` konstruktoriai, kopijavimo konstruktorius, priskyrimo operatorius (`operator=`), `==` / `!=` palyginimo operatoriai bei įvesties/išvesties srautų operatoriai (`>>`, `<<`)

## Failų formatai ir skaičiavimai

* **Įvesties failai:** pirma eilutė yra antraštė (`Vardas`, `Pavarde`, namų darbų stulpeliai `ND1..NDk`, `Egz.`), o tolimesnėse eilutėse pateikiami vardas, pavardė, namų darbų pažymiai (`1–10`) ir paskutinis skaičius kaip egzamino pažymys (`1–10`)
* **Galutinis balas:** jei namų darbų pažymių nėra, skaičiuojama `0.6 * egz`, o jei yra — `0.4 * f(nd) + 0.6 * egz`, kur `f` yra vidurkis arba mediana
* **Išvesties failai:** rezultatuose pateikiami stulpeliai `Vardas`, `Pavarde`, `Galutinis (vid.)` ir `Galutinis (med.)`, suformatuoti dviem skaitmenimis po kablelio

## Kompiliavimas iš kodo

Projektas sukonfigūruotas C++20 standartui per `CMakeLists.txt` (`cmake_minimum_required(VERSION 3.16)`, vykdomasis failas `studentai` iš `main.cpp`, `studentas.cpp` ir `pagalbine.cpp`). Kompiliuojant iš naujo, antraščių ir šaltinio failų pavadinimai (`studentas.h`, `studentas.cpp`, `pagalbine.h`, `pagalbine.cpp`) turi atitikti `#include` nuorodas.
