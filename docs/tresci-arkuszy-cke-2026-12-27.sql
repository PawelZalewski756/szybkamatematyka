-- Szybka Matematyka - poprawki treści i rozwiązań w arkuszach CKE (27.12.2026)
-- Do uruchomienia w Supabase SQL Editor.
--
-- Zmienia tylko kolumny public.zadania.tresc (34 zadań) i public.zadania.rozwiazanie
-- (14 zadań) w 42 zadaniach. Wartości pochodzą z data/cke-e8-cache.
-- Struktura bazy zostaje bez zmian.
--
-- Plik jest idempotentny: można go uruchomić ponownie.

begin;

update public.zadania set
  tresc = 'Liczba 1450 jest zaokrągleniem do rzędu dziesiątek kilku liczb naturalnych.

Ile jest wszystkich liczb naturalnych różnych od 1450, które mają takie zaokrąglenie? Wybierz właściwą odpowiedź spośród podanych.
A) 4 B) 5 C) 9 D) 10'
where source_id = 'e8-2019-maj-z02';

update public.zadania set
  tresc = 'Adam przygotował karty do gry z czterech arkuszy kartonu. Najpierw podzielił każdy arkusz kartonu na cztery części, a następnie każdą z nich ponownie podzielił na cztery części. Tak powstał komplet kart. W grze bierze udział 5 graczy, z których każdy otrzymuje jednakową liczbę kart.

Uzupełnij poniższe zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Adam przygotował ........ karty do gry.

A) 32 B) 64

Każdy gracz może otrzymać maksymalnie ........ kart.

C) 12 D) 13'
where source_id = 'e8-2019-maj-z05';

update public.zadania set
  tresc = 'Kwadrat o boku $a$ przedstawiony na rysunku I rozcięto na dwa przystające prostokąty, z których ułożono figurę, jak na rysunku II. Pole ułożonej figury jest równe polu kwadratu.



![Rysunek 1](/cke-matura/e8-2019-maj/z10-fig1.png)





![Rysunek 2](/cke-matura/e8-2019-maj/z10-fig2.png)



Oceń prawdziwość podanych zdań. Wybierz P, jeśli zdanie jest prawdziwe, albo F - jeśli jest fałszywe.

| | P | F |
|---|---|---|
| Obwód ułożonej figury jest większy o $1,5a$ od obwodu kwadratu. | | |
| Obwód ułożonej figury jest równy $5a$. | | |'
where source_id = 'e8-2019-maj-z10';

update public.zadania set
  tresc = 'Rowerzysta uczestniczył w rajdzie rowerowym. Całą trasę rajdu pokonał w ciągu czterech dni. W tabeli poniżej przedstawiono długości kolejnych etapów trasy, które przebył każdego dnia.

| Dzień | Długość kolejnych etapów trasy (w km) |
|---|---|
| poniedziałek | 26 |
| wtorek | 27 |
| środa | 21 |
| czwartek | 31 |

Uzupełnij poniższe zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

W poniedziałek i wtorek rowerzysta przejechał łącznie ........ długości całej trasy rajdu.
A) więcej niż 50% B) mniej niż 50%

W środę rowerzysta przejechał ........ długości całej trasy rajdu.
C) $\frac{1}{4}$ D) $\frac{1}{5}$'
where source_id = 'e8-2020-maj-z01';

update public.zadania set
  tresc = 'Trzej właściciele firmy – Adam, Janusz i Oskar – kupili samochód dostawczy za kwotę 154 000 zł. Kwoty wpłacone przez Adama, Janusza i Oskara są – odpowiednio – w stosunku 2 : 3 : 6.

Jaką kwotę wpłacił Janusz? Wybierz właściwą odpowiedź spośród podanych.
A) 14 000 zł B) 28 000 zł C) 42 000 zł D) 84 000 zł'
where source_id = 'e8-2020-maj-z03';

update public.zadania set
  rozwiazanie = '1. Ustalamy, które ściany kostki leżą naprzeciw siebie. W rzędzie czterech kwadratów siatki naprzeciw siebie leżą co drugie ściany: ciemny trójkąt i ciemny kwadrat oraz ciemne koło i jasny trójkąt.
2. Pozostałe dwie ściany, jasne koło i jasny kwadrat, też leżą naprzeciw siebie.
3. Na rysunku kostki widać trzy ściany, które mają wspólny wierzchołek. Dwie przeciwległe ściany nigdy nie są widoczne jednocześnie.
4. Rysunek A pokazuje jasne koło i jasny kwadrat, czyli ściany przeciwległe. Odrzucamy go.
5. Rysunek B pokazuje ciemne koło i jasny trójkąt, czyli ściany przeciwległe. Odrzucamy go.
6. Rysunek D pokazuje jasne koło i jasny kwadrat, czyli ściany przeciwległe. Odrzucamy go.
7. Rysunek C pokazuje ciemne koło, ciemny trójkąt i jasny kwadrat. Żadne dwie z tych ścian nie leżą naprzeciw siebie, więc to jest kostka Mariusza.

