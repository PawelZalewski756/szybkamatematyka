-- Szybka Matematyka - poprawki treści, rozwiązań i zdublowanego arkusza (27.12.2026)
-- Do uruchomienia w Supabase SQL Editor.
--
-- 1. Poprawia treść albo rozwiązanie w 6 zadaniach.
-- 2. Usuwa arkusz „Matura - czerwiec 2024 (termin dodatkowy)”.
--    To nie jest osobny egzamin: plik CKE ma datę 8 maja 2024 i te same zadania
--    co arkusz maj 2024. Usunięcie arkusza kasuje też jego 31 zadań.
-- 3. Poprawia dwie lekcje teorii, w których został komentarz autora,
--    oraz zdanie o punkcie P w lekcji o układzie współrzędnych.
--
-- Plik można uruchomić ponownie. Drugie uruchomienie nic już nie zmienia.

begin;

update public.zadania set
  tresc = $txt$Na osi liczbowej zaznaczono sumę przedziałów.

![Rysunek 1](/cke-matura/m23-maj/z01-fig1.png)

Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Zbiór zaznaczony na osi jest zbiorem wszystkich rozwiązań nierówności

A) $|x-3{,}5|\ge1{,}5$
B) $|x-1{,}5|\ge3{,}5$
C) $|x-3{,}5|\le1{,}5$
D) $|x-1{,}5|\le3{,}5$$txt$,
  rozwiazanie = $txt$1. Na osi zaznaczono liczby od $-2$ w lewo oraz od $5$ w prawo, łącznie z końcami.
2. Środek odcinka od $-2$ do $5$ to $\frac{-2+5}{2}=1{,}5$.
3. Odległość od środka do każdego końca wynosi $3{,}5$.
4. Zaznaczone są liczby odległe od $1{,}5$ o co najmniej $3{,}5$, czyli $|x-1{,}5|\ge3{,}5$.

Odpowiedź: B. $|x-1{,}5|\ge3{,}5$$txt$
where source_id = 'cke-m23-maj-z01';

update public.zadania set
  tresc = $txt$Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Równanie $\frac{(x+1)(x-1)^2}{(x-1)(x+1)^2}=0$ w zbiorze liczb rzeczywistych

A) nie ma rozwiązania.
B) ma dokładnie jedno rozwiązanie: $-1$.
C) ma dokładnie jedno rozwiązanie: $1$.
D) ma dokładnie dwa rozwiązania: $-1$ oraz $1$.$txt$,
  rozwiazanie = $txt$1. Mianownik nie może być zerem, więc $x\ne1$ i $x\ne-1$.
2. Ułamek jest równy zero tylko wtedy, gdy licznik jest równy zero: $(x+1)(x-1)^2=0$.
3. Stąd $x=-1$ albo $x=1$.
4. Obie te liczby zerują mianownik, więc żadna nie jest rozwiązaniem.
5. Równanie nie ma rozwiązania.

Odpowiedź: A. nie ma rozwiązania.$txt$
where source_id = 'cke-m23-maj-z08';

update public.zadania set
  tresc = $txt$Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Dla każdego kąta ostrego $\alpha$ wyrażenie $\sin^4\alpha+\sin^2\alpha\cdot\cos^2\alpha$ jest równe

A) $\sin^2\alpha$
B) $\sin^6\alpha\cdot\cos^2\alpha$
C) $\sin^4\alpha+1$
D) $\sin^2\alpha\cdot(\sin\alpha+\cos\alpha)\cdot(\sin\alpha-\cos\alpha)$$txt$,
  rozwiazanie = $txt$1. $\sin^4\alpha+\sin^2\alpha\cos^2\alpha=\sin^2\alpha(\sin^2\alpha+\cos^2\alpha)$.
2. $=\sin^2\alpha$.

Odpowiedź: A.$txt$
where source_id = 'cke-m23-maj-z19';

update public.zadania set
  rozwiazanie = $txt$1. Z rysunku odcinek $BC$ jest równy promieniowi, a $SB$ też jest promieniem, więc $SB=BC$. Trójkąt $SBC$ jest równoramienny.
