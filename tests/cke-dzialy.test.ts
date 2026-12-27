import fs from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";
import { getAllTasks } from "@/lib/baza-zadan/catalog";
import { parseAbcd } from "@/lib/baza-zadan/cke/parse-abcd";
import { inferDzialMatura } from "@/lib/baza-zadan/cke/parse-matura-page";
import { DZIALY_MATEMATYKI } from "@/lib/baza-zadan/dzialy";
import { CATEGORY_TO_GROUP } from "@/lib/baza-zadan/sections";
import { MATURA_DIAGNOSTIC_PICKS } from "@/lib/diagnostyka";
import { bazaCategoryForCmsDzial } from "@/lib/trening/taxonomy-bridge";

type CachedTask = {
  numer: number;
  dzial?: string;
  tresc: string;
  tekst?: string;
};

const cached = ["data/cke-matura-cache", "data/cke-e8-cache"].flatMap((dir) =>
  fs
    .readdirSync(dir)
    .filter((file) => file.endsWith(".json"))
    .flatMap((file) => {
      const sheet = JSON.parse(
        fs.readFileSync(path.join(dir, file), "utf8"),
      ) as { sessionId: string; tasks: CachedTask[] };
      return sheet.tasks.map((task) => ({
        ...task,
        id: `cke-${sheet.sessionId}-z${String(task.numer).padStart(2, "0")}`,
      }));
    }),
);
const categoryById = new Map(getAllTasks().map((t) => [t.id, t.category]));

describe("inferDzialMatura", () => {
  it.each([
    ["Liczba $2\\log_3 6-\\log_3 4$ jest równa", "Logarytmy"],
    ["Cena roweru po obniżce o $15\\%$ była równa $850$ zł.", "Procenty"],
    ["Jaki procent uczniów klasy stanowią dziewczęta?", "Procenty"],
    ["Ze zbioru liczb od $1$ do $24$ losujemy jedną liczbę.", "Prawdopodobieństwo"],
    ["Ile jest wszystkich liczb naturalnych czterocyfrowych?", "Kombinatoryka"],
    ["Mediana zestawu liczb $4,8,21,a,16,25$ jest równa $14$.", "Statystyka"],
    ["Dany jest stożek o wysokości $4$ i średnicy podstawy $12$.", "Geometria"],
    ["Kąt $\\alpha$ jest ostry i $\\operatorname{tg}\\alpha=\\frac{2}{3}$.", "Trygonometria"],
    ["W ciągu arytmetycznym $(a_n)$ dane są: $a_1=5$, $a_2=11$.", "Ciągi"],
    ["Liczba $\\sqrt[3]{54}-\\sqrt[3]{2}$ jest równa", "Pierwiastki"],
    ["Wykaż, że dla każdej liczby $x$ prawdziwa jest nierówność $x^2+1>0$.", "Równania"],
  ])("%s → %s", (tresc, dzial) => {
    expect(inferDzialMatura(tresc)).toBe(dzial);
  });

  it("nie myli „w ciągu 40 minut” z ciągiem liczbowym", () => {
    expect(inferDzialMatura("Ala pokonała całą drogę w ciągu 40 minut.")).not.toBe(
      "Ciągi",
    );
  });

  it("nie bierze działu z adresu rysunku", () => {
    expect(inferDzialMatura("![Wykres funkcji](/cke/log-1.png) Oblicz $2+2$.")).toBe(
      "Arytmetyka",
    );
  });

  it("zgadza się ze sprawdzonymi działami w co najmniej 85% zadań", () => {
    const hits = cached.filter(
      (task) =>
        inferDzialMatura(parseAbcd(task.tekst ?? task.tresc).prompt) === task.dzial,
    ).length;
    expect(hits / cached.length).toBeGreaterThanOrEqual(0.85);
  });
});

describe("działy archiwum CKE", () => {
  it("każde zadanie w cache ma zapisany poprawny dział", () => {
    const missing = cached.filter(
      (task) => !(DZIALY_MATEMATYKI as readonly string[]).includes(task.dzial ?? ""),
    );
    expect(missing.map((task) => task.id)).toEqual([]);
  });

  it("wygenerowane archiwum jest zgodne z cache", () => {
    const stale = cached.filter(
      (task) =>
        categoryById.has(task.id) &&
        categoryById.get(task.id) !== bazaCategoryForCmsDzial(task.dzial!),
    );
    expect(stale.map((task) => task.id)).toEqual([]);
  });

  it.each([
    ["cke-m18-maj-z01", "logarytmy"],
    ["cke-m22-maj-z04", "procenty"],
    ["cke-m16-maj-z23", "geometria"],
    ["cke-m16-maj-z17", "trygonometria"],
    ["cke-m25-maj-z28", "statystyka"],
    ["cke-m19-maj-z24", "statystyka"],
    ["cke-m23-maj-z17", "ciagi"],
  ])("%s jest w dziale %s", (id, category) => {
    expect(categoryById.get(id)).toBe(category);
  });

  it("pytania diagnozy maturalnej mają ten sam dział co w bazie", () => {
    for (const { taskId, category } of MATURA_DIAGNOSTIC_PICKS) {
      expect(categoryById.get(taskId), taskId).toBe(category);
    }
  });

  it("statystyka i prawdopodobieństwo mają własną grupę w katalogu", () => {
    expect(CATEGORY_TO_GROUP.statystyka).toBe("statystyka");
  });
});