Odpowiedź: C.'
where source_id = 'e8-2020-maj-z09';

update public.zadania set
  tresc = 'Kąt ostry rombu ma miarę $60^\circ$, a bok tego rombu ma długość równą $4$ cm.

Oceń prawdziwość podanych zdań. Wybierz P, jeśli zdanie jest prawdziwe, albo F - jeśli jest fałszywe.

| | P | F |
|---|---|---|
| Krótsza przekątna dzieli ten romb na dwa trójkąty równoboczne. | | |
| Pole tego rombu jest równe $8\sqrt{3}$ cm$^2$. | | |'
where source_id = 'e8-2020-maj-z11';

update public.zadania set
  tresc = 'Na kartce w kratkę Tomek narysował według pewnej reguły cztery łamane (patrz rysunek).



![Rysunek 1](/cke-matura/e8-2020-maj/z12-fig1.png)



Długości tych łamanych zapisał w tabeli.

| Numer łamanej   | I | II | III | IV |
|-----------------|---|----|-----|----|
| Długość łamanej | 3 | 8  | 15  | 24 |

Kolejne łamane - od numeru V - Tomek rysował zgodnie z tą samą regułą.

Uzupełnij poniższe zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Łamana o długości 48 ma numer ........
A) VI B) VII

Łamana o numerze VIII ma długość ........
C) 63 D) 80',
  rozwiazanie = '1.  Analizujemy podane długości łamanych:
    $L_1 = 3$
    $L_2 = 8$
    $L_3 = 15$
    $L_4 = 24$

2.  Szukamy zależności między kolejnymi długościami. Obliczamy różnice:
    $L_2 - L_1 = 8 - 3 = 5$
    $L_3 - L_2 = 15 - 8 = 7$
    $L_4 - L_3 = 24 - 15 = 9$
    Różnice te tworzą ciąg arytmetyczny $5, 7, 9, ...$ o różnicy $2$. Sugeruje to, że wzór na długość $L_n$ jest funkcją kwadratową zmiennej $n$.

3.  Wyprowadzamy wzór ogólny na długość $L_n$. Zauważamy, że $L_n = n^2 + 2n$:
    Dla $n=1: L_1 = 1^2 + 2 \cdot 1 = 1 + 2 = 3$
    Dla $n=2: L_2 = 2^2 + 2 \cdot 2 = 4 + 4 = 8$
    Dla $n=3: L_3 = 3^2 + 2 \cdot 3 = 9 + 6 = 15$
    Dla $n=4: L_4 = 4^2 + 2 \cdot 4 = 16 + 8 = 24$
    Wzór $L_n = n^2 + 2n$ jest prawidłowy.

4.  Rozwiązujemy pierwszą część zadania: Łamana o długości 48 ma numer.
    Szukamy $n$ dla którego $L_n = 48$:
    $n^2 + 2n = 48$
    $n^2 + 2n - 48 = 0$
    Testujemy kolejne wartości $n$ lub rozwiązujemy równanie kwadratowe.
    Dla $n=5: L_5 = 5^2 + 2 \cdot 5 = 25 + 10 = 35$
    Dla $n=6: L_6 = 6^2 + 2 \cdot 6 = 36 + 12 = 48$
    Zatem łamana o długości 48 ma numer VI.

5.  Rozwiązujemy drugą część zadania: Łamana o numerze VIII ma długość.
    Obliczamy $L_8$ podstawiając $n=8$ do wzoru $L_n = n^2 + 2n$:
    $L_8 = 8^2 + 2 \cdot 8$
    $L_8 = 64 + 16$
    $L_8 = 80$
    Zatem łamana o numerze VIII ma długość 80.

Odpowiedź: A. VI, D. 80'
where source_id = 'e8-2020-maj-z12';

update public.zadania set
  tresc = 'W grudniu, w trzech sklepach sportowych: Alfa, Beta i Gamma, sprzedawano łyżwy figurowe w tej samej cenie. Na wiosnę w każdym sklepie ogłoszono obniżkę cen tych łyżew. Poniżej przedstawiono oferty tych sklepów.



![Rysunek 1](/cke-matura/e8-2020-maj/z13-fig1.png)



Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Po obniżce cena łyżew figurowych była

A) najniższa w sklepie Alfa. B) najniższa w sklepie Beta. C) najniższa w sklepie Gamma. D) taka sama w trzech sklepach.'
where source_id = 'e8-2020-maj-z13';

update public.zadania set
  tresc = 'W domu kultury zorganizowano konkurs recytatorski. Dla uczestników kupiono nagrody: książki i e-booki. Książki stanowiły $\frac{2}{3}$ liczby kupionych nagród. E-booków było o 8 mniej niż książek. Ile kupiono książek? Zapisz obliczenia.'
where source_id = 'e8-2020-maj-z18';