2. Kąt $ACS$ to ten sam kąt co kąt $BCS$, bo punkty $A$, $B$ i $C$ leżą na jednej prostej. Z założenia $\angle ACS=\alpha$, więc $\angle BCS=\alpha$.
3. W trójkącie równoramiennym $SBC$ kąty przy podstawie są równe: $\angle BSC=\angle BCS=\alpha$. Suma kątów trójkąta daje $\angle CBS=180^\circ-2\alpha$.
4. Kąty $ABS$ i $CBS$ są przyległe, więc $\angle ABS=180^\circ-\angle CBS=2\alpha$.
5. Trójkąt $ABS$ jest równoramienny, bo $AS=BS=r$. Zatem $\angle BAS=\angle ABS=2\alpha$ oraz $\angle ASB=180^\circ-4\alpha$.
6. Punkty $D$, $S$ i $C$ leżą na jednej prostej, a punkt $B$ leży poza nią. Kąty $ASD$, $ASB$ i $BSC$ składają się na kąt półpełny:
$$\angle ASD+\angle ASB+\angle BSC=180^\circ.$$
7. Podstawiamy: $\angle ASD+(180^\circ-4\alpha)+\alpha=180^\circ$, więc $\angle ASD=3\alpha$.

Odpowiedź: $\angle ASD=3\alpha$.$txt$
where source_id = 'cke-m19-maj-z29';

update public.zadania set
  rozwiazanie = $txt$**Zadanie 10.1.**
**Krok 1.** Największa wartość funkcji jest równa $4$ (w punkcie $x=-1$).
**Krok 2.** Najmniejsza wartość funkcji jest równa $-4$ (w punkcie $x=1$), a obie wartości są przyjmowane, więc zbiór wartości to $[-4,4]$.

**Zadanie 10.2.**
**Krok 3.** Na przedziale $(-4,-2)$ funkcja nie przyjmuje wyłącznie wartości ujemnych — między $x=-3$ i $x=-2$ wykres przecina oś $Ox$ i przyjmuje wartości dodatnie (np. $f(-2{,}2)>0$). Pierwsze stwierdzenie jest fałszywe (F).
**Krok 4.** Wykres przecina oś $Ox$ w punktach $x=-4$, $x\approx-2{,}33$ oraz $x=0$, więc funkcja ma trzy miejsca zerowe. Drugie stwierdzenie jest prawdziwe (P).

**Zadanie 10.3.**
**Krok 5.** W przedziale $[-4,0]$ najniższy punkt wykresu to $(-3,-2)$, więc najmniejsza wartość jest równa $-2$.

**Odpowiedź:** 10.1. $[-4,4]$; 10.2. F, P; 10.3. C, czyli $(-2)$$txt$
where source_id = 'cke-m23-probna-ix-z10';

update public.zadania set
  rozwiazanie = $txt$1.  Współczynnik $a$ we wzorze funkcji liniowej $f(x) = ax + b$ jest współczynnikiem kierunkowym prostej. Określa on nachylenie wykresu funkcji.
2.  Patrząc na wykres funkcji, widzimy, że prosta maleje (idzie w dół od lewej do prawej). Funkcja liniowa jest malejąca, gdy jej współczynnik kierunkowy $a$ jest liczbą ujemną.
3.  Zatem współczynnik $a$ jest liczbą ujemną. Stwierdzenie, że współczynnik $a$ jest liczbą dodatnią, jest fałszywe (F).
4.  Współczynnik $b$ we wzorze funkcji liniowej $f(x) = ax + b$ jest rzędną punktu przecięcia wykresu funkcji z osią $Oy$ (jest to wartość $y$ dla $x=0$).
5.  Z wykresu odczytujemy, że prosta przecina oś $Oy$ w punkcie o współrzędnych $(0, -3)$.
6.  Zatem współczynnik $b = -3$, czyli jest liczbą ujemną. Stwierdzenie, że współczynnik $b$ jest liczbą dodatnią, jest fałszywe (F).

Odpowiedź:
Współczynnik $a$ we wzorze funkcji $f$ jest liczbą dodatnią. F
Współczynnik $b$ we wzorze funkcji $f$ jest liczbą dodatnią. F$txt$
where source_id = 'mp-2026-maj-z13';

