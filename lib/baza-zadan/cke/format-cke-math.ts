/**
 * Normalizacja treści zadań CKE do Markdown + LaTeX (KaTeX).
 *
 * Arkusze z OCR/HTML mają:
 *   - litery matematyczne Unicode (𝐴, 𝑥, 𝑷),
 *   - rozstrzelone nawiasy `f( x )`, potęgi `x 2`, indeksy `a 1`,
 *   - symbole ≤ ≥ − bez `$...$`,
 *   - czasem urwany HTML (czyszczone w cleanCkeTaskMarkup).
 *
 * Funkcja jest defensywna: nie rusza istniejących `$...$` / `$$...$$`
 * ani markdownowych obrazków i nie wciąga liter z polskich słów.
 */

import { cleanCkeTaskMarkup } from "@/lib/baza-zadan/cke/parse-abcd";

const IMG_PLACEHOLDER = "\uE000CKEIMG";
const MATH_PLACEHOLDER = "\uE000CKEMATH";
const SQRT_PLACEHOLDER = "\uE000CKESQRT";

const MATH_SPLIT = /(\$\$[\s\S]+?\$\$|\$[^$\n]+\$)/;

/** \frac{a}{b} z jednym poziomem zagnieżdżenia, np. \frac{1}{2^{3}}. */
const FRAC_PATTERN =
  String.raw`\\frac\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}`;

/** Stosuje transformację tylko do tekstu poza `$...$` / `$$...$$`. */
function mapOutsideMath(text: string, fn: (plain: string) => string): string {
  return text
    .split(MATH_SPLIT)
    .map((part, i) => (i % 2 === 1 ? part : fn(part)))
    .join("");
}

/** Normalizacja NFKC bez spłaszczania indeksów górnych (cm², m³ zostają). */
function normalizeKeepSuperscripts(text: string): string {
  return Array.from(text)
    .map((ch) => (/[²³¹⁰⁴-⁹]/.test(ch) ? ch : ch.normalize("NFKC")))
    .join("");
}

const SUPERSCRIPT_DIGITS: Record<string, string> = {
  "⁰": "0",
  "¹": "1",
  "²": "2",
  "³": "3",
  "⁴": "4",
  "⁵": "5",
  "⁶": "6",
  "⁷": "7",
  "⁸": "8",
  "⁹": "9",
  "⁻": "-",
  "⁺": "+",
};

const SUBSCRIPT_DIGITS: Record<string, string> = {
  "₀": "0",
  "₁": "1",
  "₂": "2",
  "₃": "3",
  "₄": "4",
  "₅": "5",
  "₆": "6",
  "₇": "7",
  "₈": "8",
  "₉": "9",
  "₋": "-",
  "₊": "+",
};

function scriptToLatex(
  chars: string,
  map: Record<string, string>,
): string {
  return Array.from(chars)
    .map((ch) => map[ch] ?? ch)
    .join("");
}

/**
 * Potęgi i indeksy Unicode (x², 2⁻³, a₁) zamieniamy na LaTeX jeszcze przed
 * normalizacją NFKC, bo ona rozkłada superscript minus. Jednostki (cm², m³)
 * zostają bez zmian, żeby nie zamieniać ich w osobne wyspy KaTeX.
 */
function latexifyUnicodeScripts(text: string): string {
  if (!/[⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺₀₁₂₃₄₅₆₇₈₉₋₊]/.test(text)) return text;

  const letters = String.raw`A-Za-zĄąĆćĘęŁłŃńÓóŚśŹźŻż`;

  return text
    .replace(/(\d)([⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺]+)/g, (_m, base: string, script: string) =>
      `${base}^{${scriptToLatex(script, SUPERSCRIPT_DIGITS)}}`,
    )
    .replace(/\)([⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺]+)/g, (_m, script: string) =>
      `)^{${scriptToLatex(script, SUPERSCRIPT_DIGITS)}}`,
    )
    .replace(
      new RegExp(
        `(?<![${letters}])([${letters}])([⁰¹²³⁴⁵⁶⁷⁸⁹⁻⁺]+)`,
        "g",
      ),
      (_m, base: string, script: string) =>
        `${base}^{${scriptToLatex(script, SUPERSCRIPT_DIGITS)}}`,
    )
    .replace(
      new RegExp(
        `(?<![${letters}])([${letters}])([₀₁₂₃₄₅₆₇₈₉₋₊]+)`,
        "g",
      ),
      (_m, base: string, script: string) =>
        `${base}_{${scriptToLatex(script, SUBSCRIPT_DIGITS)}}`,
    );
}