update public.zadania set
  tresc = 'Boisko szkolne ma kształt prostokąta o wymiarach 46 m i 30 m. Postanowiono posiać na nim trawę. Do obsiania $40\ m^2$ powierzchni jest potrzebny jeden kilogram nasion trawy. Nasiona trawy są sprzedawane tylko w 10-kilogramowych workach, po 163 zł za jeden worek. Oblicz koszt zakupu nasion trawy potrzebnych do obsiania tego boiska. Zapisz obliczenia.'
where source_id = 'e8-2020-maj-z20';

update public.zadania set
  tresc = 'Podatek od dochodów za rok 2016 w Polsce był obliczany według sposobów przedstawionych w poniższej tabeli.

| Podstawa obliczenia podatku | Sposób obliczenia podatku |
| :-------------------------- | :------------------------- |
| kwota mniejsza lub równa $85 528$ zł | $18\%$ podstawy obliczenia podatku pomniejszone o $556,02$ zł |
| kwota większa niż $85 528$ zł | $14 839,02$ zł plus $32\%$ nadwyżki ponad $85 528$ zł |

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

W $2016$ roku podstawa obliczenia podatku dla pana Jana wyniosła $84 500$ zł. Wysokość podatku (w zł) od dochodu pana Jana opisuje wyrażenie .........

A) $0,18 \cdot 84 500 - 556,02$ B) $0,18 \cdot (84 500 - 556,02)$

W $2016$ roku podstawa obliczenia podatku dla pani Zofii wyniosła $97 300$ zł. Wysokość podatku (w zł) od dochodu pani Zofii opisuje wyrażenie .........

C) $14 839,02 + 0,32 \cdot 85 528$ D) $14 839,02 + 0,32 \cdot (97 300 - 85 528)$'
where source_id = 'e8-2021-maj-z06';

update public.zadania set
  tresc = 'Do liczby $(-\sqrt{10})$ dodajemy 5.

Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Otrzymany wynik jest liczbą
A) większą od 1.
B) dodatnią mniejszą od 1.
C) mniejszą od $(-8)$.
D) ujemną większą od $(-8)$.'
where source_id = 'e8-2021-maj-z07';

update public.zadania set
  tresc = 'Trójki liczb naturalnych $a$, $b$ i $c$, które spełniają warunek $a^2+b^2=c^2$, nazywamy trójkami pitagorejskimi. Niektóre z nich znajdujemy z wykorzystaniem wzorów:

$a=2n+1$

$b=2n(n+1)$

$c=2n^2+2n+1$

gdzie $n$ oznacza dowolną liczbę naturalną ($n\ge1$). Liczby $a$, $b$ i $c$ są wyznaczone za pomocą tych wzorów.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Liczba $a$ zawsze będzie ........

A) parzysta B) nieparzysta

Liczby $b$ i $c$ różnią się o ........

C) $1$ D) $n$',
  rozwiazanie = '1. Sprawdzamy, czy liczba $a$ jest parzysta. Ze wzoru $a=2n+1$. Liczba $2n$ jest parzysta dla każdego naturalnego $n$, więc liczba o 1 większa jest zawsze nieparzysta. Wybieramy odpowiedź B.
2. Zapisujemy wzór na $b$ bez nawiasu: $b=2n(n+1)=2n^2+2n$.
3. Obliczamy różnicę liczb $c$ i $b$: $c-b=(2n^2+2n+1)-(2n^2+2n)=1$. Różnica nie zależy od $n$. Wybieramy odpowiedź C.
4. Sprawdzamy na przykładzie $n=1$: $a=3$, $b=4$, $c=5$. Liczba 3 jest nieparzysta, a $5-4=1$.

Odpowiedź: B. nieparzysta, C. 1'
where source_id = 'e8-2021-maj-z08';

update public.zadania set
  tresc = 'Trójki liczb naturalnych $a$, $b$ i $c$, które spełniają warunek $a^2+b^2=c^2$, nazywamy trójkami pitagorejskimi. Niektóre z nich znajdujemy z wykorzystaniem wzorów:

$a=2n+1$

$b=2n(n+1)$

$c=2n^2+2n+1$

gdzie $n$ oznacza dowolną liczbę naturalną ($n\ge1$). Liczby $a$, $b$ i $c$ są wyznaczone za pomocą tych wzorów.

Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Jeżeli najmniejsza z liczb $a$, $b$ i $c$ jest równa 9, to największa z tych liczb jest równa

A) 41 B) 73 C) 145 D) 181',
  rozwiazanie = '1. Ustalamy, która liczba jest najmniejsza. Dla $n\ge1$ mamy $b=2n(n+1)=2n^2+2n\ge2n+2$, więc $b$ jest większe od $a=2n+1$. Liczba $c$ jest o 1 większa od $b$. Najmniejsza jest zatem liczba $a$, a największa liczba $c$.
2. Najmniejsza liczba jest równa 9, więc $2n+1=9$. Stąd $2n=8$ i $n=4$.
3. Obliczamy największą liczbę: $c=2\cdot4^2+2\cdot4+1=32+8+1=41$.
4. Sprawdzamy: $b=2\cdot4\cdot5=40$ oraz $9^2+40^2=81+1600=1681=41^2$.

