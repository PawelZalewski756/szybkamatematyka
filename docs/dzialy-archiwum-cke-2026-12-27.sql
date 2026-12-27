-- Szybka Matematyka - działy zadań z arkuszy CKE (27.12.2026)
-- Do uruchomienia w Supabase SQL Editor.
--
-- Zmienia tylko kolumnę public.zadania.dzial, czyli etykietę działu na kartach
-- w "Arkusze CKE". Wartości pochodzą z data/cke-*-cache. Treści, odpowiedzi
-- i struktura bazy zostają bez zmian. Filtr w bazie zadań nie zależy od tego pliku.
--
-- Plik jest idempotentny: można go uruchomić ponownie.

begin;

-- Algebra (50)
update public.zadania set dzial = 'Algebra'
where dzial is distinct from 'Algebra' and source_id in (
  'cke-m15-maj-z04', 'cke-m15-probna-z06', 'cke-m15-probna-z28', 'cke-m15-przykladowa-z06', 'cke-m16-maj-z01',
  'cke-m16-maj-z04', 'cke-m17-maj-z05', 'cke-m20-czerwiec-z01', 'cke-m22-maj-z02', 'cke-m23-maj-z03',
  'cke-m23-maj-z05', 'cke-m23-probna-ix-z04', 'cke-m23-probna-ix-z05', 'cke-m23-probna-ix-z26', 'cke-m23-probna-xii-z04',
  'cke-m23-probna-xii-z11', 'cke-m23-probna-xii-z14', 'cke-m23-przykladowa-z04', 'cke-m23-przykladowa-z06', 'cke-m23-przykladowa-z09',
  'cke-m24-maj-p-z03', 'cke-m24-maj-p-z05', 'cke-m24-maj-p-z08', 'cke-m25-maj-z04', 'cke-m25-maj-z05',
  'cke-m25-maj-z08', 'e8-2019-maj-z08', 'e8-2020-maj-z10', 'e8-2021-maj-z08', 'e8-2021-maj-z09',
  'e8-2022-maj-z07', 'e8-2023-maj-z03', 'e8-2023-maj-z08', 'e8-2024-maj-z06', 'e8-2024-maj-z09',
  'e8-2025-maj-z05', 'e8-2025-maj-z06', 'mp-2024-cze-z03', 'mp-2024-cze-z05', 'mp-2024-cze-z08',
  'mp-2026-maj-z06', 'mp-2026-maj-z07', 'mr-2016-maj-z01', 'mr-2016-maj-z02', 'mr-2017-maj-z05',
  'mr-2018-maj-z08', 'mr-2020-cze-z01', 'mr-2020-cze-z04', 'mr-2020-cze-z08', 'mr-2021-maj-z03'
);

-- Arytmetyka (40)
update public.zadania set dzial = 'Arytmetyka'
where dzial is distinct from 'Arytmetyka' and source_id in (
  'cke-m15-probna-z11', 'cke-m15-przykladowa-z01', 'cke-m15-przykladowa-z10', 'cke-m15-przykladowa-z31', 'cke-m20-probna-z09',
  'cke-m21-maj-z03', 'e8-2019-maj-z01', 'e8-2019-maj-z02', 'e8-2019-maj-z05', 'e8-2019-maj-z17',
  'e8-2020-maj-z01', 'e8-2020-maj-z03', 'e8-2020-maj-z04', 'e8-2020-maj-z05', 'e8-2020-maj-z12',
  'e8-2020-maj-z19', 'e8-2021-maj-z02', 'e8-2021-maj-z05', 'e8-2021-maj-z13', 'e8-2021-maj-z17',
  'e8-2021-maj-z18', 'e8-2022-maj-z03', 'e8-2022-maj-z04', 'e8-2022-maj-z06', 'e8-2022-maj-z09',
  'e8-2022-maj-z10', 'e8-2022-maj-z12', 'e8-2022-maj-z17', 'e8-2023-maj-z02', 'e8-2023-maj-z10',
  'e8-2023-maj-z13', 'e8-2023-maj-z16', 'e8-2023-maj-z17', 'e8-2024-maj-z10', 'e8-2025-maj-z03',
  'e8-2025-maj-z09', 'e8-2025-maj-z12', 'e8-2025-maj-z17', 'e8-2026-maj-z02', 'e8-2026-maj-z16'
);

