/** Parsowanie listy zadań z publicznej strony arkusza (HTML). */

import type { DzialMatematyki } from "../dzialy";
import { formatCkeMathText } from "./format-cke-math";
import { injectImagesIntoHtmlChunk } from "./matura-images";

export type ParsedMaturaTask = {
  numer: number;
  tresc: string;
};

/**
 * Usuwa statystyki „pwz” i śmieci scrapera, potem normalizuje matematykę do LaTeX.
 * Wywoływane przy seedzie - kolejne importy nie wpuszczają znowu HTML ani surowego Unicode.
 */
export function cleanMaturaTaskText(text: string): string {
  const cleaned = text
    .replace(/\s*pwz:\s*\d+%[\s\S]*$/i, "")
    .replace(/\s*Poziom wykonania zadania[\s\S]*$/i, "")
    // Urwany tag HTML bez `>` (klasyczny śmieć scrapera: `<ul class="`).
    .replace(/<[a-zA-Z][^<>]*$/gm, "")
    .replace(/&radic;/g, "√")
    .replace(/&fnof;/g, "f")
    .replace(/&frasl;/g, "/")
    .replace(/&lang;/g, "⟨")
    .replace(/&rang;/g, "⟩")
    .replace(/&raquo;/g, "»")
    .replace(/&alpha;/g, "α")
    .replace(/&ge;/g, "≥")
    .replace(/&#8738;/g, "∠")
    .replace(/&#8730;/g, "√")
    .replace(/&#8731;/g, "∛")
    .replace(/\s+/g, " ")
    .trim();

  return formatCkeMathText(cleaned);
}

function stripHtml(html: string): string {
  return html
    .replace(/<script[\s\S]*?<\/script>/gi, " ")
    .replace(/<style[\s\S]*?<\/style>/gi, " ")
    .replace(/<br\s*\/?>/gi, "\n")
    .replace(/<\/div>/gi, "\n")
    .replace(/<[^>]+>/g, " ")
    // Niekompletne tagi bez `>` (stripHtml wcześniej je zostawiał).
    .replace(/<[a-zA-Z][^<>]*$/gm, " ")
    .replace(/&nbsp;/g, " ")
    .replace(/&amp;/g, "&")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/[ \t]+\n/g, "\n")
    .replace(/\n{3,}/g, "\n\n")
    .replace(/[ \t]{2,}/g, " ")
    .trim();
}

function htmlChunkToTresc(htmlChunk: string): string {
  const withImages = injectImagesIntoHtmlChunk(htmlChunk);
  return cleanMaturaTaskText(stripHtml(withImages));
}

function sliceTaskSection(html: string): string {
  let body = html;
  const lista = body.search(/Lista zada[nń]/i);
  if (lista >= 0) body = body.slice(lista);

  const end = body.search(
    /Udost[eę]pnij|Pomysły na studia|Rekrutacja na studia|Komentarze/i,
  );
  if (end > 0) body = body.slice(0, end);
  return body;
}

const TASK_HEAD =
  /Zadanie\s+(\d+(?:\.\d+)?)\.\s*<span[^>]*>\([^)]*\)<\/span>/gi;

/** Łączy podzadania 14.1, 14.2 w jedno zadanie główne. */
export function parseMaturaTasksFromHtml(html: string): ParsedMaturaTask[] {
  const body = sliceTaskSection(html);
  const hits = [...body.matchAll(TASK_HEAD)];

  if (hits.length === 0) {
    return parseLegacyPlain(html);
  }

  const byMain = new Map<number, string[]>();

  for (let i = 0; i < hits.length; i++) {
    const label = hits[i][1] ?? "0";
    const main = Math.floor(parseFloat(label));
    const start = hits[i].index ?? 0;
    const end = i + 1 < hits.length ? (hits[i + 1].index ?? body.length) : body.length;
    let chunk = body.slice(start, end);
    chunk = chunk.replace(TASK_HEAD, "");
    const text = htmlChunkToTresc(chunk);
    if (!text) continue;

    const parts = byMain.get(main) ?? [];
    if (label.includes(".")) {
      parts.push(`[${label}] ${text}`);
    } else {
      parts.unshift(text);
    }
    byMain.set(main, parts);
  }

  return [...byMain.entries()]
    .sort(([a], [b]) => a - b)
    .map(([numer, parts]) => ({
      numer,
      tresc: parts.join("\n\n").trim(),
    }));
}

/** Starsze arkusze (2010–2013) - prostszy układ HTML. */
function parseLegacyPlain(html: string): ParsedMaturaTask[] {
  const body = sliceTaskSection(html);
  const re = /Zadanie\s+(\d+)\.([\s\S]*?)(?=Zadanie\s+\d+\.|$)/gi;
  const tasks: ParsedMaturaTask[] = [];
  let m: RegExpExecArray | null;
  while ((m = re.exec(body)) !== null) {
    const numer = Number(m[1]);
    const tresc = htmlChunkToTresc(m[2] ?? "");
    if (numer > 0 && tresc.length > 10) {
      tasks.push({ numer, tresc });
    }
  }
  return tasks;
}

const SOLIDS =
  /graniastosłup|ostrosłup|stoż(?:ek|ka|kiem|ku)|wal(?:ec|ca|cem|cu)(?!\p{L})|sześcian|prostopadłościan|(?<!\p{L})kul(?:a|i|ę) o|brył|czworościan/u;
const PLANE =
  /trójkąt|okrąg|okręg|(?<!\p{L})ko(?:ło|ła|łem|le)(?!\p{L})|romb|kwadrat(?!ow)|prostokąt|trapez|równoległobok|deltoid|(?:wielo|pięcio|sześcio|cztero|czworo)kąt|(?<!\p{L})kąt|przekątn|odcin(?:ek|ka|ku|kiem|ki)|dwusieczn|symetraln|symetri|prostopadł|równoległ|(?<!\p{L})prost(?:a|e|ą|ej) \$|prosta przechodząca|współrzędnych (?:dan|punkt)|(?<!\p{L})punkt(?:y|ów)? \$/u;

/**
 * Heurystyka działu na podstawie treści zadania. Kolejność ma znaczenie: od
 * najbardziej jednoznacznych tematów do ogólnej algebry. Wynik dla archiwum
 * jest zapisany w cache (`dzial`) i ma pierwszeństwo przed tą funkcją.
 */
export function inferDzialMatura(tresc: string): DzialMatematyki {
  const t = tresc
    .replace(/!\[[^\]]*\]\([^)]*\)/g, " ")
    .toLowerCase()
    .replace(/\s+/g, " ");

  if (/prawdopodobie|losujemy|losowo|wylosowan/.test(t)) return "Prawdopodobieństwo";
  if (/median|dominant|odchyleni|średni(?:a|ą|ej) (?:arytmetyczn|ważon|ocen)|zestaw\p{L}* .{0,20}danych/u.test(t))
    return "Statystyka";
  if (/ile jest .{0,60}(?:liczb|kod|cyfr)|wszystkich .{0,80}cyfrow|na ile (?:różnych )?sposobów|uścisk|(?<!\p{L})kod(?:y|ów)(?!\p{L})/u.test(t))
    return "Kombinatoryka";
  if (/\\lim/.test(t)) return /n\s*\\to/.test(t) ? "Ciągi" : "Funkcje";
  if (SOLIDS.test(t)) return "Geometria";
  if (/(?<!\p{L})ciąg(?:u|i|iem|ów|ach)?(?!\p{L})/u.test(t) && /arytmetyczn|geometryczn|wyraz|a_n|a_\{?\d/.test(t))
    return "Ciągi";
  if (/\\sin|\\cos|\\tg|\\operatorname\{c?tg\}|(?<!\p{L})(?:co)?sinus|tangens/u.test(t))
    return "Trygonometria";
  if (/funkcj|parabol|wykres/.test(t)) return "Funkcje";
  if (/\\log/.test(t)) return "Logarytmy";
  if (/układ(?:u|em|ów)? równań/.test(t)) return "Równania";
  if (/%|procent|odsetk|lokat/.test(t)) return "Procenty";
  if (PLANE.test(t)) return "Geometria";
  if (/równani|nierówno|rozwiązani(?:a|em|e|ami) /.test(t)) return "Równania";

  // Zmienne poza nazwami komend LaTeX oznaczają wyrażenie algebraiczne.
  const math = (t.match(/\$[^$]+\$/g) ?? []).join(" ").replace(/\\[a-z]+/g, " ");
  if (/[a-z]/.test(math) || /wielomian|wyrażeni/.test(t)) return "Algebra";
  if (/\\sqrt/.test(t)) return "Pierwiastki";
  if (/\^/.test(t)) return "Potęgi";
  if (/\\d?frac|ułam/.test(t)) return "Ułamki";
  return "Arytmetyka";
}