Odpowiedź: A. 41'
where source_id = 'e8-2021-maj-z09';

update public.zadania set
  tresc = 'W pewnej loterii wśród 150 losów co szósty był wygrywający, a pozostałe losy były puste. Wyciągnięto 30 losów i żaden z nich nie był wygrywający.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Na loterię przygotowano ........ losów wygrywających.
A) 120 B) 25

Wyciągnięto jeszcze jeden los. Prawdopodobieństwo tego, że będzie to los wygrywający, wynosi ........
C) $\frac{25}{120}$ D) $\frac{25}{125}$'
where source_id = 'e8-2021-maj-z11';

update public.zadania set
  rozwiazanie = '1. Oznaczmy punkt przecięcia wysokości $CD$ i $AE$ literą $P$. Rozważmy czworokąt $DBEP$. Kąty przy wierzchołkach $D$ i $E$ są proste, bo $CD$ i $AE$ są wysokościami, a kąt $DPE$ ma miarę $138^\circ$.
2. Suma miar kątów czworokąta jest równa $360^\circ$, więc kąt przy wierzchołku $B$ ma miarę $360^\circ-90^\circ-90^\circ-138^\circ=42^\circ$.
3. Rozważmy trójkąt prostokątny $ABE$. Kąt $\alpha$ to kąt przy wierzchołku $A$, a kąt przy wierzchołku $E$ jest prosty.
4. Suma miar kątów trójkąta jest równa $180^\circ$, więc $\alpha=180^\circ-90^\circ-42^\circ=48^\circ$.

Odpowiedź: D. $48^\circ$'
where source_id = 'e8-2021-maj-z12';

update public.zadania set
  tresc = 'Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Wartość wyrażenia $\frac{4^2}{5} - 3^2$ jest równa
A) $-\frac{29}{5}$ B) $-\frac{22}{5}$ C) $\frac{7}{5}$ D) $\frac{61}{5}$'
where source_id = 'e8-2022-maj-z02';

update public.zadania set
  tresc = 'Na uszycie 90 jednakowych bluzek w rozmiarze $S$ potrzeba tyle samo materiału, ile na uszycie 60 jednakowych bluzek w rozmiarze $L$.
Przyjmij, że na uszycie większej lub mniejszej liczby bluzek potrzeba proporcjonalnie więcej lub mniej materiału.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Na uszycie 240 bluzek w rozmiarze $S$ potrzeba tyle samo materiału, ile potrzeba na uszycie ........ bluzek w rozmiarze $L$.
A) 160 B) 150

Na uszycie dwóch bluzek w rozmiarze $L$ potrzeba tyle samo materiału, ile potrzeba na uszycie ........ bluzek w rozmiarze $S$.
C) trzech D) pięciu',
  rozwiazanie = '1. Oznaczmy ilość materiału potrzebnego na jedną bluzkę w rozmiarze $S$ jako $M_S$ oraz na jedną bluzkę w rozmiarze $L$ jako $M_L$. Z treści zadania wiemy, że na uszycie 90 bluzek w rozmiarze $S$ potrzeba tyle samo materiału, co na uszycie 60 bluzek w rozmiarze $L$. Możemy to zapisać jako równanie:
$90 \cdot M_S = 60 \cdot M_L$

2. Upraszczamy to równanie, dzieląc obie strony przez 30:
$3 \cdot M_S = 2 \cdot M_L$
Z tego wynika, że $M_S = \frac{2}{3} M_L$ oraz $M_L = \frac{3}{2} M_S$.

3. Rozwiążmy pierwszą część zadania: "Na uszycie 240 bluzek w rozmiarze $S$ potrzeba tyle samo materiału, ile potrzeba na uszycie [A | B] bluzek w rozmiarze $L$."
Szukamy liczby $x$ takiej, że $240 \cdot M_S = x \cdot M_L$.
Podstawiamy $M_S = \frac{2}{3} M_L$:
$240 \cdot \left(\frac{2}{3} M_L\right) = x \cdot M_L$
$160 \cdot M_L = x \cdot M_L$
Zatem $x = 160$. Poprawna odpowiedź to A. 160.

4. Rozwiążmy drugą część zadania: "Na uszycie dwóch bluzek w rozmiarze $L$ potrzeba tyle samo materiału, ile potrzeba na uszycie [C | D] bluzek w rozmiarze $S$."
Szukamy liczby $y$ takiej, że $2 \cdot M_L = y \cdot M_S$.
Podstawiamy $M_L = \frac{3}{2} M_S$:
$2 \cdot \left(\frac{3}{2} M_S\right) = y \cdot M_S$
$3 \cdot M_S = y \cdot M_S$
Zatem $y = 3$. Poprawna odpowiedź to C. trzech.