-- Ciągi (80)
update public.zadania set dzial = 'Ciągi'
where dzial is distinct from 'Ciągi' and source_id in (
  'cke-m15-maj-z13', 'cke-m15-maj-z34', 'cke-m15-probna-z16', 'cke-m15-probna-z21', 'cke-m15-probna-z22',
  'cke-m15-przykladowa-z21', 'cke-m15-przykladowa-z22', 'cke-m15-przykladowa-z26', 'cke-m16-maj-z14', 'cke-m16-maj-z15',
  'cke-m16-maj-z30', 'cke-m17-maj-z12', 'cke-m17-maj-z13', 'cke-m17-maj-z31', 'cke-m18-maj-z11',
  'cke-m18-maj-z12', 'cke-m18-maj-z13', 'cke-m18-maj-z31', 'cke-m19-maj-z11', 'cke-m19-maj-z12',
  'cke-m19-maj-z32', 'cke-m20-czerwiec-z14', 'cke-m20-czerwiec-z15', 'cke-m20-czerwiec-z33', 'cke-m20-probna-z11',
  'cke-m20-probna-z12', 'cke-m20-probna-z31', 'cke-m21-maj-z13', 'cke-m21-maj-z14', 'cke-m21-maj-z15',
  'cke-m21-probna-z11', 'cke-m21-probna-z12', 'cke-m21-probna-z14', 'cke-m21-probna-z15', 'cke-m21-probna-z35',
  'cke-m22-maj-z13', 'cke-m22-maj-z14', 'cke-m22-maj-z15', 'cke-m22-maj-z30', 'cke-m23-maj-z15',
  'cke-m23-maj-z16', 'cke-m23-maj-z17', 'cke-m23-probna-ix-z14', 'cke-m23-probna-ix-z16', 'cke-m23-probna-xii-z15',
  'cke-m23-probna-xii-z16', 'cke-m23-probna-xii-z17', 'cke-m23-przykladowa-z15', 'cke-m24-maj-p-z15', 'cke-m24-maj-p-z16',
  'cke-m24-maj-p-z17', 'cke-m25-maj-z14', 'cke-m25-maj-z15', 'cke-m25-maj-z16', 'e8-2026-maj-z08',
  'mp-2024-cze-z15', 'mp-2024-cze-z16', 'mp-2024-cze-z17', 'mp-2026-maj-z15', 'mp-2026-maj-z16',
  'mp-2026-maj-z17', 'mr-2015-maj-z06', 'mr-2015-maj-z15', 'mr-2016-maj-z05', 'mr-2016-maj-z07',
  'mr-2017-maj-z02', 'mr-2017-maj-z14', 'mr-2018-maj-z13', 'mr-2019-maj-z05', 'mr-2019-maj-z12',
  'mr-2020-cze-z02', 'mr-2020-cze-z10', 'mr-2021-maj-z05', 'mr-2022-maj-z05', 'mr-2022-maj-z10',
  'mr-2023-maj-z10', 'mr-2024-maj-z07', 'mr-2025-maj-z06', 'mr-2026-maj-z01', 'mr-2026-maj-z06'
);

-- Funkcje (109)
update public.zadania set dzial = 'Funkcje'
where dzial is distinct from 'Funkcje' and source_id in (
  'cke-m15-maj-z08', 'cke-m15-maj-z09', 'cke-m15-maj-z10', 'cke-m15-maj-z11', 'cke-m15-maj-z29',
  'cke-m15-probna-z05', 'cke-m15-probna-z10', 'cke-m15-probna-z13', 'cke-m15-probna-z27', 'cke-m15-przykladowa-z05',
  'cke-m15-przykladowa-z11', 'cke-m15-przykladowa-z13', 'cke-m16-maj-z08', 'cke-m16-maj-z10', 'cke-m16-maj-z11',
  'cke-m16-maj-z12', 'cke-m17-maj-z09', 'cke-m17-maj-z10', 'cke-m17-maj-z11', 'cke-m17-maj-z29',
  'cke-m18-maj-z06', 'cke-m18-maj-z08', 'cke-m18-maj-z09', 'cke-m18-maj-z10', 'cke-m18-maj-z30',
  'cke-m19-maj-z07', 'cke-m19-maj-z08', 'cke-m19-maj-z09', 'cke-m19-maj-z10', 'cke-m19-maj-z19',
  'cke-m20-czerwiec-z07', 'cke-m20-czerwiec-z08', 'cke-m20-czerwiec-z09', 'cke-m20-czerwiec-z11', 'cke-m20-czerwiec-z12',
  'cke-m20-czerwiec-z16', 'cke-m20-probna-z10', 'cke-m20-probna-z32', 'cke-m21-maj-z07', 'cke-m21-maj-z10',
  'cke-m21-maj-z11', 'cke-m21-maj-z12', 'cke-m21-maj-z31', 'cke-m21-probna-z08', 'cke-m21-probna-z09',
  'cke-m21-probna-z10', 'cke-m21-probna-z34', 'cke-m22-maj-z09', 'cke-m22-maj-z10', 'cke-m22-maj-z11',
  'cke-m22-maj-z12', 'cke-m22-maj-z35', 'cke-m23-maj-z12', 'cke-m23-maj-z13', 'cke-m23-maj-z14',
  'cke-m23-maj-z31', 'cke-m23-probna-ix-z10', 'cke-m23-probna-ix-z12', 'cke-m23-probna-ix-z13', 'cke-m23-probna-ix-z23',
  'cke-m23-probna-xii-z06', 'cke-m23-probna-xii-z07', 'cke-m23-probna-xii-z09', 'cke-m23-przykladowa-z10', 'cke-m23-przykladowa-z11',
  'cke-m23-przykladowa-z12', 'cke-m23-przykladowa-z13', 'cke-m23-przykladowa-z29', 'cke-m24-maj-p-z12', 'cke-m24-maj-p-z13',
  'cke-m24-maj-p-z14', 'cke-m25-maj-z11', 'cke-m25-maj-z12', 'cke-m25-maj-z13', 'e8-2024-maj-z11',
  'mp-2024-cze-z12', 'mp-2024-cze-z13', 'mp-2024-cze-z14', 'mp-2026-maj-z12', 'mp-2026-maj-z13',
  'mp-2026-maj-z14', 'mp-2026-maj-z33', 'mr-2015-maj-z02', 'mr-2015-maj-z07', 'mr-2015-maj-z12',
  'mr-2016-maj-z03', 'mr-2016-maj-z04', 'mr-2016-maj-z10', 'mr-2016-maj-z16', 'mr-2017-maj-z06',
  'mr-2018-maj-z04', 'mr-2018-maj-z05', 'mr-2018-maj-z06', 'mr-2019-maj-z03', 'mr-2019-maj-z07',
  'mr-2021-maj-z02', 'mr-2021-maj-z14', 'mr-2022-maj-z02', 'mr-2022-maj-z15', 'mr-2023-maj-z01',
  'mr-2023-maj-z03', 'mr-2023-maj-z12', 'mr-2023-maj-z13', 'mr-2024-maj-z01', 'mr-2024-maj-z02',
  'mr-2024-maj-z04', 'mr-2025-maj-z01', 'mr-2025-maj-z11', 'mr-2026-maj-z10'
);

