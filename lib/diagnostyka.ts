import { CATEGORY_LABELS } from "@/lib/baza-zadan/labels";
import type { Task, TaskCategory } from "@/lib/baza-zadan/types";
import type { LearningPath } from "@/lib/learning-path";

/** Jedno pytanie diagnozy - bez rozwiązania i bez pełnej treści odpowiedzi. */
export type DiagnosticTask = {
  id: string;
  category: TaskCategory;
  categoryLabel: string;
  prompt: string;
  choices: string[];
  correctIndex: number;
};

export type DiagnosticCategoryScore = {
  category: TaskCategory;
  label: string;
  correct: number;
  total: number;
};

export type DiagnosticResult = {
  path: LearningPath;
  completedAt: string;
  total: number;
  correct: number;
  categories: DiagnosticCategoryScore[];
};

export const DIAGNOSTIC_STORAGE_KEY = "szybka-matma-diagnostic-result";
export const DIAGNOSTIC_EVENT = "szybka-matma-diagnostic-change";

let cachedRaw: string | null | undefined;
let cachedResult: DiagnosticResult | null = null;

const CATEGORY_ORDER: TaskCategory[] = [
  "arytmetyka",
  "ulamki",
  "procenty",
  "potegi",
  "pierwiastki",
  "algebra",
  "rownania",
  "funkcje",
  "geometria",
  "ciagi",
  "trygonometria",
  "logarytmy",
];

const DIFFICULTY_RANK: Record<Task["difficulty"], number> = {
  latwy: 0,
  sredni: 1,
  trudny: 2,
};

function hasImage(value: string): boolean {
  return value.includes("![");
}

function toDiagnosticTask(
  task: Task,
  category: TaskCategory = task.category,
): DiagnosticTask {
  return {
    id: task.id,
    category,
    categoryLabel: CATEGORY_LABELS[category],
    prompt: task.prompt,
    choices: [...task.choices],
    correctIndex: task.correctIndex,
  };
}

/**
 * Wybiera po jednym zadaniu z każdego działu (max 8). Celowo pomija zadania
 * trudne, obrazkowe i kategorie ogólne `matura`/`egzamin-8`, żeby diagnoza
 * była krótka i mierzalna.
 */
export function selectDiagnosticTasks(
  tasks: readonly Task[],
  limit = 8,
): DiagnosticTask[] {
  const byCategory = new Map<TaskCategory, Task[]>();

  for (const task of tasks) {
    if (task.choices.length < 2) continue;
    if (task.correctIndex < 0 || task.correctIndex >= task.choices.length) continue;
    if (task.difficulty === "trudny") continue;
    if (task.category === "matura" || task.category === "egzamin-8") continue;
    if (hasImage(task.prompt) || task.choices.some(hasImage)) continue;

    const list = byCategory.get(task.category) ?? [];
    list.push(task);
    byCategory.set(task.category, list);
  }

  const selected: DiagnosticTask[] = [];
  for (const category of CATEGORY_ORDER) {
    if (selected.length >= limit) break;
    const candidates = byCategory.get(category);
    if (!candidates || candidates.length === 0) continue;

    const task = [...candidates].sort(
      (a, b) =>
        DIFFICULTY_RANK[a.difficulty] - DIFFICULTY_RANK[b.difficulty] ||
        a.title.localeCompare(b.title, "pl"),
    )[0]!;

    selected.push(toDiagnosticTask(task));
  }

  return selected;
}

/**
 * Pytania diagnozy maturalnej, po jednym na dział, wybrane ręcznie z arkuszy CKE.
 *
 * Automat się tu nie sprawdza: w wielu działach brałby najprostsze zadania
 * treningowe zamiast maturalnych.
 * Tematy w `diagnostyka-topics.ts` odpowiadają treści tych pytań.
 */
export const MATURA_DIAGNOSTIC_PICKS: readonly {
  category: TaskCategory;
  taskId: string;
}[] = [
  { category: "procenty", taskId: "cke-m18-maj-z04" },
  { category: "logarytmy", taskId: "cke-m23-przykladowa-z02" },
  { category: "algebra", taskId: "cke-m24-maj-z05" },
  { category: "rownania", taskId: "cke-m23-maj-z08" },
  { category: "funkcje", taskId: "cke-m18-maj-z10" },
  { category: "ciagi", taskId: "cke-m22-maj-z14" },
  { category: "trygonometria", taskId: "cke-m19-maj-z13" },
  { category: "geometria", taskId: "cke-m22-maj-z19" },
];