/** Litery, dla których `x 2` traktujemy jako potęgę. */
const POWER_BASES = new Set(["x", "y", "z", "m", "n", "t", "r", "k"]);

/** Litery, dla których `a 1` / `a n` traktujemy jako indeks dolny. */
const SUB_BASES = new Set([
  "a",
  "b",
  "c",
  "d",
  "p",
  "q",
  "s",
  "S",
  "u",
  "v",
  "w",
]);

function protectSegments(
  text: string,
  pattern: RegExp,
  prefix: string,
): { text: string; parts: string[] } {
  const parts: string[] = [];
  const out = text.replace(pattern, (match) => {
    const i = parts.length;
    parts.push(match);
    return `${prefix}${i}\uE001`;
  });
  return { text: out, parts };
}

function restoreSegments(
  text: string,
  parts: string[],
  prefix: string,
): string {
  return text.replace(
    new RegExp(`${prefix}(\\d+)\uE001`, "g"),
    (_m, i: string) => parts[Number(i)] ?? "",
  );
}

function oddDollarBefore(whole: string, offset: number): boolean {
  const before = whole.slice(0, offset);
  return ((before.match(/\$/g) ?? []).length) % 2 === 1;
}

function normalizeUnicodeMath(text: string): string {
  return normalizeKeepSuperscripts(text)    .replace(/ƒ/g, "f")
    .replace(/⁄/g, "/")
    .replace(/[−–-]/g, "-")
    .replace(/[∡∠]/g, "\\angle ")
    // Stopnie przed owijaniem, żeby weszły do wyspy matematycznej.
    .replace(/(\d)\s*°/g, "$1^{\\circ}")
    // Sklejony OCR: "≥ 0z niewiadomą" → "≥ 0 z niewiadomą"
    .replace(/([=<>≤≥])\s*(-?\d+)([a-ząćęłńóśźż])/gi, "$1 $2 $3");
}