-- Geometria (301)
update public.zadania set dzial = 'Geometria'
where dzial is distinct from 'Geometria' and source_id in (
  'cke-m15-maj-z16', 'cke-m15-maj-z17', 'cke-m15-maj-z18', 'cke-m15-maj-z19', 'cke-m15-maj-z20',
  'cke-m15-maj-z21', 'cke-m15-maj-z22', 'cke-m15-maj-z23', 'cke-m15-maj-z28', 'cke-m15-maj-z30',
  'cke-m15-maj-z32', 'cke-m15-probna-z02', 'cke-m15-probna-z08', 'cke-m15-probna-z09', 'cke-m15-probna-z12',
  'cke-m15-probna-z14', 'cke-m15-probna-z17', 'cke-m15-probna-z18', 'cke-m15-probna-z19', 'cke-m15-probna-z31',
  'cke-m15-probna-z32', 'cke-m15-probna-z33', 'cke-m15-przykladowa-z02', 'cke-m15-przykladowa-z12', 'cke-m15-przykladowa-z18',
  'cke-m15-przykladowa-z19', 'cke-m15-przykladowa-z27', 'cke-m15-przykladowa-z29', 'cke-m15-przykladowa-z30', 'cke-m15-przykladowa-z32',
  'cke-m15-przykladowa-z33', 'cke-m16-maj-z07', 'cke-m16-maj-z13', 'cke-m16-maj-z16', 'cke-m16-maj-z18',
  'cke-m16-maj-z19', 'cke-m16-maj-z20', 'cke-m16-maj-z21', 'cke-m16-maj-z23', 'cke-m16-maj-z24',
  'cke-m16-maj-z29', 'cke-m16-maj-z32', 'cke-m16-maj-z33', 'cke-m17-maj-z15', 'cke-m17-maj-z16',
  'cke-m17-maj-z17', 'cke-m17-maj-z19', 'cke-m17-maj-z20', 'cke-m17-maj-z21', 'cke-m17-maj-z23',
  'cke-m17-maj-z28', 'cke-m17-maj-z30', 'cke-m17-maj-z32', 'cke-m17-maj-z34', 'cke-m18-maj-z15',
  'cke-m18-maj-z16', 'cke-m18-maj-z17', 'cke-m18-maj-z18', 'cke-m18-maj-z19', 'cke-m18-maj-z20',
  'cke-m18-maj-z21', 'cke-m18-maj-z22', 'cke-m18-maj-z29', 'cke-m18-maj-z32', 'cke-m18-maj-z34',
  'cke-m19-maj-z14', 'cke-m19-maj-z15', 'cke-m19-maj-z16', 'cke-m19-maj-z17', 'cke-m19-maj-z18',
  'cke-m19-maj-z20', 'cke-m19-maj-z21', 'cke-m19-maj-z22', 'cke-m19-maj-z29', 'cke-m19-maj-z31',
  'cke-m19-maj-z33', 'cke-m19-maj-z34', 'cke-m20-czerwiec-z13', 'cke-m20-czerwiec-z17', 'cke-m20-czerwiec-z18',
  'cke-m20-czerwiec-z20', 'cke-m20-czerwiec-z22', 'cke-m20-czerwiec-z24', 'cke-m20-czerwiec-z25', 'cke-m20-czerwiec-z29',
  'cke-m20-czerwiec-z32', 'cke-m20-czerwiec-z34', 'cke-m20-probna-z14', 'cke-m20-probna-z15', 'cke-m20-probna-z16',
  'cke-m20-probna-z17', 'cke-m20-probna-z18', 'cke-m20-probna-z19', 'cke-m20-probna-z20', 'cke-m20-probna-z21',
  'cke-m20-probna-z22', 'cke-m20-probna-z29', 'cke-m20-probna-z33', 'cke-m20-probna-z34', 'cke-m21-maj-z09',
  'cke-m21-maj-z17', 'cke-m21-maj-z19', 'cke-m21-maj-z20', 'cke-m21-maj-z21', 'cke-m21-maj-z22',
  'cke-m21-maj-z23', 'cke-m21-maj-z24', 'cke-m21-maj-z25', 'cke-m21-maj-z33', 'cke-m21-maj-z35',
  'cke-m21-probna-z13', 'cke-m21-probna-z16', 'cke-m21-probna-z17', 'cke-m21-probna-z18', 'cke-m21-probna-z21',
  'cke-m21-probna-z22', 'cke-m21-probna-z23', 'cke-m21-probna-z24', 'cke-m21-probna-z25', 'cke-m21-probna-z31',
  'cke-m21-probna-z33', 'cke-m22-maj-z17', 'cke-m22-maj-z18', 'cke-m22-maj-z19', 'cke-m22-maj-z20',
  'cke-m22-maj-z21', 'cke-m22-maj-z22', 'cke-m22-maj-z23', 'cke-m22-maj-z24', 'cke-m22-maj-z25',
  'cke-m22-maj-z26', 'cke-m22-maj-z33', 'cke-m23-maj-z20', 'cke-m23-maj-z21', 'cke-m23-maj-z22',
  'cke-m23-maj-z23', 'cke-m23-maj-z24', 'cke-m23-maj-z25', 'cke-m23-maj-z26', 'cke-m23-maj-z27',
  'cke-m23-probna-ix-z11', 'cke-m23-probna-ix-z15', 'cke-m23-probna-ix-z17', 'cke-m23-probna-ix-z20', 'cke-m23-probna-ix-z22',
  'cke-m23-probna-ix-z25', 'cke-m23-probna-xii-z19', 'cke-m23-probna-xii-z20', 'cke-m23-probna-xii-z21', 'cke-m23-probna-xii-z22',
  'cke-m23-probna-xii-z23', 'cke-m23-probna-xii-z25', 'cke-m23-probna-xii-z26', 'cke-m23-probna-xii-z27', 'cke-m23-probna-xii-z28',
  'cke-m23-probna-xii-z29', 'cke-m23-probna-xii-z30', 'cke-m23-probna-xii-z31', 'cke-m23-przykladowa-z17', 'cke-m23-przykladowa-z18',
  'cke-m23-przykladowa-z19', 'cke-m23-przykladowa-z20', 'cke-m23-przykladowa-z21', 'cke-m23-przykladowa-z23', 'cke-m23-przykladowa-z24',
  'cke-m23-przykladowa-z25', 'cke-m23-przykladowa-z26', 'cke-m23-przykladowa-z27', 'cke-m24-maj-p-z20', 'cke-m24-maj-p-z21',
  'cke-m24-maj-p-z22', 'cke-m24-maj-p-z23', 'cke-m24-maj-p-z24', 'cke-m24-maj-p-z25', 'cke-m24-maj-p-z26',
  'cke-m24-maj-p-z31', 'cke-m25-maj-z19', 'cke-m25-maj-z20', 'cke-m25-maj-z21', 'cke-m25-maj-z22',
  'cke-m25-maj-z23', 'cke-m25-maj-z24', 'cke-m25-maj-z25', 'cke-m25-maj-z26', 'cke-m25-maj-z31',
  'e8-2019-maj-z09', 'e8-2019-maj-z10', 'e8-2019-maj-z11', 'e8-2019-maj-z12', 'e8-2019-maj-z13',
  'e8-2019-maj-z15', 'e8-2019-maj-z20', 'e8-2019-maj-z21', 'e8-2020-maj-z09', 'e8-2020-maj-z11',
  'e8-2020-maj-z14', 'e8-2020-maj-z15', 'e8-2020-maj-z16', 'e8-2020-maj-z20', 'e8-2020-maj-z21',
  'e8-2021-maj-z12', 'e8-2021-maj-z14', 'e8-2021-maj-z15', 'e8-2021-maj-z19', 'e8-2022-maj-z13',
  'e8-2022-maj-z15', 'e8-2022-maj-z18', 'e8-2022-maj-z19', 'e8-2023-maj-z04', 'e8-2023-maj-z09',
  'e8-2023-maj-z12', 'e8-2023-maj-z14', 'e8-2023-maj-z15', 'e8-2023-maj-z18', 'e8-2023-maj-z19',
  'e8-2024-maj-z05', 'e8-2024-maj-z12', 'e8-2024-maj-z13', 'e8-2024-maj-z14', 'e8-2024-maj-z15',
  'e8-2024-maj-z17', 'e8-2024-maj-z19', 'e8-2025-maj-z11', 'e8-2025-maj-z13', 'e8-2025-maj-z14',
  'e8-2025-maj-z15', 'e8-2025-maj-z18', 'e8-2025-maj-z19', 'e8-2025-maj-z20', 'e8-2025-maj-z21',
  'e8-2026-maj-z10', 'e8-2026-maj-z11', 'e8-2026-maj-z12', 'e8-2026-maj-z13', 'e8-2026-maj-z14',
  'e8-2026-maj-z18', 'e8-2026-maj-z19', 'e8-2026-maj-z20', 'mp-2024-cze-z20', 'mp-2024-cze-z21',
  'mp-2024-cze-z22', 'mp-2024-cze-z23', 'mp-2024-cze-z24', 'mp-2024-cze-z25', 'mp-2024-cze-z26',
  'mp-2024-cze-z31', 'mp-2026-maj-z19', 'mp-2026-maj-z20', 'mp-2026-maj-z21', 'mp-2026-maj-z22',
  'mp-2026-maj-z24', 'mp-2026-maj-z25', 'mp-2026-maj-z26', 'mp-2026-maj-z27', 'mp-2026-maj-z28',
  'mr-2015-maj-z05', 'mr-2015-maj-z09', 'mr-2015-maj-z10', 'mr-2015-maj-z14', 'mr-2015-maj-z16',
  'mr-2016-maj-z09', 'mr-2016-maj-z13', 'mr-2016-maj-z15', 'mr-2017-maj-z03', 'mr-2017-maj-z04',
  'mr-2017-maj-z09', 'mr-2017-maj-z13', 'mr-2017-maj-z15', 'mr-2018-maj-z07', 'mr-2018-maj-z10',
  'mr-2018-maj-z14', 'mr-2018-maj-z15', 'mr-2019-maj-z09', 'mr-2019-maj-z10', 'mr-2019-maj-z11',
  'mr-2019-maj-z15', 'mr-2020-cze-z07', 'mr-2020-cze-z12', 'mr-2020-cze-z14', 'mr-2020-cze-z15',
  'mr-2021-maj-z08', 'mr-2021-maj-z10', 'mr-2021-maj-z15', 'mr-2022-maj-z08', 'mr-2022-maj-z13',
  'mr-2022-maj-z14', 'mr-2023-maj-z05', 'mr-2023-maj-z07', 'mr-2024-maj-z09', 'mr-2024-maj-z11',
  'mr-2024-maj-z13', 'mr-2025-maj-z03', 'mr-2025-maj-z07', 'mr-2025-maj-z08', 'mr-2025-maj-z10',
  'mr-2025-maj-z12', 'mr-2026-maj-z04', 'mr-2026-maj-z08', 'mr-2026-maj-z09', 'mr-2026-maj-z11',
  'mr-2026-maj-z12'
);