Odpowiedź:
A. 160, C. trzech'
where source_id = 'e8-2022-maj-z06';

update public.zadania set
  rozwiazanie = '1. Plik Igora ma rozmiar $13\text{ MB}$, a plik Lidki jest 2,5 razy większy.
2. Obliczamy rozmiar pliku Lidki: $2{,}5\cdot13\text{ MB}=32{,}5\text{ MB}$.
3. Pytanie dotyczy tego, o ile plik Lidki jest większy, więc obliczamy różnicę: $32{,}5\text{ MB}-13\text{ MB}=19{,}5\text{ MB}$.

Odpowiedź: B. $19,5 \text{ MB}$'
where source_id = 'e8-2022-maj-z10';

update public.zadania set
  tresc = 'Uzupełnij poniższe zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Wyrażenie $\sqrt{81} - \sqrt{49}$ jest równe .........

A) $2$ B) $\sqrt{32}$

Wyrażenie $\sqrt{144} + \sqrt{25}$ jest równe .........

C) $13$ D) $17$'
where source_id = 'e8-2023-maj-z05';

update public.zadania set
  tresc = 'Uzupełnij poniższe zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Iloraz $\frac{10^8}{5^8}$ jest równy ........
A) $5^8$ B) $2^8$

Iloczyn $2^6 \cdot 25^3$ jest równy ........
C) $50^9$ D) $10^6$'
where source_id = 'e8-2023-maj-z07';

update public.zadania set
  rozwiazanie = '1. Odczytujemy regułę z rysunku. Odcinki układają się w powtarzający się wzór złożony z czterech odcinków: wznoszący się, poziomy, opadający, poziomy.
2. Odcinek 1 wznosi się, a odcinek 7 opada. Oba biegną po przekątnych kwadratów kratki, więc każdy tworzy z poziomymi liniami kratki kąt $45^\circ$.
3. Kąt między prostymi zawierającymi odcinki 1 i 7 ma miarę $180^\circ-45^\circ-45^\circ=90^\circ$. Proste są prostopadłe, więc pierwsze zdanie jest prawdziwe.
4. Wzór powtarza się co 4 odcinki. $33=8\cdot4+1$, więc odcinek 33 jest ułożony tak samo jak odcinek 1. $5=1\cdot4+1$, więc odcinek 5 też jest ułożony tak samo jak odcinek 1.
5. Odcinki 5 i 33 wznoszą się pod tym samym kątem, więc zawierające je proste są równoległe. Drugie zdanie jest prawdziwe.

Odpowiedź: P, P'
where source_id = 'e8-2023-maj-z13';

update public.zadania set
  tresc = 'Pociąg przebył ze stałą prędkością drogę 700 metrów w czasie 50 sekund. Przy zachowaniu tej samej, stałej prędkości ten sam pociąg drogę równą jego długości przebył w czasie 15 sekund.

Oblicz długość tego pociągu. Zapisz obliczenia.'
where source_id = 'e8-2023-maj-z17';

update public.zadania set
  tresc = 'Dane są dwie liczby $x$ i $y$ zapisane za pomocą wyrażeń arytmetycznych:
$$x = \frac{4}{5} \cdot \left(-\frac{4}{3}\right)$$
$$y = \frac{4}{5} + \left(-\frac{4}{3}\right)$$

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Liczba $y$ jest liczbą ........
A) ujemną B) dodatnią

Liczba $x$ jest ........ od liczby $y$.
C) mniejsza D) większa'
where source_id = 'e8-2024-maj-z04';

update public.zadania set
  tresc = 'Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Wyrażenie $x(x + 4) - 3(2x - 5)$ można przekształcić równoważnie do postaci
A) $x^2 + 2x - 5$ B) $x^2 - 2x + 5$ C) $x^2 + 2x - 15$ D) $x^2 - 2x + 15$'
where source_id = 'e8-2024-maj-z09';

update public.zadania set
  rozwiazanie = '1. Oznaczmy bok najmniejszego kwadratu przez $x$. Trzy takie kwadraty leżą obok siebie pod największym kwadratem i razem mają jego szerokość, więc bok największego kwadratu jest równy $3x$.
2. Wysokość prostokąta to bok największego kwadratu i bok małego kwadratu: $b=3x+x=4x$.
3. Z lewej strony leżą jeden nad drugim dwa jednakowe kwadraty. Ich boki dają razem wysokość prostokąta, więc każdy ma bok $4x:2=2x$.
4. Szerokość prostokąta to bok lewego kwadratu i bok największego kwadratu: $a=2x+3x=5x$.
5. Stosunek boków jest równy $a:b=5x:4x=5:4$.

Odpowiedź: B. $5 : 4$'
where source_id = 'e8-2024-maj-z13';

update public.zadania set
  tresc = 'Dany jest ostrosłup prawidłowy czworokątny. Pole powierzchni całkowitej tej bryły jest równe $P$, a jedna ściana boczna ma pole równe $\frac{2}{9}P$.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Pole powierzchni bocznej tego ostrosłupa jest równe ........