/** Zacieśnia typowe rozstrzelone fragmenty OCR. */
function compactSpacedMath(text: string): string {
  let out = text;

  // ( a n ) → (a_n), ale tylko krótkie indeksy - nie ruszamy "(z definicji)".
  out = out.replace(
    /\(\s*([a-zA-Z])\s+([a-zA-Z0-9]{1,2})\s*\)/g,
    (_m, base: string, idx: string) => `(${base}_{${idx}})`,
  );

  // f( x ) / g ( x ) → f(x)
  out = out.replace(
    /\b([a-zA-Z])\s*\(\s*([a-zA-Z0-9+\-]+)\s*\)/g,
    (_m, f: string, x: string) => `${f}(${x})`,
  );

  // ( x + 3 ) → (x+3) tylko spacje przy krawędzi nawiasu
  out = out.replace(/\(\s+/g, "(").replace(/\s+\)/g, ")");

  // | AB |
  out = out.replace(/\|\s*([A-Za-z]{1,6})\s*\|/g, (_m, seg: string) => `|${seg}|`);

  // Potęgi ASCII: a^2 → a^{2}
  out = out.replace(/\b([a-zA-Z])\^(\d+)\b/g, "$1^{$2}");

  // 3a 2 → 3a^{2} (litera sklejona ze współczynnikiem → potęga, nie indeks)
  out = out.replace(
    /(\d)([a-zA-Z])\s+(\d+)\b/g,
    (_m, coeff: string, base: string, exp: string) =>
      `${coeff}${base}^{${exp}}`,
  );

  // Potęgi / indeksy: x 2, a 4 (tylko samotna litera - nie środek polskiego słowa)
  out = out.replace(
    /(?<![A-Za-zĄąĆćĘęŁłŃńÓóŚśŹźŻż])([a-zA-Z])[^\S\n]+(\d+)(?![A-Za-zĄąĆćĘęŁłŃńÓóŚśŹźŻż])/g,
    (full, base: string, exp: string, offset: number, whole: string) => {
      // „w 200-gramowych opakowaniach” to zwykły tekst, a nie indeks w_{200}.
      if (/^-[a-ząćęłńóśźż]{2}/i.test(whole.slice(offset + full.length))) return full;
      if (base === "z") {
        // „z 150” bywa zwykłym polskim tekstem - wymagamy operatora matematycznego w pobliżu.
        const before = whole.slice(0, offset);
        const after = whole.slice(offset + full.length);
        const hasMathContext =
          /[A-Za-z0-9)]\s*[=+\-*/×·÷<>≤≥]\s*$/.test(before) ||
          /^\s*(?:[=<>≤≥]|[+*/×·÷-]\s*(?:\\(?:frac|sqrt|times|cdot)|\d|[A-Za-z](?![A-Za-zĄąĆćĘęŁłŃńÓóŚśŹźŻż])|\())/.test(after);
        if (!hasMathContext) return full;
      }
      if (POWER_BASES.has(base)) return `${base}^{${exp}}`;
      if (SUB_BASES.has(base) || SUB_BASES.has(base.toLowerCase())) {
        const before = whole.slice(0, offset);
        const after = whole.slice(offset + full.length);
        const hasMathContext =
          /[=+\-*/×·÷<>(]\s*$/.test(before) ||
          /^\s*[=+\-*/×·÷<>),.;:\]]/.test(after);
        if (!hasMathContext) return full;
        return `${base}_{${exp}}`;
      }
      return full;
    },
  );

  // a n / a k - bez litery „i” (polskie „a i b” = „a oraz b”; „a kąt” nie jest indeksem)
  out = out.replace(
    /(?<![\p{L}\d])([abcpqsS])\s+([nkm])(?![\p{L}\d])/gu,
    (_m, base: string, idx: string) => `${base}_{${idx}}`,
  );

  // sin50° / cos 20 → sin 50 / cos 20 (żeby weszło do jednej wyspy z °)
  out = out.replace(
    /\b(sin|cos|tg|ctg|log|ln)\s*(\d+)/gi,
    (_m, fn: string, n: string) => `${fn} ${n}`,
  );

  // sin 2 20° → sin^{2} 20° (OCR potęgi funkcji trygonometrycznej)
  out = out.replace(
    /\b(sin|cos|tg|ctg)\s+2\s+(\d+(?:\^\{\\circ\})?)/gi,
    (_m, fn: string, rest: string) => `${fn}^{2} ${rest}`,
  );

  // Współczynnik: 2 x → 2x, tylko gdy dalej operator/koniec (nie "0 z niewiadomą")
  out = out.replace(
    /\b(\d+)\s+([a-zA-Z](?:_\{[^}]+\}|\^\{[^}]+\})?)(?=\s*[+\-=<>≤≥).,]|\s*$)/g,
    (full, n: string, v: string, offset: number, whole: string) =>
      // „210 m.” to jednostka - spacja zostaje.
      /^[mglsht]$/.test(v) && /^(?:[.,)]|\s*$)/.test(whole.slice(offset + full.length))
        ? full
        : `${n}${v}`,
  );

  // Znak przy liczbie: "- 1" → "-1" (tylko unarny minus przed cyfrą)
  // Nie dotyka punktorów listy markdown ("- 2 jajka" na początku linii).
  out = out.replace(/(^|[=<>+\-(\s])-\s+(\d)/g, (m, pre: string, d: string, off: number, s: string) => {
    const start = off + pre.length;
    const lineStart = s.lastIndexOf("\n", start - 1) + 1;
    if (/^[ \t]*$/.test(s.slice(lineStart, start))) return m;
    return `${pre}-${d}`;
  });

  // 4 / 7 → \frac{4}{7} (tylko czyste ułamki liczbowe, także z potęgą mianownika)
  out = out.replace(
    /(?<![$√])(?<![·×]\s?)\b(\d+)\s*\/\s*(\d+)(\^\{[^}]+\})?(?!\d)(?!\$)/g,
    (_m, a: string, b: string, exp: string | undefined) =>
      `\\frac{${a}}{${b}${exp ?? ""}}`,
  );

  return out;
}