-- Kombinatoryka (21)
update public.zadania set dzial = 'Kombinatoryka'
where dzial is distinct from 'Kombinatoryka' and source_id in (
  'cke-m15-przykladowa-z20', 'cke-m18-maj-z24', 'cke-m19-maj-z24', 'cke-m20-czerwiec-z21', 'cke-m20-probna-z24',
  'cke-m21-maj-z27', 'cke-m21-probna-z26', 'cke-m22-maj-z27', 'cke-m23-maj-z28', 'cke-m23-probna-ix-z03',
  'cke-m23-probna-xii-z05', 'cke-m23-przykladowa-z03', 'cke-m24-maj-p-z27', 'cke-m25-maj-z27', 'e8-2020-maj-z17',
  'mp-2024-cze-z27', 'mp-2026-maj-z29', 'mr-2016-maj-z14', 'mr-2019-maj-z06', 'mr-2020-cze-z13',
  'mr-2024-maj-z06'
);

-- Logarytmy (24)
update public.zadania set dzial = 'Logarytmy'
where dzial is distinct from 'Logarytmy' and source_id in (
  'cke-m15-maj-z02', 'cke-m15-probna-z24', 'cke-m16-maj-z02', 'cke-m16-maj-z31', 'cke-m17-maj-z03',
  'cke-m18-maj-z01', 'cke-m19-maj-z01', 'cke-m20-czerwiec-z03', 'cke-m20-probna-z03', 'cke-m21-maj-z04',
  'cke-m21-probna-z02', 'cke-m22-maj-z03', 'cke-m23-maj-z04', 'cke-m23-probna-ix-z02', 'cke-m23-przykladowa-z02',
  'cke-m24-maj-p-z04', 'cke-m25-maj-z03', 'mp-2024-cze-z04', 'mp-2026-maj-z04', 'mr-2018-maj-z03',
  'mr-2019-maj-z01', 'mr-2021-maj-z06', 'mr-2022-maj-z01', 'mr-2024-maj-z05'
);

