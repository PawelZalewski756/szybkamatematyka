# Plan rozwoju - Szybka Matematyka

**Ostatnia aktualizacja:** 18.12.2026
**Zasada:** na stronie głównej, w nawigacji, stopce i sitemapie pokazujemy tylko
to, co realnie działa. Niedokończone funkcje są **ukryte, ale nie usunięte** -
kod i trasy zostają, żeby można je było dokończyć bez odtwarzania pracy.

Ten plik jest źródłem prawdy o tym, co jest ukryte, dlaczego i jak to przywrócić.

**Aktualny audyt całej strony:** [`AUDYT-STRONY-2026-11-24.md`](AUDYT-STRONY-2026-11-24.md)
— luki, wady techniczne i priorytety.
**Audyt bazy zadań (18.12.2026):** 12 847 zadań, 10 179 sprawdzonych (79%).
Wszystkie poprawki (12 odpowiedzi, 69 treści z π, 10 opcji, 7 treści zadań,
45 nowych zadań z cache) są w jednym pliku:
[`zadania-wszystko-2026-12-18.sql`](zadania-wszystko-2026-12-18.sql).
Po jego uruchomieniu zostaje 1 zadanie otwarte źle skonstruowane (`64c58215`),
22 duże potęgi do ręcznej weryfikacji i 2 668 niezweryfikowanych zadań.
Narzędzie audytu: `npm run audit:answers -- --file zadania.json` (albo `--db`).
Backlog techniczny i historia projektu są w [`AI-HANDOFF.md`](../AI-HANDOFF.md),
a propozycje układu strony w [`docs/propozycja-strona-glowna-v2-2026-11-20.md`](propozycja-strona-glowna-v2-2026-11-20.md).

---

## 1. Co jest ukryte (stan na 22.11.2026)

| Funkcja | Gdzie była widoczna | Dlaczego ukryta | Jak przywrócić |
|---|---|---|---|
| **Plan tygodnia** (`/plan-tygodnia`) | sekcja na stronie głównej (`WeekSection`), karta w siatce funkcji, menu „Więcej", stopka, sitemap | MVP nowej funkcji; na stronie głównej pokazywała przykładowe dni i „0 zaległych powtórek", co wyglądało jak atrapa | 1) w `components/home-v2/HomeDashboardV2.tsx` dodaj import i `<WeekSection />`; 2) w `lib/home/feature-map.ts` przywróć kartę `plan-tygodnia`; 3) w `lib/layout/nav-links.ts` i `lib/layout/footer-links.ts` dodaj link; 4) w `components/home-v2/HomeFooterV2.tsx` dodaj link; 5) w `app/sitemap.ts` dodaj trasę; 6) usuń `robots: noindex` z `app/plan-tygodnia/page.tsx` |
| **Ranking na stronie głównej** (sekcja z podium) | przywrócony 24.11.2026 | wcześniej dane były przykładowe („Podgląd wyglądu”) | `HomeRankingPreview` czyta `fetchTopLeaderboard` (top 5, kategorie XP / minigry / pojedynki). Pusta baza pokazuje pusty stan, bez wymyślonych nicków |
| **Pakiet szkolny / panel nauczyciela** | pas `TeacherBand` na home, link „Panel nauczyciela" w stopce i w sekcji sprawdzianów | B2B nie ma klas, uczniów, wyników ani faktur - pas obiecywał rzeczy, których nie ma | strona `/dla-szkol` (kontakt B2B) została; panel `/dla-szkol/panel` nadal działa z bezpośredniego linku. Przywrócenie: `<TeacherBand />` w `HomeDashboardV2.tsx`, link w `HomeFooterV2.tsx` i przycisk w sekcji sprawdzianów (`HomeSections.tsx`) |
| **Karta „Matura rozszerzona - W przygotowaniu”** | siatka funkcji na home | badge „W przygotowaniu" na stronie głównej odstraszał uczniów zdających rozszerzenie | karta usunięta z `lib/home/feature-map.ts`; strona `/matura-rozszerzona` (12 oficjalnych arkuszy) **zostaje** i jest linkowana w stopce |

> Uwaga: ukrycie polega na **odlinkowaniu**, nie na usunięciu tras. Adresy
> `/plan-tygodnia`, `/dla-szkol/panel` i `/matura-rozszerzona` nadal odpowiadają,
> więc można je testować i linkować bezpośrednio.

---