/** Skleja sąsiednie wyspy `$a$ $b$` / `$a$$b$` w jedno `$a b$`. */
function mergeAdjacentMath(text: string): string {
  let out = text;
  for (let i = 0; i < 6; i++) {
    const next = out.replace(/\$([^$]+?)\$\s*\$([^$]+?)\$/g, (_m, a: string, b: string) => {
      const left = a.trim();
      const right = b.trim();
      // Sklejaj tylko gdy prawa strona to kontynuacja matematyki.
      if (!/^([=<>+\-\\|(a-zA-Z0-9α-ω]|\\le|\\ge|\\frac|\\times|\\cdot)/.test(right)) {
        return `$${left}$ $${right}$`;
      }
      const joiner =
        /[+\-=*/<>|(]$/.test(left) || /^[+\-=*/<>|(\\)]/.test(right) ? "" : " ";
      return `$${left}${joiner}${right}$`;
    });
    if (next === out) break;
    out = next;
  }
  return out;
}

function latexifySymbols(expr: string): string {
  // Potęgi i indeksy chronimy przed regulami spacji, inaczej "-3" w x^{-3}
  // zmienia się w "x^{ - 3}".
  const scripts: string[] = [];
  const protectedExpr = expr.replace(
    /([\^_])\{([^{}]*)\}/g,
    (_m, operator: string, body: string) => {
      scripts.push(`${operator}{${body}}`);
      return `\uE010${scripts.length - 1}\uE011`;
    },
  );

  const out = protectedExpr
    .replace(/≤/g, "\\le ")
    .replace(/≥/g, "\\ge ")
    .replace(/≠/g, "\\ne ")
    .replace(/≈/g, "\\approx ")
    .replace(/×/g, "\\times ")
    .replace(/·/g, "\\cdot ")
    .replace(/÷/g, "\\div ")
    .replace(/±/g, "\\pm ")
    .replace(/∞/g, "\\infty ")
    .replace(/√\s*/g, "\\sqrt")
    .replace(/°/g, "^{\\circ}")
    .replace(/\b(sin|cos|tg|ctg|log|ln)(?=[\\(^(\sα-ωa-zA-Z0-9])/g, (_m, fn: string) => {
      if (fn === "tg") return "\\operatorname{tg}";
      if (fn === "ctg") return "\\operatorname{ctg}";
      return `\\${fn}`;
    })
    .replace(/\s*=\s*/g, " = ")
    .replace(/\s*\+\s*/g, " + ")
    // Unarny minus: "- 3" → "-3"; binarny: "x - 2" → "x - 2"
    .replace(/(^|[=+(\s])-\s+/g, "$1-")
    .replace(/([^\s=+\-(])\s*-\s*(?=\S)/g, "$1 - ")
    .replace(/\s{2,}/g, " ")
    .trim();

  return out.replace(
    /\uE010(\d+)\uE011/g,
    (_m, index: string) => scripts[Number(index)] ?? "",
  );
}

/**
 * Owija w `$...$` wyspy z operatorem (=, +, nierówność…),
 * startując tylko od bezpiecznego tokenu (nie ze środka polskiego słowa).
 */
function wrapMathIslands(text: string): string {
  // Atom: ułamek, |AB|, f(x), ax, -3x, sin 50^{\circ}, 90^{\circ}, (…), α.
  const atom =
    String.raw`(?:-?${FRAC_PATTERN}|\\angle\s*[A-Za-z]{1,6}|\|[A-Za-z\\angle\s]{1,12}\||-?\d+(?:[.,]\d+)?[a-zA-Z]+(?:_\{[^}]+\}|\^\{[^}]+\})?|(?:sin|cos|tg|ctg|log|ln)(?:\^\{[^}]+\})?\s+\d+(?:\^\{\\circ\})?|[a-zA-Z]{1,3}(?:_\{[^}]+\}|\^\{[^}]+\})?(?:\([^)]*\))?|\([^)\uE000]{0,79}[0-9+\-*/×·÷=<>^≈≤≥≠][^)\uE000]{0,79}\)(?:\^\{[^}]+\})?|\-?\d+(?:[.,]\d+)?(?:\^\{[^}]+\})?|[α-ω][a-zA-Z]?(?:\^\{[^}]+\})?)`;
  const op = String.raw`(?:[=<>≤≥≈+\-*/×·÷]|\\le|\\ge|\\ne|\\approx|\\times|\\cdot|\\pm)`;
  // Operator albo juxtapozycja nawiasów: (x+3)(x-2)
  const island = new RegExp(
    `(?<![A-Za-z0-9ĄąĆćĘęŁłŃńÓóŚśŹźŻż])${atom}(?:\\s*${op}\\s*${atom}|(?=\\()${atom})+(?![A-Za-zĄąĆćĘęŁłŃńÓóŚśŹźŻż])`,
    "g",
  );

  return text.replace(island, (match, offset: number, whole: string) => {
    if (oddDollarBefore(whole, offset)) return match;
    const trimmed = match.trim();
    if (trimmed.startsWith("$") && trimmed.endsWith("$")) return match;
    return `$${latexifySymbols(trimmed)}$`;
  });
}

/** Samotne tokeny: f(x), a_{n}, x^{2}, 2^{-3}, |AB|, \frac{a}{b}. */
function wrapLoneTokens(text: string): string {
  const token = new RegExp(
    String.raw`(?<!\$)(?<![A-Za-z0-9ĄąĆćĘęŁłŃńÓóŚśŹźŻż\\])(?:${FRAC_PATTERN}|[a-zA-Z](?:_\{[^}]+\}|\^\{[^}]+\})+(?:\([^)]*\))?|[a-zA-Z]\([^)]*\)|[α-ω][a-zA-Z](?:\^\{[^}]+\})?|\([^)\uE000]{0,79}[0-9+\-*/×·÷=<>^≈≤≥≠][^)\uE000]{0,79}\)(?:\^\{[^}]+\})?|\|[A-Za-z]{1,6}\||-?\d+(?:[.,]\d+)?\^\{[^}]+\})(?!\$)`,
    "g",
  );

  return text.replace(token, (match, offset: number, whole: string) => {
    if (oddDollarBefore(whole, offset)) return match;
    if (match.startsWith("$")) return match;
    return `$${latexifySymbols(match)}$`;
  });
}

function wrapSimpleInequalities(text: string): string {
  return text.replace(
    /(?<!\$)(?<![A-Za-z0-9ĄąĆćĘęŁłŃńÓóŚśŹźŻż])([a-zA-Z](?:[a-zA-Z])?(?:\([^)]*\))?)\s*(≤|≥|<|>)\s*(-?\d+)\b(?!\$)/g,
    (_m, v: string, op: string, n: string) => {
      const mapped =
        op === "≤" ? "\\le" : op === "≥" ? "\\ge" : op;
      return `$${v} ${mapped} ${n}$`;
    },
  );
}

/**
 * Owija samotne zmienne w typowym kontekście polskim:
 * „funkcji P”, „długość x”, „niewiadomą x”.
 */
function wrapContextualVariables(text: string): string {
  return text.replace(
    /(?<!\$)\b(funkcji|funkcja|długość|długości|niewiadomą|niewiadoma|wyraz|wyrazy|współczynnik|argument|podstawa|podstawy|krawędzi|krawędź)\s+([A-Za-z])\b(?!\$)/gi,
    (_m, word: string, v: string) => `${word} $${v}$`,
  );
}

/** Kąty i stopnie: |∠ACB| = |∠BGF| = 90° oraz samotne 90°. */
function wrapAnglesAndDegrees(text: string): string {
  // cos(60°), sin(30°) jako jedna wyspa
  let out = text.replace(
    /(?<![A-Za-z$\\])(sin|cos|tg|ctg)\s*\(\s*(\d+)\s*(?:\^\{\\circ\}|°)\s*\)(?!\$)/gi,
    (_m, fn: string, deg: string) =>
      `$${latexifySymbols(`${fn.toLowerCase()}(${deg}^{\\circ})`)}$`,
  );

  out = out.replace(
    /(?<!\$)((?:\|\\angle\s*[A-Za-z]{1,6}\|\s*=\s*)+)(\d+)\s*(?:\^\{\\circ\}|°)?(?!\$)/g,
    (_m, chain: string, deg: string) => {
      const left = chain
        .replace(/\s*=\s*/g, " = ")
        .replace(/\s*=\s*$/, "")
        .trim();
      return `$${left} = ${deg}^{\\circ}$`;
    },
  );

  // α = 180° - 2β (bez \b - greka nie jest znakiem słowa bez flagi u)
  out = out.replace(
    /(?<!\$)([α-ω])\s*=\s*(\d+)\s*(?:\^\{\\circ\}|°)\s*-\s*(\d+)\s*([α-ω])(?!\$)/g,
    (_m, a: string, deg: string, coef: string, b: string) =>
      `$${a} = ${deg}^{\\circ} - ${coef}${b}$`,
  );

  // m = sin 50° / sin^{2} 20° / cos 20° jako całość (nie wewnątrz nawiasów)
  out = out.replace(
    /(?<!\$)(?:([a-zA-Z])\s*=\s*)?\b((?:sin|cos|tg|ctg)(?:\^\{[^}]+\})?\s+\d+)\s*(?:\^\{\\circ\}|°)(?!\$)/gi,
    (match, lhs: string | undefined, body: string, offset: number, whole: string) => {
      if (oddDollarBefore(whole, offset)) return match;
      const before = whole.slice(0, offset);
      const open = (before.match(/\(/g) ?? []).length;
      const close = (before.match(/\)/g) ?? []).length;
      if (open > close) return match;
      const expr = lhs ? `${lhs} = ${body}^{\\circ}` : `${body}^{\\circ}`;
      return `$${latexifySymbols(expr)}$`;
    },
  );

  out = out.replace(
    /(?<!\$)(?<![A-Za-z0-9\\])(\d+)\s*(?:\^\{\\circ\}|°)(?!\$)/g,
    (match, deg: string, offset: number, whole: string) => {
      if (oddDollarBefore(whole, offset)) return match;
      const before = whole.slice(Math.max(0, offset - 16), offset);
      if (/(?:sin|cos|tg|ctg|log|ln)(?:\^\{[^}]+\})?\s*$/i.test(before)) {
        return match;
      }
      return `$${deg}^{\\circ}$`;
    },
  );
  return out;
}

/** Nawiasy z matematyką: (1 - cos 20°) zanim wyspa oderwie wnętrze. */
function wrapParenMath(text: string): string {
  return text.replace(
    /\(([^$\n()]{1,80})\)(\^\{[^}]+\})?/g,
    (
      full,
      inner: string,
      exponent: string | undefined,
      offset: number,
      whole: string,
    ) => {
      if (oddDollarBefore(whole, offset)) return full;
      if (
        !exponent &&
        !/[+\-=<>≤≥≈*/×·÷]|\\times|\\cdot|\\le|\\ge|\\approx|\bsin\b|\bcos\b|\btg\b|\bctg\b|\d\^\{\\circ\}/.test(
          inner,
        )
      ) {
        return full;
      }
      return `$${latexifySymbols(`(${inner.trim()})${exponent ?? ""}`)}$`;
    },
  );
}

/**
 * Główny formatter: HTML junk → Unicode → kompakt OCR → `$...$`.
 */
export function formatCkeMathText(rawInput: string): string {
  if (!rawInput) return "";
  const input = rawInput
    .replace(/PRZENIE[ŚS]\s+ROZWI[ĄA]ZANIA\s+ZADA[ŃN]\s+NA\s+KART[ĘE]\s+ODPOWIEDZI!*/gi, "")
    .trimEnd();
  if (!input) return "";
  if (!/^\s*\|.*\|\s*$/m.test(input)) return formatCkeMathLines(input);

  const segments: string[] = [];
  let text: string[] = [];
  let table: string[] = [];
  const flushText = () => {
    const joined = text.join("\n").trim();
    if (joined) segments.push(formatCkeMathLines(joined));
    text = [];
  };
  const flushTable = () => {
    if (table.length > 0) segments.push(table.join("\n"));
    table = [];
  };
  for (const line of input.split("\n")) {
    if (!/^\s*\|.*\|\s*$/.test(line)) {
      flushTable();
      text.push(line);
      continue;
    }
    flushText();
    if (/^\s*\|[\s:|-]+\|\s*$/.test(line)) {
      table.push(line.trim());
      continue;
    }
    const cells = line
      .trim()
      .replace(/^\||\|$/g, "")
      .split(/\|(?=(?:[^$]*\$[^$]*\$)*[^$]*$)/);
    table.push(`| ${cells.map((c) => formatCkeMathLines(c.trim())).join(" | ")} |`);
  }
  flushText();
  flushTable();
  return segments.join("\n\n");
}

function wrapUnicodeRoots(text: string): string {
  return text
    .replace(
      /(\d+)\s*√\s*(\d+|[a-zA-Z])/g,
      (_m, k: string, r: string) => `$${k}\\sqrt{${r}}$`,
    )
    .replace(
      /√\s*(\d+|[a-zA-Z])\s*\/\s*(\d+)/g,
      (_m, r: string, d: string) => `$\\frac{\\sqrt{${r}}}{${d}}$`,
    )
    .replace(
      /√\s*\(([^()$]{1,40})\)/g,
      (_m, r: string) => `$\\sqrt{${r.trim()}}$`,
    )
    .replace(/√\s*(\d+|[a-zA-Z])/g, (_m, r: string) => `$\\sqrt{${r}}$`);
}

/** Zabezpieczenie: surowy LaTeX, który nie trafił do wyspy, wraca do Unicode. */
function restoreStrayLatex(plain: string): string {
  return plain
    .replace(/\^\{\\circ\}/g, "°")
    .replace(/\\cdot\s?/g, "·")
    .replace(/\\times\s?/g, "×")
    .replace(/\\div\s?/g, "÷")
    .replace(/\\le(?![a-z])\s?/g, "≤")
    .replace(/\\ge(?![a-z])\s?/g, "≥")
    .replace(/\\ne(?![a-z])\s?/g, "≠");
}

function formatCkeMathLines(input: string): string {
  if (!input) return "";

  let out = cleanCkeTaskMarkup(input);
  if (!out) return "";

  const images = protectSegments(
    out,
    /!\[[^\]]*\]\([^)]+\)/g,
    IMG_PLACEHOLDER,
  );
  out = images.text;

  const existingMath = protectSegments(
    out,
    /\$\$[\s\S]+?\$\$|\$[^$\n]+\$/g,
    MATH_PLACEHOLDER,
  );
  out = existingMath.text;

  // Pierwiastki zapisane Unicode: √3/2, 2√5, √(x+1) → osobne wyspy KaTeX.
  const sqrtMath = protectSegments(
    wrapUnicodeRoots(out),
    /\$[^$\n]+\$/g,
    SQRT_PLACEHOLDER,
  );
  out = sqrtMath.text;

  out = latexifyUnicodeScripts(out);
  out = normalizeUnicodeMath(out);
  out = compactSpacedMath(out);
  // Kąty / trig+° / nawiasy przed wyspami - inaczej `$m = sin$` odrywa stopnie.
  out = wrapAnglesAndDegrees(out);
  out = wrapParenMath(out);
  out = wrapMathIslands(out);
  out = wrapLoneTokens(out);
  out = wrapSimpleInequalities(out);
  out = wrapContextualVariables(out);
  out = mergeAdjacentMath(out);

  out = restoreSegments(out, sqrtMath.parts, SQRT_PLACEHOLDER);
  out = restoreSegments(out, existingMath.parts, MATH_PLACEHOLDER);
  out = restoreSegments(out, images.parts, IMG_PLACEHOLDER);
  out = mapOutsideMath(out, restoreStrayLatex);

  // OCR wykładnicze: $f(x) = a$ x → $f(x) = a^{x}$
  out = out.replace(
    /\$([^$]*?=\s*[a-zA-Z])\$\s*x\b/g,
    (_m, body: string) => `$${body}^{x}$`,
  );
  // $(gdzie $a > 0$ i a\ne 1)$ / $$a > 0$$ → $(gdzie a > 0 i a \ne 1)$
  out = out.replace(
    /\$\(\s*gdzie\s*\$+([^$]+?)\$+\s*i\s*([^)]+?)\)\$/gi,
    (_m, cond: string, rest: string) =>
      `$(gdzie ${cond.trim()} i ${rest
        .trim()
        .replace(/\\ne/g, "\\ne ")
        .replace(/\s+/g, " ")})$`,
  );
  out = out.replace(/\ba\\ne\b/g, "a \\ne ");
  // Przypadkowe $$…$$ na krótkim inline (nie display) → $…$
  out = out.replace(/\$\$([^$\n]{1,48})\$\$/g, (_m, body: string) => `$${body}$`);

  return out.replace(/[^\S\n]{2,}/g, " ").replace(/\n{3,}/g, "\n\n").trim();
}

/** True, gdy treść nadal wygląda na zepsuty HTML scrapera. */
export function hasCkeHtmlGarbage(text: string): boolean {
  return (
    /<[a-zA-Z][^>]*>/.test(text) ||
    /<[a-zA-Z][^<>]*$/.test(text.trim()) ||
    /&(?:fnof|frasl|lang|rang|raquo|alpha|ge|radic);/i.test(text) ||
    /&#\d+;/.test(text)
  );
}
