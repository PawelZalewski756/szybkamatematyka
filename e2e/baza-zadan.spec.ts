import { expect, test } from "@playwright/test";

test.describe("Baza zadań", () => {
  test("katalog tematów jest widoczny od razu, bez zjeżdżania na dół", async ({
    page,
  }) => {
    await page.goto("/baza-zadan");

    await expect(
      page.getByRole("heading", { level: 1, name: "Baza zadań" }),
    ).toBeVisible();

    const tablist = page.getByRole("tablist", { name: "Sekcje bazy zadań" });
    await expect(
      tablist.getByRole("tab", { name: /Ćwicz zadania/ }),
    ).toHaveAttribute("aria-selected", "true");
    await expect(
      page.getByLabel("Szukaj po tytule lub treści"),
    ).toBeVisible();
    await expect(
      page.getByRole("heading", { name: "Wybierz temat" }),
    ).toBeVisible();
    await expect(page.getByRole("list", { name: "Wyniki zadań" })).toHaveCount(
      0,
    );

    // Temat musi być na pierwszym ekranie - wcześniej katalog był pod
    // wyszukiwarką i wynikami, więc trzeba było zjeżdżać na sam dół.
    const firstTopic = page
      .getByRole("button", { name: /^Arytmetyka/ })
      .first();
    const box = await firstTopic.boundingBox();
    expect(box).not.toBeNull();
    expect(box!.y).toBeLessThan(900);
  });

  test("wybór tematu pokazuje jego zadania z czytelnymi tytułami", async ({
    page,
  }) => {
    await page.goto("/baza-zadan");

    await page.getByRole("button", { name: /^Procenty/ }).first().click();

    await expect(
      page.getByRole("heading", { level: 2, name: "Procenty" }),
    ).toBeVisible();
    const list = page.getByRole("list", { name: "Wyniki zadań" });
    await expect(list).toBeVisible();
    await expect(
      page.getByRole("button", { name: "Wszystkie tematy" }),
    ).toBeVisible();

    // Tytuły proceduralnych zadań nie mogą być już numerami („Procent #17”).
    const firstTitle = await list.getByRole("link").first().innerText();
    expect(firstTitle).not.toMatch(/#\d+/);
    expect(firstTitle.toLowerCase()).toContain("procent");
  });

  test("statystyka i prawdopodobieństwo to osobny temat", async ({ page }) => {
    await page.addInitScript(() => {
      localStorage.setItem("szybka-matma-school-class", "liceum-3");
      localStorage.setItem("szybka-matma-learning-path", "srednia");
    });
    await page.goto("/baza-zadan");
    await page
      .getByRole("button", { name: /^Statystyka i prawdopodobieństwo/ })
      .click();

    await expect(
      page.getByRole("heading", {
        level: 2,
        name: "Statystyka i prawdopodobieństwo",
      }),
    ).toBeVisible();
    await expect(
      page.getByRole("list", { name: "Wyniki zadań" }).getByRole("link").first(),
    ).toBeVisible();
  });

  test("szkoła podstawowa ma zadania ósmoklasisty z arkuszy CKE z pełną treścią", async ({
    page,
  }) => {
    await page.goto("/baza-zadan");
    await page
      .getByLabel("Szukaj po tytule lub treści")
      .fill("trójkami pitagorejskimi");
    await page.locator('a[href*="/baza-zadan/cke-e8-2021-maj-z08"]').first().click();

    const main = page.getByRole("main");
    await expect(main).toContainText("nazywamy trójkami pitagorejskimi");
    await expect(main).toContainText("nieparzysta");
    await expect(main).toContainText("różnią się o");
  });

  test("filtr trudności zawęża listę zadań", async ({ page }) => {
    await page.goto("/baza-zadan");
    await page.getByRole("button", { name: /^Procenty/ }).first().click();

    const list = page.getByRole("list", { name: "Wyniki zadań" });
    const before = await list.getByRole("link").count();

    await page.getByLabel("Filtr trudności").selectOption("trudny");
    await expect(
      page.getByText(/Brak zadań|zadań/).first(),
    ).toBeVisible();

    const after = await list.getByRole("link").count();
    expect(after).toBeLessThanOrEqual(before);
  });

  test("zachowuje wybór zakładki w URL i przełącza panel bez przeładowania", async ({
    page,
  }) => {
    await page.goto("/baza-zadan?tab=trening");

    const tablist = page.getByRole("tablist", { name: "Sekcje bazy zadań" });
    await expect(
      tablist.getByRole("tab", { name: /Symulacje/ }),
    ).toHaveAttribute("aria-selected", "true");
    await expect(
      page.getByText("Kompletne arkusze z wynikiem na końcu", {
        exact: false,
      }),
    ).toBeVisible();

    await tablist.getByRole("tab", { name: /Ćwicz zadania/ }).click();
    await expect(page).toHaveURL(/\/baza-zadan$/);
    await expect(
      tablist.getByRole("tab", { name: /Ćwicz zadania/ }),
    ).toHaveAttribute("aria-selected", "true");
  });

  test("wyszukiwanie pokazuje pusty stan i wraca do katalogu", async ({
    page,
  }) => {
    await page.goto("/baza-zadan");
    const search = page.getByLabel("Szukaj po tytule lub treści");

    await search.fill("fraza-której-nie-ma-w-bazie-987654");
    await expect(page.getByText("Brak zadań")).toBeVisible();
    await expect(
      page.getByRole("button", { name: "Wyczyść szukanie" }),
    ).toBeVisible();

    await page.getByRole("button", { name: "Wróć do tematów" }).click();
    await expect(page.getByText("Brak zadań")).toHaveCount(0);
    await expect(search).toHaveValue("");
    await expect(
      page.getByRole("heading", { name: "Wybierz temat" }),
    ).toBeVisible();
  });

  test("arkusze CKE pokazują katalog po załadowaniu danych", async ({
    page,
  }) => {
    await page.route("**/rest/v1/zadania*", async (route) => {
      await route.fulfill({
        status: 200,
        contentType: "application/json",
        body: JSON.stringify([
          {
            id: "cke-task-1",
            arkusz_id: "cke-sheet-1",
            numer_zadania: 1,
            dzial: "algebra",
            created_at: "2025-06-01T00:00:00.000Z",
            arkusz: {
              id: "cke-sheet-1",
              nazwa: "Matura - maj 2025",
              typ: "matura",
              rok: 2025,
              miesiac: 5,
            },
          },
        ]),
      });
    });

    await page.goto("/baza-zadan?tab=arkusze");
    await expect(
      page.getByRole("heading", { name: "Matura - maj 2025" }),
    ).toBeVisible();
    await expect(
      page.getByRole("link", { name: "Otwórz katalog arkuszy CKE" }),
    ).toHaveAttribute("href", "/trening/arkusze");
  });

  test("gość przełącza poziom nauki bez logowania", async ({ page }) => {
    await page.goto("/baza-zadan");

    const toggle = page.getByRole("group", { name: "Poziom nauki" });
    const podstawowa = toggle.getByRole("button", {
      name: "Szkoła podstawowa",
    });
    const srednia = toggle.getByRole("button", { name: "Szkoła średnia" });

    await expect(podstawowa).toHaveAttribute("aria-pressed", "true");

    await srednia.click();
    await expect(srednia).toHaveAttribute("aria-pressed", "true");
    await expect(podstawowa).toHaveAttribute("aria-pressed", "false");

    await page.reload();
    await expect(
      page
        .getByRole("group", { name: "Poziom nauki" })
        .getByRole("button", { name: "Szkoła średnia" }),
    ).toHaveAttribute("aria-pressed", "true");
  });

  test("na telefonie wyszukiwanie i tematy są dostępne bez zjeżdżania", async ({
    page,
  }) => {
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto("/baza-zadan");

    await expect(
      page.getByLabel("Szukaj po tytule lub treści"),
    ).toBeVisible();
    await expect(
      page.getByRole("heading", { name: "Wybierz temat" }),
    ).toBeVisible();
    const firstTopic = page
      .getByRole("button", { name: /^Arytmetyka/ })
      .first();
    await expect(firstTopic).toBeVisible();
  });

  test("powrót z zadania zachowuje wybrany temat", async ({ page }) => {
    await page.goto("/baza-zadan");

    await page.getByRole("button", { name: /^Procenty/ }).first().click();
    await expect(
      page.getByRole("heading", { level: 2, name: "Procenty" }),
    ).toBeVisible();

    const firstTask = page
      .getByRole("list", { name: "Wyniki zadań" })
      .getByRole("link")
      .first();
    const href = await firstTask.getAttribute("href");
    await firstTask.click();
    // Najpierw czekamy na commit nawigacji, inaczej goBack() potrafi wykonać
    // się przed dodaniem zadania do historii.
    await expect(page).toHaveURL(
      new RegExp(`${href!.replace(/[/.*+?^${}()|[\]\\]/g, "\\$&")}$`),
    );

    await page.goBack();

    await expect(
      page.getByRole("heading", { level: 2, name: "Procenty" }),
    ).toBeVisible();
    await expect(
      page.getByRole("list", { name: "Wyniki zadań" }),
    ).toBeVisible();
  });

  test("wstecz wraca do poprzedniej zakładki, a nie poza bazę zadań", async ({
    page,
  }) => {
    await page.goto("/baza-zadan");

    await page.getByRole("tab", { name: /Arkusze CKE/ }).click();
    await expect(page).toHaveURL(/tab=arkusze/);

    await page.goBack();

    await expect(page).toHaveURL(/\/baza-zadan$/);
    await expect(
      page.getByRole("tab", { name: /Ćwicz zadania/ }),
    ).toHaveAttribute("aria-selected", "true");
  });

  test("zakładki mieszczą się w ekranie telefonu bez ukrywania", async ({
    page,
  }) => {
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto("/baza-zadan");

    for (const name of [/Ćwicz zadania/, /Arkusze CKE/, /Symulacje/]) {
      await expect(page.getByRole("tab", { name })).toBeVisible();
    }
  });

  test("powrót z zadania zachowuje pozycję listy", async ({ page }) => {
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto("/baza-zadan");

    await page.getByRole("button", { name: /^Arytmetyka/ }).first().click();
    const list = page.getByRole("list", { name: "Wyniki zadań" });
    await expect(list).toBeVisible();

    const target = list.getByRole("link").nth(6);
    await target.scrollIntoViewIfNeeded();
    const before = await page.evaluate(() => window.scrollY);
    expect(before).toBeGreaterThan(100);

    await target.click();
    await page.waitForURL(/\/baza-zadan\//);
    await page.goBack();

    await expect(
      page.getByRole("heading", { level: 2, name: "Arytmetyka" }),
    ).toBeVisible();
    await expect
      .poll(() => page.evaluate(() => window.scrollY))
      .toBeGreaterThan(100);
  });
});