/**
 * Pytania diagnozy dla ścieżki: ręczny zestaw na maturę, automat dla SP.
 *
 * Automat pomija archiwum CKE (`cke-*`). Każde zamknięte zadanie z arkusza ma tam
 * poziom „łatwy”, więc wypierałoby krótkie pytania z poszczególnych działów.
 */
export function getDiagnosticTasks(
  path: LearningPath,
  tasks: readonly Task[],
): DiagnosticTask[] {
  if (path === "sp") {
    return selectDiagnosticTasks(tasks.filter((task) => !task.id.startsWith("cke-")));
  }

  const byId = new Map(tasks.map((task) => [task.id, task]));
  return MATURA_DIAGNOSTIC_PICKS.flatMap(({ category, taskId }) => {
    const task = byId.get(taskId);
    return task ? [toDiagnosticTask(task, category)] : [];
  });
}

export function buildDiagnosticResult(
  path: LearningPath,
  tasks: readonly DiagnosticTask[],
  answers: Readonly<Record<string, boolean>>,
  completedAt: Date = new Date(),
): DiagnosticResult {
  const categories = new Map<
    TaskCategory,
    { label: string; correct: number; total: number }
  >();
  let correct = 0;

  for (const task of tasks) {
    const isCorrect = answers[task.id] === true;
    if (isCorrect) correct += 1;
    const entry = categories.get(task.category) ?? {
      label: task.categoryLabel,
      correct: 0,
      total: 0,
    };
    entry.total += 1;
    if (isCorrect) entry.correct += 1;
    categories.set(task.category, entry);
  }

  return {
    path,
    completedAt: completedAt.toISOString(),
    total: tasks.length,
    correct,
    categories: [...categories.entries()].map(([category, value]) => ({
      category,
      ...value,
    })),
  };
}

/**
 * Działy z co najmniej jednym błędem, od najsłabszego. Przy remisie zostaje
 * kolejność pytań. Pusta lista oznacza, że nie ma czego wskazać do powtórki.
 */
export function getWeakCategories(
  result: Pick<DiagnosticResult, "categories">,
): DiagnosticCategoryScore[] {
  return result.categories
    .filter((item) => item.total > 0 && item.correct < item.total)
    .sort((a, b) => a.correct / a.total - b.correct / b.total);
}

export function saveDiagnosticResult(result: DiagnosticResult): void {
  if (typeof window === "undefined") return;
  try {
    const raw = JSON.stringify(result);
    window.localStorage.setItem(DIAGNOSTIC_STORAGE_KEY, raw);
    cachedRaw = raw;
    cachedResult = result;
    window.dispatchEvent(new Event(DIAGNOSTIC_EVENT));
  } catch {
    /* ignore */
  }
}

function parseDiagnosticResult(raw: string | null): DiagnosticResult | null {
  if (!raw) return null;
  try {
    const parsed = JSON.parse(raw) as DiagnosticResult;
    if (
      typeof parsed?.total !== "number" ||
      typeof parsed?.correct !== "number" ||
      !Array.isArray(parsed?.categories)
    ) {
      return null;
    }
    return parsed;
  } catch {
    return null;
  }
}

/** Snapshot dla `useSyncExternalStore` - stabilny, dopóki localStorage się nie zmieni. */
export function getDiagnosticSnapshot(): DiagnosticResult | null {
  if (typeof window === "undefined") return null;
  try {
    const raw = window.localStorage.getItem(DIAGNOSTIC_STORAGE_KEY);
    if (raw === cachedRaw) return cachedResult;
    cachedRaw = raw;
    cachedResult = parseDiagnosticResult(raw);
    return cachedResult;
  } catch {
    return null;
  }
}

export function subscribeDiagnostic(onChange: () => void): () => void {
  if (typeof window === "undefined") return () => {};
  window.addEventListener(DIAGNOSTIC_EVENT, onChange);
  window.addEventListener("storage", onChange);
  return () => {
    window.removeEventListener(DIAGNOSTIC_EVENT, onChange);
    window.removeEventListener("storage", onChange);
  };
}

export function loadDiagnosticResult(): DiagnosticResult | null {
  return getDiagnosticSnapshot();
}

