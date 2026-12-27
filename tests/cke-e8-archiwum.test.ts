import fs from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";
import { getAllTasks, getTasksForPath } from "@/lib/baza-zadan/catalog";
import { parseAbcd } from "@/lib/baza-zadan/cke/parse-abcd";

type CachedTask = {
  numer: number;
  tresc: string;
  tekst?: string;
  schemat?: string;
  rozwiazanie: string;
};

const CACHE_DIR = "data/cke-e8-cache";

const cached = fs
  .readdirSync(CACHE_DIR)
  .filter((file) => file.endsWith(".json"))
  .flatMap((file) => {
    const sheet = JSON.parse(
      fs.readFileSync(path.join(CACHE_DIR, file), "utf8"),
    ) as { sessionId: string; typ: string; tasks: CachedTask[] };
    return sheet.tasks.map((task) => ({
      ...task,
      typ: sheet.typ,
      id: `cke-${sheet.sessionId}-z${String(task.numer).padStart(2, "0")}`,
    }));
  });

const byId = new Map(getAllTasks().map((task) => [task.id, task]));

/** Klucz CKE dla wersji X: pierwsza kolumna po nagłówku „wersja Y”. */
function officialKey(schemat = ""): string | null {
  return schemat.match(/wersja Y\s+([A-F]{1,2}|[PF]{2})\s/)?.[1] ?? null;
}

describe("zadania ósmoklasisty z arkuszy CKE", () => {
  const e8Ids = cached
    .filter((task) => task.typ === "egzamin-8" && byId.has(task.id))
    .map((task) => task.id);

  it("są w bazie szkoły podstawowej, a nie w średniej", () => {
    const sp = new Set(getTasksForPath("sp").map((task) => task.id));
    const srednia = new Set(getTasksForPath("srednia").map((task) => task.id));
    expect(e8Ids.length).toBeGreaterThan(150);
    expect(e8Ids.filter((id) => !sp.has(id))).toEqual([]);
    expect(e8Ids.filter((id) => srednia.has(id))).toEqual([]);
  });

  it("zadania maturalne zostają w szkole średniej", () => {
    const sp = getTasksForPath("sp").filter(
      (task) => task.id.startsWith("cke-") && task.examSource?.kind === "matura",
    );
    expect(sp).toEqual([]);
  });

  it("odpowiedzi zadań zamkniętych zgadzają się z kluczem CKE", () => {
    let checked = 0;
    const wrong: string[] = [];
    for (const task of cached) {
      const key = officialKey(task.schemat);
      const built = byId.get(task.id);
      if (!built || built.choices.length < 2 || !key || !/^[A-D]$/.test(key)) continue;
      checked += 1;
      if ("ABCD"[built.correctIndex] !== key) wrong.push(`${task.id}: klucz ${key}`);
    }
    expect(checked).toBeGreaterThan(20);
    expect(wrong).toEqual([]);
  });

  // Klucz przepisany z zasad oceniania CKE - w tych zadaniach odpowiedź była błędna.
  it.each([
    ["cke-e8-2020-maj-z09", "C"],
    ["cke-e8-2022-maj-z10", "B"],
    ["cke-e8-2024-maj-z13", "B"],
  ])("%s ma odpowiedź %s", (id, letter) => {
    expect("ABCD"[byId.get(id)!.correctIndex]).toBe(letter);
  });

  it.each([
    ["cke-e8-2023-maj-z13", "P, P"],
    ["cke-e8-2025-maj-z12", "F, P"],
    ["cke-e8-2021-maj-z08", "B. nieparzysta, C. 1"],
  ])("%s ma rozwiązanie „%s”", (id, answer) => {
    expect(byId.get(id)!.explanation).toBe(answer);
  });
});

describe("poprawki archiwum CKE", () => {
  it("nie pokazuje drugi raz arkusza z maja 2024 jako czerwca", () => {
    expect(getAllTasks().some((task) => task.id.startsWith("cke-mp-2024-cze-"))).toBe(
      false,
    );
  });

  it("maj 2023 zadania 1 i 8 mają odpowiedź zgodną ze skanem", () => {
    expect(byId.get("cke-m23-maj-z01")!.correctIndex).toBe(1);
    expect(byId.get("cke-m23-maj-z01")!.choices[1]).toContain("1{,}5");
    expect(byId.get("cke-m23-maj-z08")!.correctIndex).toBe(0);
    expect(byId.get("cke-m23-maj-z08")!.prompt).toContain("(x+1)");
    expect(byId.get("cke-m23-maj-z08")!.prompt).not.toContain("2x^2=2");
  });

  it("arkusz rozszerzony 2026 ma 50 punktów, w tym 7 za ostatnie zadanie", () => {
    const last = byId.get("cke-mr-2026-maj-z12");
    expect(last?.points).toBe(7);
  });

  it("arkusz przykładowy 2015 ma oficjalną punktację CKE", () => {
    expect(byId.get("cke-m15-przykladowa-z24")?.points).toBe(2);
    expect(byId.get("cke-m15-przykladowa-z32")?.points).toBe(5);
    expect(byId.get("cke-m15-przykladowa-z33")?.points).toBe(4);
    const sheet = [...byId.values()].filter((task) =>
      task.id.startsWith("cke-m15-przykladowa-"),
    );
    expect(sheet).toHaveLength(33);
    expect(sheet.reduce((sum, task) => sum + (task.points ?? 0), 0)).toBe(50);
  });
});

describe("kompletność treści z arkuszy CKE", () => {
  it("zadania 8 i 9 z maja 2021 zawierają wzory, a zadanie 7 już ich nie ma", () => {
    for (const numer of ["08", "09"]) {
      expect(byId.get(`cke-e8-2021-maj-z${numer}`)!.prompt).toContain("$c=2n^2+2n+1$");
    }
    expect(byId.get("cke-e8-2021-maj-z07")!.prompt).not.toContain("pitagorejskimi");
  });

  it("zadanie bez jednego klucza pokazuje wszystkie opcje w treści", () => {
    const cut = cached.filter((task) => {
      const built = byId.get(task.id);
      if (!built || built.choices.length > 1) return false;
      const { hasChoices } = parseAbcd(task.tekst ?? task.tresc);
      return hasChoices && !/A\)[\s\S]*B\)[\s\S]*C\)[\s\S]*D\)/.test(built.prompt);
    });
    expect(cut.map((task) => task.id)).toEqual([]);
  });

  it("rozwiązania nie zgadują treści i nie powołują się na klucz", () => {
    const guess =
      /schemat\w* oceniania \(odpowied|oficjaln\w+ schemat|brakujący fragment|założyć kontekst|założonymi na podstawie|dostarczonego obrazu|\*Korekta|przykładu CKE|jak wskazuje schemat/i;
    const bad = cached.filter((task) => guess.test(task.rozwiazanie));
    expect(bad.map((task) => task.id)).toEqual([]);
  });
});
