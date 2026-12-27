import { describe, expect, it } from "vitest";
import {
  buildDiagnosticResult,
  getWeakCategories,
  selectDiagnosticTasks,
} from "@/lib/diagnostyka";
import { diagnosticTopicFor } from "@/lib/diagnostyka-topics";
import { getTasksForPath } from "@/lib/baza-zadan/catalog";
import type { Task } from "@/lib/baza-zadan/types";

function task(overrides: Partial<Task> & Pick<Task, "id" | "category">): Task {
  return {
    title: overrides.id,
    difficulty: "latwy",
    forPaths: ["sp"],
    prompt: "2 + 2 = ?",
    choices: ["4", "5"],
    correctIndex: 0,
    explanation: "",
    ...overrides,
  };
}

describe("selectDiagnosticTasks", () => {
  it("bierze po jednym zadaniu z działu i pomija trudne, obrazkowe i ogólne", () => {
    const tasks: Task[] = [
      task({ id: "a1", category: "arytmetyka" }),
      task({ id: "a2", category: "arytmetyka", difficulty: "sredni" }),
      task({ id: "b1", category: "ulamki" }),
      task({ id: "hard", category: "procenty", difficulty: "trudny" }),
      task({ id: "image", category: "geometria", prompt: "![rysunek](/x.png)" }),
      task({ id: "generic", category: "matura" }),
    ];

    const selected = selectDiagnosticTasks(tasks);
    expect(selected.map((item) => item.id)).toEqual(["a1", "b1"]);
  });
});

describe("buildDiagnosticResult", () => {
  it("liczy wynik ogólny i per dział", () => {
    const tasks = selectDiagnosticTasks([
      task({ id: "a1", category: "arytmetyka" }),
      task({ id: "b1", category: "ulamki" }),
    ]);

    const result = buildDiagnosticResult(
      "sp",
      tasks,
      { a1: true, b1: false },
      new Date("2026-11-16T12:00:00.000Z"),
    );

    expect(result.total).toBe(2);
    expect(result.correct).toBe(1);
    expect(result.completedAt).toBe("2026-11-16T12:00:00.000Z");
    expect(result.categories).toEqual([
      { category: "arytmetyka", label: "Arytmetyka", correct: 1, total: 1 },
      { category: "ulamki", label: "Ułamki", correct: 0, total: 1 },
    ]);
  });
});

describe("getWeakCategories", () => {
  it("nie wskazuje niczego, gdy wszystkie odpowiedzi są poprawne", () => {
    expect(
      getWeakCategories({
        categories: [
          { category: "arytmetyka", label: "Arytmetyka", correct: 1, total: 1 },
          { category: "ulamki", label: "Ułamki", correct: 1, total: 1 },
        ],
      }),
    ).toEqual([]);
  });

  it("zwraca tylko działy z błędami, od najsłabszego, z zachowaniem kolejności przy remisie", () => {
    const weak = getWeakCategories({
      categories: [
        { category: "arytmetyka", label: "Arytmetyka", correct: 1, total: 2 },
        { category: "ulamki", label: "Ułamki", correct: 1, total: 1 },
        { category: "procenty", label: "Procenty", correct: 0, total: 1 },
        { category: "potegi", label: "Potęgi", correct: 0, total: 1 },
      ],
    });
    expect(weak.map((item) => item.category)).toEqual([
      "procenty",
      "potegi",
      "arytmetyka",
    ]);
  });
});

describe("diagnosticTopicFor", () => {
  it.each(["sp", "srednia"] as const)(
    "każdy dział z diagnozy (%s) prowadzi do istniejącego tematu",
    (path) => {
      const tasks = selectDiagnosticTasks(getTasksForPath(path));
      expect(tasks.length).toBeGreaterThan(0);
      for (const item of tasks) {
        expect(diagnosticTopicFor(path, item.category), item.category).not.toBeNull();
      }
    },
  );

  it("buduje link do tematu właściwego egzaminu", () => {
    expect(diagnosticTopicFor("sp", "procenty")).toEqual({
      href: "/trening/egzamin-osmoklasisty/liczby/procenty",
      name: "Procenty",
    });
    expect(diagnosticTopicFor("srednia", "procenty")).toEqual({
      href: "/trening/matura/liczby_rzeczywiste/procenty",
      name: "Procenty i proporcje",
    });
  });

  it.each(["logarytmy", "ciagi", "trygonometria", "ulamki"] as const)(
    "obsługuje na maturze także dział %s, którego dziś nie ma w pytaniach",
    (category) => {
      expect(diagnosticTopicFor("srednia", category)).not.toBeNull();
    },
  );

  it("zwraca null dla działu spoza zakresu egzaminu", () => {
    expect(diagnosticTopicFor("sp", "logarytmy")).toBeNull();
  });
});