A) $\frac{6}{9}P$ B) $\frac{8}{9}P$

Pole powierzchni podstawy tego ostrosłupa jest dwa razy ........ niż pole powierzchni jego jednej ściany bocznej.
C) mniejsze D) większe'
where source_id = 'e8-2024-maj-z15';

update public.zadania set
  tresc = 'Deskorolka kosztuje 180 zł. Na diagramie przedstawiono kwoty, które Aldona odłożyła w styczniu, w lutym, w marcu i w kwietniu na zakup deskorolki.



![Rysunek 1](/cke-matura/e8-2025-maj/z01-fig1.png)



Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

W styczniu i lutym łącznie Aldona odłożyła ........ kwoty potrzebnej na zakup deskorolki.
A) $45\%$ B) $50\%$

W marcu Aldona odłożyła kwotę o ........ większą od kwoty odłożonej w styczniu.
C) $10\%$ D) $20\%$'
where source_id = 'e8-2025-maj-z01';

update public.zadania set
  tresc = 'Średnia arytmetyczna czterech liczb $a, b, c, d$ jest równa 9, a średnia arytmetyczna dwóch liczb $e$ i $f$ jest równa 6.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Suma liczb $a, b, c, d$ jest o ........ większa od sumy liczb $e$ i $f$.
A) 3 B) 24

Średnia arytmetyczna liczb $a, b, c, d, e, f$ jest równa ........
C) 8 D) 7,5'
where source_id = 'e8-2025-maj-z04';

update public.zadania set
  tresc = 'Dane są wyrażenia:
$K = \frac{1}{9} \cdot \sqrt{\frac{1}{16}} - \frac{1}{16} \cdot \sqrt{\frac{1}{9}}$
$L = 9 \cdot \sqrt{16} - 16 \cdot \sqrt{9}$

Oceń prawdziwość podanych zdań. Wybierz P, jeśli zdanie jest prawdziwe, albo F - jeśli jest fałszywe.

| | P | F |
|---|---|---|
| Wyrażenie $K$ ma wartość ujemną. | | |
| Wartość wyrażenia $L$ jest większa od wartości wyrażenia $K$. | | |'
where source_id = 'e8-2025-maj-z07';

update public.zadania set
  tresc = 'Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Wartość wyrażenia $8^6 : 4^3$ zapisana w postaci potęgi liczby 2 jest równa
A) $2^2$ B) $2^3$ C) $2^4$ D) $2^{12}$'
where source_id = 'e8-2025-maj-z08';

update public.zadania set
  rozwiazanie = '1. Między liczbami 56 i 83 mieszczą się 3 równe części odcinka $AC$. Jedna część ma długość $(83-56):3=27:3=9$.
2. Punkt $C$ leży o 2 części na prawo od liczby 83, więc jego współrzędna jest równa $83+2\cdot9=101$. Liczba 101 jest nieparzysta, więc pierwsze zdanie jest fałszywe.
3. Druga kreska na prawo od liczby 56 oznacza liczbę $56+2\cdot9=74$.
4. Punkt $B$ leży na lewo od tej kreski, więc jego współrzędna jest mniejsza od 74. Drugie zdanie jest prawdziwe.

Odpowiedź: F, P'
where source_id = 'e8-2025-maj-z12';

update public.zadania set
  tresc = 'W pudełku było jedenaście kul ponumerowanych kolejnymi liczbami naturalnymi od 1 do 11. Z tego pudełka wylosowano pięć kul. Suma liczb na dowolnych dwóch kulach, które pozostały w pudełku, jest parzysta.

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Po losowaniu w pudełku zostały wyłącznie kule ponumerowane liczbami ........
A) nieparzystymi B) parzystymi

Suma liczb na pięciu wylosowanych kulach jest równa ........
C) 30 D) 36'
where source_id = 'e8-2026-maj-z06';

update public.zadania set
  tresc = 'Sumę $S = 1 + 2 + 3 + ... + n$ kolejnych liczb naturalnych od 1 do $n$ można obliczyć ze wzoru

$$S = \frac{1}{2}n(n+1)$$

Uzupełnij zdania. Wybierz odpowiedź spośród oznaczonych literami A i B oraz odpowiedź spośród oznaczonych literami C i D.

Suma stu kolejnych liczb naturalnych od 1 do 100 jest równa ......
A) 5001 B) 5050

Wzór na sumę $S$ po poprawnym przekształceniu ma postać ......
C) $S = \frac{1}{2}n^2 + 1$ D) $S = \frac{1}{2}n^2 + \frac{1}{2}n$'
where source_id = 'e8-2026-maj-z08';

update public.zadania set
  tresc = 'Dany jest trójkąt równoboczny o boku długości 2 cm.

Oceń prawdziwość podanych zdań. Wybierz P, jeśli zdanie jest prawdziwe, albo F - jeśli jest fałszywe.