-- Zdublowany arkusz z 8 maja 2024, opisany w aplikacji jako czerwiec.
delete from public.zadania
where source_id like 'mp-2024-cze-z%';

delete from public.arkusze
where nazwa = 'Matura - czerwiec 2024 (termin dodatkowy) - poziom podstawowy';

update public.materials set content = replace(
  content,
  $txt$5.  Punkt $P$ leży na zewnątrz okręgu. (Środek okręgu $O(1, 5)$, promień $r=5$. Odległość $OP = \sqrt{(-2-1)^2 + (1-5)^2} = \sqrt{(-3)^2 + (-4)^2} = \sqrt{9+16} = \sqrt{25} = 5$. Ojej, błąd w liczeniu, odległość jest równa promieniowi, więc punkt leży **na** okręgu. *Korekta:* Odległość $OP = \sqrt{(-2-1)^2+(1-5)^2} = \sqrt{(-3)^2+(-4)^2} = \sqrt{9+16} = \sqrt{25} = 5$. Ponieważ $OP=r$, punkt leży **na** okręgu.)$txt$,
  $txt$5.  Punkt $P$ leży na okręgu. (Środek okręgu $O(1, 5)$, promień $r=5$. Odległość $OP = \sqrt{(-2-1)^2+(1-5)^2} = \sqrt{(-3)^2+(-4)^2} = \sqrt{9+16} = \sqrt{25} = 5$. Ponieważ $OP=r$, punkt leży **na** okręgu.)$txt$
)
where exam_type = 'matura_podstawowa'
  and category = 'geometria'
  and topic = 'okrag_i_kolo'
  and content like '%Ojej, błąd w liczeniu%';

update public.materials set content = replace(
  content,
  $txt$Z rysunku wynika, że punkt $P$ ma współrzędne $(-3, 0)$. (Uwaga: W zadaniu nie było podanego punktu P na rysunku, ale pozwoliłem sobie dodać go na potrzeby demonstracji odczytu). **Poprawiony rysunek z punktem P:**$txt$,
  $txt$Na rysunku z punktem $P$ widać, że punkt $P$ ma współrzędne $(-3, 0)$.$txt$
)
where exam_type = '8_klasa'
  and category = 'uklad_wspolrzednych'
  and topic = 'punkty_na_plaszczyznie'
  and content like '%pozwoliłem sobie%';


update public.materials set content = replace(
  content,
  $txt$```text
        ^ y
        |
      3 +       . B
        |     .
      2 + . A
        |
      1 +
        |
------+-+---+-+--+-----> x
     -4 -3 -2 -1 | 1  2  3  4  5
        |       |
     -1 +       . D
        |     .
     -2 + . C
        |
     -3 +
        |
```
$txt$,
  $txt$$txt$
)
where exam_type = '8_klasa'
  and category = 'uklad_wspolrzednych'
  and topic = 'punkty_na_plaszczyznie'
  and content like '%------+-+---+-+--+-----> x%';

update public.materials set content = replace(
  content,
  $txt$**Krok 7.** Zaznaczonego punktu $P$ na rysunku wynika, że jego współrzędne to $P = (-3, 0)$.$txt$,
  $txt$**Krok 7.** Z rysunku wynika, że punkt $P$ ma współrzędne $P = (-3, 0)$.$txt$
)
where exam_type = '8_klasa'
  and category = 'uklad_wspolrzednych'
  and topic = 'punkty_na_plaszczyznie'
  and content like '%Zaznaczonego punktu%';

commit;

-- Sprawdzenie: poprawione zadania = 6, zdublowany arkusz = 0.
select count(*) as poprawione_zadania from public.zadania where source_id in (
  'cke-m23-maj-z01', 'cke-m23-maj-z08', 'cke-m23-maj-z19',
  'cke-m19-maj-z29', 'cke-m23-probna-ix-z10', 'mp-2026-maj-z13'
);
select count(*) as zdublowany_arkusz from public.zadania where source_id like 'mp-2024-cze-z%';