-- Pierwiastki (19)
update public.zadania set dzial = 'Pierwiastki'
where dzial is distinct from 'Pierwiastki' and source_id in (
  'cke-m15-przykladowa-z03', 'cke-m15-przykladowa-z07', 'cke-m17-maj-z02', 'cke-m18-maj-z02', 'cke-m20-probna-z05',
  'cke-m21-probna-z01', 'cke-m22-maj-z01', 'cke-m23-maj-z02', 'cke-m25-maj-z01', 'e8-2019-maj-z04',
  'e8-2020-maj-z06', 'e8-2021-maj-z07', 'e8-2022-maj-z08', 'e8-2023-maj-z05', 'e8-2025-maj-z07',
  'e8-2026-maj-z03', 'mp-2026-maj-z01', 'mr-2015-maj-z03', 'mr-2017-maj-z01'
);

-- Potęgi (32)
update public.zadania set dzial = 'Potęgi'
where dzial is distinct from 'Potęgi' and source_id in (
  'cke-m15-probna-z07', 'cke-m15-przykladowa-z04', 'cke-m15-przykladowa-z28', 'cke-m17-maj-z01', 'cke-m17-maj-z27',
  'cke-m18-maj-z03', 'cke-m19-maj-z02', 'cke-m20-czerwiec-z02', 'cke-m20-probna-z01', 'cke-m20-probna-z02',
  'cke-m21-maj-z01', 'cke-m21-probna-z04', 'cke-m22-maj-z05', 'cke-m23-probna-ix-z01', 'cke-m23-probna-xii-z01',
  'cke-m23-przykladowa-z01', 'cke-m24-maj-p-z02', 'cke-m25-maj-z02', 'e8-2019-maj-z03', 'e8-2019-maj-z14',
  'e8-2020-maj-z07', 'e8-2021-maj-z04', 'e8-2022-maj-z02', 'e8-2022-maj-z05', 'e8-2023-maj-z07',
  'e8-2024-maj-z07', 'e8-2025-maj-z08', 'e8-2026-maj-z04', 'mp-2024-cze-z02', 'mp-2026-maj-z03',
  'mp-2026-maj-z05', 'mr-2018-maj-z01'
);