## 1a. Jakość bazy zadań (25.11.2026)

Baza `tasks` ma 12 847 wierszy, z czego 2 668 to unikalne zadania słowne/CKE,
których nie da się w pełni zweryfikować automatem. Audyt wykrył:

- **18 błędnych odpowiedzi** — m.in. `log₃ 81` z kluczem `81` (poprawnie `4`),
  `1 2/5 + 2 1/3` z kluczem `3 7/15` (poprawnie `3 11/15`).
- **69 zadań z walcem**, gdzie treść mówi `π≈3,14`, a klucz jest liczony z π.
- **3 odpowiedzi w złej formie** (np. `-24, a nie 12`, `7)`).
- **22 duże potęgi** z kluczem zaokrąglonym — do ręcznej weryfikacji.
- **10 000 zadań** z niewidzialnymi znakami `U+200B` w treści.

**Zasada na przyszłość:** nowe zadania przed zapisem do bazy muszą przejść
`npm run audit:answers` (kod wyjścia 1 przy błędzie). Nie serwujemy zadań
niezweryfikowanych. Zadania bez poprawnej opcji (lista w SQL) są do przepisania
albo usunięcia.

---

## 2. Co zostaje jako „działa”

- trening tematyczny, baza zadań, arkusze CKE (matura podstawowa i ósmoklasisty),
- minigry, wyzwania dzienne, pojedynki,
- powtórki (spaced repetition, SM-2),
- sprawdziany (generator grup A/B, PDF, ocena online),
- asystent AI (podpowiedzi + ocena zadań otwartych, limit darmowy),
- diagnoza startowa, profil i postępy, osiągnięcia,
- rankingi (`/rankingi`) - realna lista, bez fejkowego podium,
- cennik, program poleceń, plan klasy (statyczny przewodnik po materiałie),
- matura rozszerzona jako zestaw arkuszy (bez planu tematycznego),
- kontakt B2B (`/dla-szkol`).

---

## 3. Decyzje do podjęcia

1. **Plan tygodnia** - dokończyć (integracja z powtórkami, e-mailowe przypomnienia)
   czy usunąć na stałe? Jeśli wraca, musi pokazywać realne zadania użytkownika,
   a nie przykładowy tydzień.
2. **Ranking na stronie głównej** - zrobione 24.11.2026: top 5 z
   `leaderboard.ts` po stronie klienta, pusta baza bez danych przykładowych.
   Pełna lista zostaje pod `/rankingi`.
3. **Matura rozszerzona** - dokończyć plan tematyczny + zadania (P1) albo
   zostawić same arkusze i nie nazywać tego „pełną ścieżką”.
4. **B2B** - klasy, uczniowie, wyniki, faktury; do tego czasu nie obiecywać
   „wielu klas" i faktur na stronie głównej.
5. **Plan klasy** - zostaje jako statyczny przewodnik; sprawdzić, czy nie myli
   się z „planem tygodnia" w komunikacji.

---

## 4. Backlog

### P0 - teraz

| Zadanie | Uwagi |
|---|---|
| Wdrożyć zmiany rejestracji i ukrycia funkcji na produkcję | deploy z GitHuba/Vercela, potem sprawdzić `/login?mode=signup` i przycisk w nagłówku |
| Prawdziwe dane operatora w regulaminie | `NEXT_PUBLIC_OPERATOR_NAME/ADDRESS/NIP` - bez tego rodzic nie zapłaci, a to wymóg formalny |
| Sprawdzić, czy rejestracje wróciły | Supabase → Authentication (konta niepotwierdzone), Telegram, `/api/health` |
| Weryfikacja domeny Resend | mail powitalny dochodzi do obcego adresu |

### P1 - produkt

| Zadanie | Uwagi |
|---|---|
| Pełna matura rozszerzona | plan tematyczny + zadania; dziś tylko arkusze |
| Pełne B2B | klasy, uczniowie, wyniki, faktury - wymaga migracji i ról |
| E-mail reminders | dziś przypomnienia tylko w przeglądarce |
| Ranking na home na realnych danych | zrobione 24.11.2026, `HomeRankingPreview` |
| Audyt a11y | kontrast, fokus w modalach, nawigacja klawiaturą |

### P2 - techniczne

