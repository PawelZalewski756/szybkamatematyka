import type { TaskCategory } from "@/lib/baza-zadan/types";
import type { LearningPath } from "@/lib/learning-path";
import { findCkeTopicLabel } from "@/lib/trening/cke-curriculum";
import { examTypeForKey } from "@/lib/trening/curriculum";
import { examKeyForLearningPath } from "@/lib/trening/next-topic";
import { buildTopicHref } from "@/lib/trening/slugs";

export type DiagnosticTopic = { href: string; name: string };

type TopicSlugs = readonly [category: string, topic: string];

/**
 * Temat treningu, od którego warto zacząć powtórkę działu z diagnozy.
 * Slugi działów różnią się między egzaminami (`liczby` / `liczby_rzeczywiste`),
 * dlatego każda ścieżka ma własną mapę.
 */
const TOPIC_BY_CATEGORY: Record<
  LearningPath,
  Partial<Record<TaskCategory, TopicSlugs>>
> = {
  sp: {
    arytmetyka: ["liczby", "liczby_naturalne"],
    ulamki: ["liczby", "ulamki"],
    procenty: ["liczby", "procenty"],
    potegi: ["liczby", "potegi"],
    pierwiastki: ["liczby", "pierwiastki"],
    algebra: ["algebra", "wyrazenia_algebraiczne"],
    rownania: ["algebra", "rownania"],
    funkcje: ["funkcje", "wykresy"],
    geometria: ["geometria", "obwody"],
    statystyka: ["statystyka", "srednia"],
  },
  srednia: {
    arytmetyka: ["liczby_rzeczywiste", "kolejnosc_dzialan"],
    ulamki: ["liczby_rzeczywiste", "kolejnosc_dzialan"],
    procenty: ["liczby_rzeczywiste", "procenty"],
    potegi: ["liczby_rzeczywiste", "potegi"],
    pierwiastki: ["liczby_rzeczywiste", "pierwiastki"],
    logarytmy: ["liczby_rzeczywiste", "logarytmy"],
    algebra: ["algebra", "wzory_skroconego_mnozenia"],
    rownania: ["algebra", "rownania_kwadratowe"],
    funkcje: ["funkcje", "funkcja_liniowa"],
    ciagi: ["ciagi", "ciag_arytmetyczny"],
    trygonometria: ["trygonometria", "sin_cos_tg"],
    geometria: ["geometria", "planimetria"],
    statystyka: ["kombinatoryka", "statystyka"],
  },
};

export function diagnosticTopicFor(
  path: LearningPath,
  category: TaskCategory,
): DiagnosticTopic | null {
  const slugs = TOPIC_BY_CATEGORY[path][category];
  if (!slugs) return null;

  const examKey = examKeyForLearningPath(path);
  const name = findCkeTopicLabel(examTypeForKey(examKey), ...slugs);
  return name ? { href: buildTopicHref(examKey, ...slugs), name } : null;
}