-- Prawdopodobieństwo (46)
update public.zadania set dzial = 'Prawdopodobieństwo'
where dzial is distinct from 'Prawdopodobieństwo' and source_id in (
  'cke-m15-maj-z25', 'cke-m15-maj-z33', 'cke-m15-probna-z23', 'cke-m15-probna-z30', 'cke-m15-przykladowa-z23',
  'cke-m16-maj-z22', 'cke-m16-maj-z34', 'cke-m17-maj-z25', 'cke-m17-maj-z33', 'cke-m18-maj-z25',
  'cke-m18-maj-z33', 'cke-m19-maj-z25', 'cke-m19-maj-z30', 'cke-m20-czerwiec-z30', 'cke-m20-probna-z25',
  'cke-m20-probna-z30', 'cke-m21-maj-z26', 'cke-m21-maj-z34', 'cke-m21-probna-z27', 'cke-m22-maj-z34',
  'cke-m23-maj-z30', 'cke-m23-probna-ix-z19', 'cke-m23-probna-xii-z32', 'cke-m23-przykladowa-z28', 'cke-m24-maj-p-z30',
  'cke-m25-maj-z28', 'e8-2021-maj-z11', 'e8-2022-maj-z14', 'e8-2023-maj-z11', 'e8-2024-maj-z08',
  'e8-2025-maj-z10', 'e8-2026-maj-z06', 'mp-2024-cze-z30', 'mp-2026-maj-z30', 'mr-2015-maj-z11',
  'mr-2016-maj-z06', 'mr-2017-maj-z11', 'mr-2018-maj-z09', 'mr-2019-maj-z04', 'mr-2020-cze-z03',
  'mr-2021-maj-z09', 'mr-2022-maj-z04', 'mr-2023-maj-z02', 'mr-2024-maj-z03', 'mr-2025-maj-z04',
  'mr-2026-maj-z02'
);

-- Procenty (26)
update public.zadania set dzial = 'Procenty'
where dzial is distinct from 'Procenty' and source_id in (
  'cke-m15-maj-z03', 'cke-m15-probna-z01', 'cke-m15-probna-z04', 'cke-m15-przykladowa-z09', 'cke-m16-maj-z03',
  'cke-m17-maj-z04', 'cke-m18-maj-z04', 'cke-m19-maj-z03', 'cke-m20-czerwiec-z04', 'cke-m20-probna-z04',
  'cke-m21-maj-z02', 'cke-m21-probna-z03', 'cke-m22-maj-z04', 'cke-m23-probna-xii-z02', 'cke-m23-przykladowa-z14',
  'e8-2019-maj-z06', 'e8-2019-maj-z16', 'e8-2020-maj-z13', 'e8-2021-maj-z06', 'e8-2022-maj-z01',
  'e8-2022-maj-z16', 'e8-2023-maj-z06', 'e8-2024-maj-z18', 'e8-2026-maj-z05', 'e8-2026-maj-z17',
  'mp-2026-maj-z02'
);