| Zadanie | Uwagi |
|---|---|
| Refactor `powtorki` | `ReviewDashboard`/`ReviewSession`/`AddTasksPicker` importują katalog do klienta |
| Raport rodzica | rozbudować wydruk profilu o kategorie i historię |
| SEO | canonical, sitemap, metadata nowych stron |
| Testy wizualne | screenshoty kart zadań |

---

## 5. Dziennik zmian

- **27.12.2026** - poprawione błędy w arkuszach i lekcjach. Maj 2023 zadania 1 i 8
  miały złą odpowiedź, a zadanie 19 zgubione potęgi. Maj 2019 zadanie 29 miało
  zepsute rozwiązanie. Arkusz opisany jako czerwiec 2024 był drugim egzemplarzem
  matury z 8 maja 2024 i znika z listy. Punktacja starszych matur i rozszerzenia
  zgadza się z arkuszem CKE, także na stronie zadania. Arkusz przykładowy 2015
  też ma punkty z zasad oceniania CKE (razem 50). Wzory nie zamieniają już
  „w 200-gramowych” ani „210 m” na matematykę. Z dwóch lekcji zniknął komentarz
  autora, a w lekcji o układzie współrzędnych poprawione jest zdanie o punkcie P.
  Te same poprawki w bazie są w
  `docs/bledy-tresci-cke-2026-12-27.sql`.
- **27.12.2026** - zadania ósmoklasisty z arkuszy CKE (159) są w bazie zadań
  w „Szkole podstawowej”, a nie w „Szkole średniej”. Poprawione 5 odpowiedzi
  niezgodnych z kluczem CKE (`e8-2020-maj` 9, `e8-2022-maj` 10, `e8-2023-maj` 13,
  `e8-2024-maj` 13, `e8-2025-maj` 12) i rozwiązania oparte na zgadywanej treści
  (`e8-2021-maj` 8, 9, 12, `mp-2024-cze` 14, 25). Zadania „A albo B oraz C albo D”
  pokazują całą treść z opcjami. Zgodności z kluczem pilnuje
  `tests/cke-e8-archiwum.test.ts`. Te same zadania w bazie danych poprawia
  `docs/tresci-arkuszy-cke-2026-12-27.sql`.
- **27.12.2026** - poprawione działy w archiwum CKE: 473 z 986 zadań było
  w złym dziale (logarytmy w „Potęgach”, bryły i procenty w „Algebrze”).
  Działy są zapisane w `data/cke-*-cache` (pole `dzial`). Nowy dział
  „Statystyka i prawdopodobieństwo” w bazie zadań. Etykiety na kartach arkuszy
  w bazie danych poprawia `docs/dzialy-archiwum-cke-2026-12-27.sql`.
- **27.12.2026** - diagnoza startowa prowadzi do konkretnego tematu z działu,
  w którym uczeń popełnił błąd, i przy 100% nie wskazuje już działu do powtórki
  (to samo w planie tygodnia). Diagnoza maturalna ma teraz 8 ręcznie wybranych
  pytań z arkuszy maturalnych, w tym z ciągów, trygonometrii i logarytmów;
  wcześniej 7 z 8 pochodziło z egzaminu ósmoklasisty.
- **24.11.2026** - ranking na stronie głównej pokazuje prawdziwe top 5
  (XP, minigry, pojedynki). Zniknęły dane przykładowe i plakietka „Podgląd”.
- **22.11.2026** - audyt strony głównej: brak CTA rejestracji, fejkowy ranking,
  „rejestracja opcjonalna". Wdrożone: CTA „Załóż konto" w nagłówku, rejestracja
  pod `/login?mode=signup`, propozycja konta po szybkiej próbie, uczciwe copy,
  CTA rejestracji w bramkach produktu. Testy: 688 jednostkowych + smoke E2E.
- **22.11.2026** - ukrycie niedokończonych funkcji (plan tygodnia, ranking
  z danymi przykładowymi, pas B2B, karta matury rozszerzonej) + ten plan.
  Repozytorium git zainicjowane, gotowe do wypchnięcia z GitHub Desktop.

---

## 6. Jak sprawdzić, co jest ukryte

```bash
# linki do planu tygodnia (powinny być tylko w tym pliku i w kodzie trasy)
grep -rn "plan-tygodnia" app components lib

# karty funkcji widoczne na stronie głównej
grep -n "title:" lib/home/feature-map.ts

# sekcje renderowane na stronie głównej
grep -n "<.*Section\|<FeatureGrid\|<MinigamePromo" components/home-v2/HomeDashboardV2.tsx
```