| | P | F |
|---|---|---|
| Wysokość tego trójkąta jest równa $\sqrt{3}$ cm. | P | F |
| Pole tego trójkąta jest równe $\sqrt{3}$ cm$^2$. | P | F |'
where source_id = 'e8-2026-maj-z10';

update public.zadania set
  tresc = 'W kartezjańskim układzie współrzędnych $(x,y)$ przedstawiono fragment paraboli, która jest wykresem funkcji kwadratowej $f$ (zobacz rysunek). Wierzchołek tej paraboli oraz punkty przecięcia paraboli z osiami układu współrzędnych mają obie współrzędne całkowite.

![Rysunek 1](/cke-matura/m24-maj/z14-fig1.png)

Uzupełnij poniższe zdanie. Wpisz odpowiedni przedział w wykropkowanym miejscu tak, aby zdanie było prawdziwe.

Zbiorem wszystkich rozwiązań nierówności $f(x) \ge 0$ jest przedział .................................. .',
  rozwiazanie = '1. Nierówność $f(x)\ge0$ spełniają te argumenty, dla których wykres funkcji leży na osi $Ox$ lub nad nią.
2. Z rysunku odczytujemy miejsca zerowe funkcji: $x=-2$ oraz $x=4$.
3. Ramiona paraboli są skierowane w dół, więc między miejscami zerowymi wykres leży nad osią $Ox$, a poza nimi pod osią.
4. Nierówność jest nieostra, więc miejsca zerowe też należą do zbioru rozwiązań.

Odpowiedź: $[-2, 4]$'
where source_id = 'mp-2024-cze-z14';

update public.zadania set
  tresc = 'Wysokość graniastosłupa prawidłowego sześciokątnego jest równa $6$ (zobacz rysunek). Pole podstawy tego graniastosłupa jest równe $15\sqrt3$.

![Rysunek 1](/cke-matura/m24-maj/z25-fig1.png)

Dokończ zdanie. Wybierz właściwą odpowiedź spośród podanych.

Pole jednej ściany bocznej tego graniastosłupa jest równe
A) $36\sqrt{10}$ B) $60$ C) $6\sqrt{10}$ D) $360$',
  rozwiazanie = '1. Podstawą graniastosłupa jest sześciokąt foremny o boku $a$. Składa się on z sześciu trójkątów równobocznych, więc jego pole jest równe $6\cdot\frac{a^2\sqrt3}{4}=\frac{3a^2\sqrt3}{2}$.
2. Z treści zadania $\frac{3a^2\sqrt3}{2}=15\sqrt3$. Stąd $a^2=10$, czyli $a=\sqrt{10}$.
3. Ściana boczna jest prostokątem o bokach $a=\sqrt{10}$ i $6$, więc jej pole jest równe $6\cdot\sqrt{10}=6\sqrt{10}$.

Odpowiedź: C. $6\sqrt{10}$'
where source_id = 'mp-2024-cze-z25';

update public.zadania set
  tresc = 'Wykaż, że dla każdej liczby całkowitej $n$ liczba $7n^2 + 21n$ jest podzielna przez 14.'
where source_id = 'mp-2026-maj-z07';

update public.zadania set
  rozwiazanie = '1. Wielomian jest podzielny przez dwumian $(x-2)$, więc $W(2)=0$. Obliczamy $W(2)=2\cdot8+4(m^3+2)-22-2(2m+1)=16+4m^3+8-22-4m-2=4m^3-4m$.
2. Rozwiązujemy równanie $4m^3-4m=0$, czyli $4m(m-1)(m+1)=0$. Stąd $m=0$ lub $m=1$ lub $m=-1$.
3. Reszta z dzielenia przez dwumian $(x+1)$ jest równa 6, więc $W(-1)=6$. Obliczamy $W(-1)=-2+(m^3+2)+11-2(2m+1)=m^3-4m+9$. Otrzymujemy równanie $m^3-4m+3=0$.
4. Sprawdzamy, która z liczb z kroku 2 spełnia to równanie. Dla $m=0$ lewa strona jest równa $3$, dla $m=1$ jest równa $1-4+3=0$, a dla $m=-1$ jest równa $-1+4+3=6$. Zatem $m=1$.
5. Dla $m=1$ mamy $W(x)=2x^3+3x^2-11x-6$. Dzielimy przez $(x-2)$ i otrzymujemy $W(x)=(x-2)(2x^2+7x+3)$.
6. Rozwiązujemy równanie $2x^2+7x+3=0$. Wyróżnik jest równy $\Delta=49-24=25$, więc $x_1=\frac{-7-5}{4}=-3$ oraz $x_2=\frac{-7+5}{4}=-\frac{1}{2}$.
7. Zatem $W(x)=2(x+3)\left(x+\frac{1}{2}\right)(x-2)$. Współczynnik przy $x^3$ jest dodatni, a wszystkie pierwiastki są jednokrotne, więc $W(x)\le0$ dla $x\le-3$ oraz dla $x$ od $-\frac{1}{2}$ do $2$ włącznie.