-- Równania (135)
update public.zadania set dzial = 'Równania'
where dzial is distinct from 'Równania' and source_id in (
  'cke-m15-maj-z01', 'cke-m15-maj-z05', 'cke-m15-maj-z06', 'cke-m15-maj-z07', 'cke-m15-maj-z12',
  'cke-m15-maj-z26', 'cke-m15-maj-z27', 'cke-m15-maj-z31', 'cke-m15-probna-z03', 'cke-m15-probna-z25',
  'cke-m15-probna-z26', 'cke-m15-probna-z29', 'cke-m15-przykladowa-z08', 'cke-m15-przykladowa-z15', 'cke-m15-przykladowa-z16',
  'cke-m15-przykladowa-z24', 'cke-m15-przykladowa-z25', 'cke-m16-maj-z05', 'cke-m16-maj-z06', 'cke-m16-maj-z09',
  'cke-m16-maj-z27', 'cke-m16-maj-z28', 'cke-m17-maj-z06', 'cke-m17-maj-z07', 'cke-m17-maj-z08',
  'cke-m17-maj-z26', 'cke-m18-maj-z05', 'cke-m18-maj-z07', 'cke-m18-maj-z26', 'cke-m18-maj-z27',
  'cke-m18-maj-z28', 'cke-m19-maj-z04', 'cke-m19-maj-z05', 'cke-m19-maj-z06', 'cke-m19-maj-z26',
  'cke-m19-maj-z27', 'cke-m19-maj-z28', 'cke-m20-czerwiec-z05', 'cke-m20-czerwiec-z06', 'cke-m20-czerwiec-z10',
  'cke-m20-czerwiec-z26', 'cke-m20-czerwiec-z27', 'cke-m20-czerwiec-z28', 'cke-m20-probna-z06', 'cke-m20-probna-z07',
  'cke-m20-probna-z08', 'cke-m20-probna-z26', 'cke-m20-probna-z27', 'cke-m20-probna-z28', 'cke-m21-maj-z06',
  'cke-m21-maj-z08', 'cke-m21-maj-z29', 'cke-m21-maj-z30', 'cke-m21-maj-z32', 'cke-m21-probna-z05',
  'cke-m21-probna-z06', 'cke-m21-probna-z07', 'cke-m21-probna-z29', 'cke-m21-probna-z30', 'cke-m22-maj-z06',
  'cke-m22-maj-z07', 'cke-m22-maj-z08', 'cke-m22-maj-z29', 'cke-m22-maj-z31', 'cke-m23-maj-z01',
  'cke-m23-maj-z06', 'cke-m23-maj-z07', 'cke-m23-maj-z08', 'cke-m23-maj-z09', 'cke-m23-maj-z10',
  'cke-m23-maj-z11', 'cke-m23-probna-ix-z06', 'cke-m23-probna-ix-z07', 'cke-m23-probna-ix-z08', 'cke-m23-probna-ix-z09',
  'cke-m23-probna-xii-z03', 'cke-m23-probna-xii-z08', 'cke-m23-probna-xii-z10', 'cke-m23-probna-xii-z12', 'cke-m23-probna-xii-z13',
  'cke-m23-przykladowa-z05', 'cke-m23-przykladowa-z07', 'cke-m23-przykladowa-z08', 'cke-m24-maj-p-z01', 'cke-m24-maj-p-z06',
  'cke-m24-maj-p-z07', 'cke-m24-maj-p-z09', 'cke-m24-maj-p-z10', 'cke-m24-maj-p-z11', 'cke-m25-maj-z06',
  'cke-m25-maj-z07', 'cke-m25-maj-z09', 'cke-m25-maj-z10', 'e8-2019-maj-z18', 'e8-2020-maj-z18',
  'e8-2026-maj-z07', 'e8-2026-maj-z15', 'mp-2024-cze-z01', 'mp-2024-cze-z06', 'mp-2024-cze-z07',
  'mp-2024-cze-z09', 'mp-2024-cze-z10', 'mp-2024-cze-z11', 'mp-2026-maj-z08', 'mp-2026-maj-z09',
  'mp-2026-maj-z10', 'mp-2026-maj-z11', 'mr-2015-maj-z01', 'mr-2015-maj-z08', 'mr-2015-maj-z13',
  'mr-2016-maj-z08', 'mr-2016-maj-z12', 'mr-2017-maj-z07', 'mr-2017-maj-z12', 'mr-2018-maj-z02',
  'mr-2018-maj-z12', 'mr-2019-maj-z08', 'mr-2019-maj-z13', 'mr-2020-cze-z06', 'mr-2020-cze-z11',
  'mr-2021-maj-z04', 'mr-2021-maj-z07', 'mr-2021-maj-z11', 'mr-2022-maj-z06', 'mr-2022-maj-z07',
  'mr-2022-maj-z09', 'mr-2022-maj-z12', 'mr-2023-maj-z04', 'mr-2023-maj-z09', 'mr-2023-maj-z11',
  'mr-2024-maj-z12', 'mr-2025-maj-z02', 'mr-2025-maj-z05', 'mr-2026-maj-z03', 'mr-2026-maj-z05'
);

-- Statystyka (34)
update public.zadania set dzial = 'Statystyka'
where dzial is distinct from 'Statystyka' and source_id in (
  'cke-m15-maj-z24', 'cke-m15-probna-z20', 'cke-m16-maj-z25', 'cke-m16-maj-z26', 'cke-m17-maj-z24',
  'cke-m18-maj-z23', 'cke-m19-maj-z23', 'cke-m20-czerwiec-z23', 'cke-m20-probna-z23', 'cke-m21-maj-z28',
  'cke-m21-probna-z28', 'cke-m22-maj-z28', 'cke-m23-maj-z29', 'cke-m23-probna-ix-z24', 'cke-m23-probna-xii-z33',
  'cke-m23-przykladowa-z30', 'cke-m24-maj-p-z28', 'cke-m24-maj-p-z29', 'cke-m25-maj-z29', 'cke-m25-maj-z30',
  'e8-2019-maj-z07', 'e8-2020-maj-z08', 'e8-2021-maj-z01', 'e8-2021-maj-z10', 'e8-2024-maj-z01',
  'e8-2024-maj-z03', 'e8-2025-maj-z01', 'e8-2025-maj-z04', 'e8-2026-maj-z01', 'e8-2026-maj-z09',
  'mp-2024-cze-z28', 'mp-2024-cze-z29', 'mp-2026-maj-z31', 'mp-2026-maj-z32'
);

-- Trygonometria (57)
update public.zadania set dzial = 'Trygonometria'
where dzial is distinct from 'Trygonometria' and source_id in (
  'cke-m15-maj-z14', 'cke-m15-maj-z15', 'cke-m15-probna-z15', 'cke-m15-przykladowa-z14', 'cke-m15-przykladowa-z17',
  'cke-m16-maj-z17', 'cke-m17-maj-z14', 'cke-m17-maj-z18', 'cke-m17-maj-z22', 'cke-m18-maj-z14',
  'cke-m19-maj-z13', 'cke-m20-czerwiec-z19', 'cke-m20-czerwiec-z31', 'cke-m20-probna-z13', 'cke-m21-maj-z16',
  'cke-m21-maj-z18', 'cke-m21-probna-z19', 'cke-m21-probna-z20', 'cke-m21-probna-z32', 'cke-m22-maj-z16',
  'cke-m22-maj-z32', 'cke-m23-maj-z18', 'cke-m23-maj-z19', 'cke-m23-probna-ix-z18', 'cke-m23-probna-ix-z21',
  'cke-m23-probna-xii-z18', 'cke-m23-probna-xii-z24', 'cke-m23-przykladowa-z16', 'cke-m23-przykladowa-z22', 'cke-m24-maj-p-z18',
  'cke-m24-maj-p-z19', 'cke-m25-maj-z17', 'cke-m25-maj-z18', 'mp-2024-cze-z18', 'mp-2024-cze-z19',
  'mp-2026-maj-z18', 'mp-2026-maj-z23', 'mr-2015-maj-z04', 'mr-2016-maj-z11', 'mr-2017-maj-z08',
  'mr-2017-maj-z10', 'mr-2018-maj-z11', 'mr-2019-maj-z02', 'mr-2019-maj-z14', 'mr-2020-cze-z05',
  'mr-2020-cze-z09', 'mr-2021-maj-z01', 'mr-2021-maj-z12', 'mr-2021-maj-z13', 'mr-2022-maj-z03',
  'mr-2022-maj-z11', 'mr-2023-maj-z06', 'mr-2023-maj-z08', 'mr-2024-maj-z08', 'mr-2024-maj-z10',
  'mr-2025-maj-z09', 'mr-2026-maj-z07'
);

-- Ułamki (12)
update public.zadania set dzial = 'Ułamki'
where dzial is distinct from 'Ułamki' and source_id in (
  'cke-m21-maj-z05', 'e8-2019-maj-z19', 'e8-2020-maj-z02', 'e8-2021-maj-z03', 'e8-2021-maj-z16',
  'e8-2022-maj-z11', 'e8-2023-maj-z01', 'e8-2024-maj-z02', 'e8-2024-maj-z04', 'e8-2024-maj-z16',
  'e8-2025-maj-z02', 'e8-2025-maj-z16'
);

commit;