Odpowiedź: $m=1$, $x \in (-\infty, -3] \cup [-\frac{1}{2}, 2]$'
where source_id = 'mr-2019-maj-z13';

update public.zadania set
  tresc = 'Ze zbioru wszystkich liczb naturalnych czterocyfrowych losujemy jedną liczbę. Oblicz prawdopodobieństwo zdarzenia polegającego na tym, że wylosowana liczba jest podzielna przez 15, jeśli wiadomo, że jest ona podzielna przez 18.'
where source_id = 'mr-2021-maj-z09';

update public.zadania set
  rozwiazanie = '**Rozwiązanie:**

1.  Zapisujemy wyrażenie $\log_{12} 80$ w innej podstawie, wykorzystując wzór na zamianę podstawy logarytmu $\log_c b = \frac{\log_a b}{\log_a c}$. Wybieramy podstawę 4, ponieważ liczby 80 i 12 łatwo się w nią rozkłada, a także mamy dane $b = \log_4 3$.
    $\log_{12} 80 = \frac{\log_4 80}{\log_4 12}$

2.  Rozkładamy liczby 80 i 12 na czynniki, tak aby pojawiły się potęgi liczby 4 oraz liczby 5 i 3, dla których mamy dane w założeniach.
    $80 = 16 \cdot 5 = 4^2 \cdot 5$
    $12 = 4 \cdot 3$

3.  Podstawiamy rozłożone liczby do wyrażenia z kroku 1 i stosujemy wzory na logarytm iloczynu $\log_a (x \cdot y) = \log_a x + \log_a y$ oraz logarytm potęgi $\log_a (x^k) = k \log_a x$:
    $\frac{\log_4 (4^2 \cdot 5)}{\log_4 (4 \cdot 3)} = \frac{\log_4 (4^2) + \log_4 5}{\log_4 4 + \log_4 3} = \frac{2 \log_4 4 + \log_4 5}{1 + \log_4 3}$
    Ponieważ $\log_4 4 = 1$, otrzymujemy:
    $= \frac{2 \cdot 1 + \log_4 5}{1 + \log_4 3} = \frac{2 + \log_4 5}{1 + \log_4 3}$

4.  Zastępujemy $\log_4 3$ przez $b$, zgodnie z założeniem $\log_4 3 = b$.
    $= \frac{2 + \log_4 5}{1 + b}$

5.  Wyrażamy $\log_4 5$ za pomocą $a$, korzystając z założenia $\log_5 4 = a$ i wzoru na zamianę podstawy logarytmu:
    $\log_4 5 = \frac{\log_5 5}{\log_5 4} = \frac{1}{\log_5 4} = \frac{1}{a}$

6.  Podstawiamy $\frac{1}{a}$ do wyrażenia z kroku 4:
    $= \frac{2 + \frac{1}{a}}{1 + b}$

7.  Sprowadzamy licznik do wspólnego mianownika i upraszczamy wyrażenie złożone:
    $= \frac{\frac{2a}{a} + \frac{1}{a}}{1 + b} = \frac{\frac{2a+1}{a}}{1 + b} = \frac{2a+1}{a \cdot (1 + b)}$

Otrzymaliśmy wyrażenie z prawej strony tezy, co kończy dowód.

Odpowiedź: Teza została wykazana.'
where source_id = 'mr-2024-maj-z05';

commit;

-- Sprawdzenie: wynik powinien wynosić 42.
select count(*) as poprawione_zadania from public.zadania where source_id in (
  'e8-2019-maj-z02', 'e8-2019-maj-z05', 'e8-2019-maj-z10', 'e8-2020-maj-z01', 'e8-2020-maj-z03', 'e8-2020-maj-z09',
  'e8-2020-maj-z11', 'e8-2020-maj-z12', 'e8-2020-maj-z13', 'e8-2020-maj-z18', 'e8-2020-maj-z20', 'e8-2021-maj-z06',
  'e8-2021-maj-z07', 'e8-2021-maj-z08', 'e8-2021-maj-z09', 'e8-2021-maj-z11', 'e8-2021-maj-z12', 'e8-2022-maj-z02',
  'e8-2022-maj-z06', 'e8-2022-maj-z10', 'e8-2023-maj-z05', 'e8-2023-maj-z07', 'e8-2023-maj-z13', 'e8-2023-maj-z17',
  'e8-2024-maj-z04', 'e8-2024-maj-z09', 'e8-2024-maj-z13', 'e8-2024-maj-z15', 'e8-2025-maj-z01', 'e8-2025-maj-z04',
  'e8-2025-maj-z07', 'e8-2025-maj-z08', 'e8-2025-maj-z12', 'e8-2026-maj-z06', 'e8-2026-maj-z08', 'e8-2026-maj-z10',
  'mp-2024-cze-z14', 'mp-2024-cze-z25', 'mp-2026-maj-z07', 'mr-2019-maj-z13', 'mr-2021-maj-z09', 'mr-2024-maj-z05'
);
