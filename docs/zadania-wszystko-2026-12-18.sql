-- Szybka Matematyka - wszystkie poprawki zadań (18.12.2026)
-- Jeden plik do uruchomienia w Supabase SQL Editor.
--
-- Zawiera:
--   0) 44 starsze poprawki z 18.11.2026 (już zastosowane w bazie, powtarzalne)
--   1) 12 korekt odpowiedzi
--   2) 69 korekt treści zadań z walcem (π≈3,14 -> 3,1416)
--   3) 10 korekt opcji zadań wyboru (jsonb)
--   4) 6 korekt treści zadań z dwusieczną + 1 porównania
--   5) 52 nowe/poprawione zadania z data/tasks-cache (45 nowych + 7 poprawionych/fallback)
--
-- Plik jest idempotentny: można go uruchomić ponownie.
-- Uruchom w Supabase SQL Editor. Nie modyfikuje struktury bazy.

begin;

-- ===== 0. STARSZE POPRAWKI Z 18.11.2026 (44, już zastosowane; powtarzalne) =====
update public.tasks
set options = (
  select jsonb_agg(case when elem = '20' then '18' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '18'
where id = '7534742b-8704-40e0-b0a3-d3743ff45bce';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '7' then '23' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '23'
where id = 'a513b58b-da21-4e65-beea-3859b03ac13f';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '190' then '90' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '90'
where id = '76f657e1-af80-40cf-869e-182308a46373';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '38' then '29' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '29'
where id = 'fe7b64ee-662d-4e30-98be-eb2ce2620f09';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '2' then '-0.6' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '-0.6'
where id = 'afc659f5-ffca-44cc-9880-189702dc4589';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '58' then '56' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '56'
where id = '1af0622e-a101-4379-bf10-611d813e1833';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '-3' then '-6.86' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '-6.86'
where id = '27c6ef42-e4c3-42bd-9aa7-1d02112f7f4d';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '56' then '46' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '46'
where id = 'ccf5fc63-2d38-4a7b-ae15-3930d28f97b4';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '10' then '-6' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '-6'
where id = 'ef779769-e9b6-4d60-b033-1b0f39e3a42e';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '7' then '5' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '5'
where id = '965cd508-37d8-4ba4-83d9-e2dfa26a007e';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '113' then '81' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '81'
where id = 'b11b2734-f3e1-46c0-9d9c-67257754ae85';

update public.tasks set correct_answer = '57' where id = '3ad58ee2-6eb5-4590-96b2-d2d633f4f6e8';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '65' then '61' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '61'
where id = 'f3de92fd-206f-42c0-ac82-b27639f13232';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '116' then '241' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '241'
where id = 'ffe79e48-08d4-4059-9e25-ed14d287f82c';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '29' then '23' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '23'
where id = 'b614d580-d50e-4d61-8809-a98991394658';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '18' then '22' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '22'
where id = '10c5152f-e275-4d60-93b4-2356acc8926c';

update public.tasks set correct_answer = '12' where id = 'e4388b8d-b697-4093-818a-2aac6bb57012';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '5' then '8' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '8'
where id = '804d31d0-d20f-48f1-b95c-9ee3eedcae91';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '-14' then '-19' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '-19'
where id = '218945ea-915e-4d0a-8b48-5364b17305a7';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '20' then '4' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '4'
where id = 'b17b1c59-9b76-48f8-a426-04565a42351d';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '29' then '31' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '31'
where id = 'b3ae9e6d-26b7-40cd-95ae-464ab8b97d8d';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '30' then '22' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '22'
where id = 'a1109b8a-21c3-4989-94c3-a1d1d74ce633';

update public.tasks set correct_answer = '37' where id = '568336fe-ab31-44fb-8f65-9dabfcc298ba';

update public.tasks set correct_answer = '72' where id = 'aa90ae1d-f332-4e92-9844-8b757ee59e30';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '31' then '24' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '24'
where id = 'f0a42b32-cb61-46c5-9e10-4fccbe98a4b3';

update public.tasks set correct_answer = '33' where id = '34c8fcc8-8218-40b8-a6dd-b4b848f228e0';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '20' then '16' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '16'
where id = '12e9fe25-cfc6-43ac-aa97-d7fd2d90055d';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '12' then '-3' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '-3'
where id = '303a345a-d708-480e-88b8-838d4607fed7';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '6' then '9' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '9'
where id = 'bcdedc82-6049-4aee-86a2-2a0457604286';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '46' then '61' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '61'
where id = '4dafbbf6-37e1-4c92-b8c4-42682f263005';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '57' then '67' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '67'
where id = '16e41697-0e15-41b4-9f69-cc9853fa132e';

update public.tasks set correct_answer = '78' where id = 'a38f33fd-0f56-402e-a01e-c86876ed2807';

update public.tasks set correct_answer = '22' where id = '4d706b05-12ce-4da4-bb66-f2e3b5398da3';

update public.tasks set correct_answer = '-274' where id = 'b9ec333d-1ef6-4cf2-bdbd-a92fb5e22625';

update public.tasks set correct_answer = '50' where id = '325987ee-b6c3-45f7-bed5-12792409a379';

update public.tasks set correct_answer = '19' where id = 'ba4f578a-5919-4891-aa1f-94027f96f18f';

update public.tasks set correct_answer = '33' where id = '3f6fa20f-6847-411d-af79-aea2c2fb1187';

update public.tasks set correct_answer = '13.29' where id = '807f646f-1738-4e18-8fe7-ec86d0e2143c';

update public.tasks set correct_answer = '9.9' where id = '74950420-542d-4e76-818a-3af976fd66f6';

update public.tasks set correct_answer = '0.68' where id = '046af79d-aa8b-4d94-be79-3c0dcbac407f';

update public.tasks set correct_answer = '18' where id = '9424496e-e443-4a89-8504-ff7d5df26436';

update public.tasks set correct_answer = '43' where id = 'fd7c10de-7f98-4232-a8fa-1a830af39e5e';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '103' then '128' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '128'
where id = 'a52a6d8f-1c4e-44b5-af75-31fdc02a7996';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '82' then '91' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '91'
where id = '633cedff-b099-4640-8344-1a22f0b8b0a4';

-- ===== 1. KOREKTY ODPOWIEDZI (12) =====
update public.tasks set correct_answer = '6/5' where id = '15da8d93-e415-4f1b-b476-d7c4236318ed';
update public.tasks set correct_answer = '$-1$' where id = 'd7ff6600-dc49-4ed4-a56a-4e8c937cac2f';
update public.tasks set correct_answer = '$$6$$' where id = 'db170f7d-d910-432e-ac75-2ebd898bc192';
update public.tasks set correct_answer = '20/7' where id = 'f5542699-222a-43ba-ac2a-936ab66f2b12';
update public.tasks set correct_answer = '2' where id = '2cf4aa42-2413-4047-94cc-35746bd6449c';
update public.tasks set correct_answer = '4' where id = '41255137-c8d5-4efb-8a5a-96316c76fd5a';
update public.tasks set correct_answer = '13/12' where id = '632c16cb-e5da-4c58-a9d7-864ca0e109ef';
update public.tasks set correct_answer = '12' where id = '8f3d8860-908c-4d4d-a4e2-34d40f6a7dd8';
update public.tasks set correct_answer = '11' where id = '9b96bc7a-80f8-49fd-8c0b-da49855c863c';
update public.tasks set correct_answer = '$2\sqrt{17} - 7$' where id = '9c3365ee-e546-42cf-a210-1986e88b7ea5';
update public.tasks set correct_answer = '-24' where id = '7c759f3c-0c8e-403d-9788-1f269d287a5e';
update public.tasks set correct_answer = '7' where id = '9c99b99d-e530-4a22-9225-caf3c9db159d';

-- ===== 2. KOREKTY OPCJI ZADAŃ WYBORU (10, jsonb) =====
update public.tasks
set options = (
  select jsonb_agg(case when elem = '$3\frac{7}{15}$' then '$3\frac{11}{15}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$3\frac{11}{15}$'
where id = '0e3d9736-6bf9-4387-8764-e35477eb7c50';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$\frac{5}{6}$' then '$\frac{5}{12}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$\frac{5}{12}$'
where id = '0f5fe2a7-97a7-4371-9160-2fc75257c10c';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$\frac{11}{12}$' then '$\frac{13}{12}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$\frac{13}{12}$'
where id = '1e3ba50d-903a-4274-a1fd-303b6117ad3f';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$5$' then '$9$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$9$'
where id = 'f4fa9dd6-2832-44fe-81d4-ff4b823d695f';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$1\frac{1}{8}$' then '$\frac{7}{8}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$\frac{7}{8}$'
where id = 'fd0f1122-8a7d-41dd-b204-9216930f1b4f';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$\frac{2}{3}$' then '$\frac{11}{12}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$\frac{11}{12}$'
where id = '38890e68-22d2-46e1-9f28-7dbceec7d178';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '30' then '26' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '26'
where id = '8bf4d0ff-7707-4a79-a75c-0d3c47724177';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '1024' then '32' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '32'
where id = 'dd7cbca7-bb8a-4aba-bbd2-1c03e7d2cbd6';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '3' then '5/2' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '5/2'
where id = 'b34c405f-61ba-47ff-9523-52d61a3f2381';

update public.tasks
set options = (
  select jsonb_agg(case when elem = '$7 \cdot \frac{1}{2} - \frac{3}{4} \cdot \frac{3}{2} = \frac{7}{2} - \frac{9}{8} = \frac{28}{8} - \frac{9}{8} = \frac{19}{8}$' then '$\frac{19}{8}$' else elem end order by ord)
  from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
),
    correct_answer = '$\frac{19}{8}$'
where id = '9fa1e3ee-11e3-4337-99d7-786f8c1847de';

-- ===== 3. WALEC: π≈3,14 -> π≈3,1416 (69) =====
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '00859189-14fc-4da6-836f-235777fa60b6' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '0108e956-46a6-497f-82a1-6f46e8c9c8dc' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '01b38d0c-0303-4f05-91ec-943067c488ef' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '037fdf70-0a2f-4c62-9bb2-920f99e748ee' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '0a53d885-9df3-4da2-b35e-2e3704482529' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '168538d3-c992-4fa4-a847-096f5aeba935' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '16e88c61-645f-4c6d-9acd-a6cfee074894' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '17063903-dacf-47ff-b4aa-dba0d1bdf0c0' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '20b459bd-5ecd-4189-b440-9fbdf22c83af' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '23a0c40a-4e70-4713-96ff-d9b45ef33e2f' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '274215bb-0442-4c62-b08b-c37793fb5940' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'c961a817-0f6e-4de8-a905-3c28e403fb74' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'cc403b7e-80ca-4229-aa4e-f9a7af03f2c6' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'cdbf8e3f-0a65-4e71-bd15-3adef84180ce' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'cff7e212-5a0b-41df-a3d8-5246c00833d7' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'd37ba331-6ee9-4e94-971a-59b8321be6de' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'd76596ff-5d99-468e-848c-d2514cd1ea76' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'd93b6bec-fa5d-4fe0-85be-f45f09398a2d' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'e542e222-e7d7-4036-a884-6a6465161335' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'ec582f91-9d3e-407e-8c56-08e8adf83d51' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'ee0e7322-0745-43d6-bbd0-ce89a41bfd7d' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'f01e3bb2-4cd2-4e3c-871b-53e8dea43f22' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'f10e436f-36a3-45ba-926a-b1a98ddee029' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'f1b03beb-d3e9-4aa4-9fb3-0d0581a5c363' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'fcae8298-e946-4b1e-b412-c22341e73edb' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'fd6a7c3d-4950-4916-a0cf-dba3a89f4003' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'ffbb2787-9cd0-45f7-a08f-87e620e7c859' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '2fe6852b-256e-428a-9291-bd965c806856' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '345d742e-4bf6-4205-b784-0f5780d24008' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '35484e53-31e2-4529-aa36-7d78236322cc' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '35900a0c-90c9-41f3-b4cc-8b627a2addab' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '3a4f3029-e135-462e-afc0-24abbaf6af38' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '3cdca911-40b2-48bd-a922-af557ed6b2f0' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '436a0853-fdcb-4ae2-b0e6-30eca62780b4' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '44a6eb73-bcbc-451b-a39d-590ac20d6d8b' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '4e514ae6-5529-4316-8172-d2b88a2cf16f' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '591e13d4-578e-4661-a017-10337b447406' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '5a7f6d7b-e93e-4e2b-aad1-65a6248972b4' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '5d2ff7b8-8c7c-44ac-b0fd-98566dfd4a71' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '5e8d925e-9f05-424b-a450-71573903b015' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '5fa2e4d6-ea4b-471a-bdce-20423df45684' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '629226b7-5d1d-4478-ae70-79903477a71e' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '6419ca02-adcc-4faf-85e7-772a2900aa00' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '64e4e88d-fc35-47af-854d-f7a03983c1a8' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '6b0c8e71-4966-460e-b943-ace9eec83517' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '6efeca62-b031-4cd3-85cc-7ec323ae6ae7' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '754a718a-f631-4ae8-9f54-194ce899cf07' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '7c1089c2-36ac-4bb4-a69f-1971d65fad79' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '801c513e-ea89-4158-848b-d91ed27d477b' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '828db8fd-c139-4060-b2a5-d5ef217c820e' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '82a0784b-3f4c-4795-8e16-1689e644b8e2' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '8fa70adf-9787-4826-a646-0494b3146b8e' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '92b1b2c7-09f1-40e8-b797-886bee47adff' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '95916198-4c9e-4fcb-8052-a41ee4b7f5a2' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '96571b23-72ad-4d8d-9b8d-d6ed32976e7e' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '9a109104-6db4-45d4-974a-7c9c6fd0e677' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = '9f638502-5e74-4283-a669-fb3677bc6c53' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'a48d6c88-3ae5-4cd5-833f-5c18bbf9dddf' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'a7cd1a92-7f03-41a0-9c2a-95d6ae5b46d5' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'a7fb0031-b845-4a5d-a755-cc62f2fcddfa' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'a844a9e8-8cb4-459c-8f25-162de22330d8' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'a8e79417-34d6-4e58-919c-3578632bf8f9' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'ab1569f9-fd1e-4898-8c0f-ab0ec4a94bb7' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'ac380db8-85cf-498e-b149-62b76289c516' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'b723db51-4486-4ba2-adfb-0f40e395f974' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'baa8c8d4-351c-406d-ae2d-13db0712dd54' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'c1d8b88b-4ce5-46a3-ae58-e9562b054632' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'c522f2a7-521b-4c45-8b72-80ac090dab84' and content not like '%3{,}1416%' and content not like '%3,1416%';
update public.tasks set content = replace(replace(content, '3{,}14', '3{,}1416'), '3,14', '3,1416') where id = 'c5ade569-9fcf-41e1-869e-9df8a0689b1e' and content not like '%3{,}1416%' and content not like '%3,1416%';

-- ===== 4. KOREKTY TREŚCI ZADAŃ (6 dwusieczna + 1 porównanie) =====
update public.tasks
set content = 'W trójkącie $|AB|=30$, $|AC|=18$, $|BC|=32$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = '8_klasa' and category = 'geometria' and topic = 'symetralna_i_dwusieczna'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=10$, $|AC|=6$, $|BC|=32$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = '8_klasa' and category = 'geometria' and topic = 'symetralna_i_dwusieczna'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=10$, $|AC|=9$, $|BC|=38$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'W trójkącie $|AB|=18$, $|AC|=27$, $|BC|=30$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = '8_klasa' and category = 'geometria' and topic = 'symetralna_i_dwusieczna'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=6$, $|AC|=9$, $|BC|=30$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'W trójkącie $|AB|=10$, $|AC|=15$, $|BC|=20$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = 'matura_podstawowa' and category = 'geometria' and topic = 'tales_dwusieczna_okrag'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=4$, $|AC|=6$, $|BC|=20$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'W trójkącie $|AB|=14$, $|AC|=35$, $|BC|=42$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = 'matura_podstawowa' and category = 'geometria' and topic = 'tales_dwusieczna_okrag'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=6$, $|AC|=15$, $|BC|=42$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.'
where exam_type = 'matura_podstawowa' and category = 'geometria' and topic = 'tales_dwusieczna_okrag'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $|AB|=10$, $|AC|=9$, $|BC|=38$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.';

update public.tasks
set content = 'Która liczba jest większa: $-6$ czy $-2$?',
    correct_answer = '-2',
    options = (
      select jsonb_agg(case when elem = '-6' then '-2' else elem end order by ord)
      from jsonb_array_elements_text(options) with ordinality as t(elem, ord)
    )
where exam_type = '8_klasa' and category = 'uklad_wspolrzednych' and topic = 'os_liczbowa'
  and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Która liczba jest większa: $-6$ czy $-6$?';

-- ===== 5. NOWE I POPRAWIONE ZADANIA Z CACHE (52) =====
insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Ile końców ma prosta?', '0', '["0", "1", "2", "nieskończenie wiele"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Ile końców ma prosta?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Która figura ma dokładnie jeden koniec?', 'półprosta', '["prosta", "półprosta", "odcinek", "okrąg"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Która figura ma dokładnie jeden koniec?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Dwie proste na płaszczyźnie, które nie mają punktu wspólnego, nazywamy:', 'równoległymi', '["prostopadłymi", "równoległymi", "przecinającymi się", "skosnymi"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Dwie proste na płaszczyźnie, które nie mają punktu wspólnego, nazywamy:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Odcinek $AB$ ma $9$ cm. Punkt $C$ jest jego środkiem. Ile wynosi $|AC|$?', '4,5 cm', '["9 cm", "4,5 cm", "18 cm", "3 cm"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Odcinek $AB$ ma $9$ cm. Punkt $C$ jest jego środkiem. Ile wynosi $|AC|$?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 2, 'Punkt $B$ leży między $A$ i $C$. Jeśli $|AB|=14$ cm i $|BC|=6$ cm, to $|AC|$ wynosi:', '20 cm', '["8 cm", "20 cm", "14 cm", "6 cm"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Punkt $B$ leży między $A$ i $C$. Jeśli $|AB|=14$ cm i $|BC|=6$ cm, to $|AC|$ wynosi:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Dwa odcinki są równe, gdy:', 'mają taką samą długość', '["mają taką samą długość", "mają ten sam kierunek", "leżą na tej samej prostej", "mają wspólny koniec"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Dwa odcinki są równe, gdy:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Proste prostopadłe przecinają się pod kątem:', '90°', '["45°", "60°", "90°", "180°"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Proste prostopadłe przecinają się pod kątem:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Ile punktów wspólnych mają dwie różne proste prostopadłe?', '1', '["0", "1", "2", "nieskończenie wiele"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Ile punktów wspólnych mają dwie różne proste prostopadłe?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Odległość punktu od prostej to długość odcinka:', 'prostopadłego do prostej', '["równoległego do prostej", "prostopadłego do prostej", "łączącego punkt z dowolnym punktem prostej", "najdłuższego z punktu do prostej"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Odległość punktu od prostej to długość odcinka:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'proste_i_odcinki', 1, 'Odcinek ma $24$ cm. Podzielono go na $4$ równe części. Długość każdej części wynosi:', '6 cm', '["4 cm", "6 cm", "8 cm", "12 cm"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'proste_i_odcinki'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Odcinek ma $24$ cm. Podzielono go na $4$ równe części. Długość każdej części wynosi:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'liczby', 'notacja_wykladnicza', 2, 'Zapisz liczbę $0,00042$ w notacji wykładniczej.', '$4,2\cdot10^{-4}$', '["$4,2\\cdot10^{-4}$", "$4,2\\cdot10^{-5}$", "$4,2\\cdot10^{-3}$", "$42\\cdot10^{-3}$"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'liczby' and t.topic = 'notacja_wykladnicza'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Zapisz liczbę $0,00042$ w notacji wykładniczej.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'algebra', 'wyrazenia_wymierne', 2, 'Podaj dziedzinę wyrażenia $\frac{1}{x+6}$.', '$x\ne-6$', '["$x\\ne6$", "$x\\ne-6$", "$x>6$", "$x\\ne0$"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'algebra' and t.topic = 'wyrazenia_wymierne'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Podaj dziedzinę wyrażenia $\frac{1}{x+6}$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'algebra', 'wyrazenia_wymierne', 2, 'Uprość $\frac{x^2-1}{x-1}$ dla $x\ne1$.', '$x+1$', '["$x-1$", "$x+1$", "$x$", "$1$"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'algebra' and t.topic = 'wyrazenia_wymierne'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Uprość $\frac{x^2-1}{x-1}$ dla $x\ne1$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'geometria', 'tales_dwusieczna_okrag', 2, 'Kąt środkowy ma $140^\circ$. Oblicz kąt wpisany oparty na tym samym łuku.', '70°', '["35°", "70°", "140°", "280°"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'geometria' and t.topic = 'tales_dwusieczna_okrag'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Kąt środkowy ma $140^\circ$. Oblicz kąt wpisany oparty na tym samym łuku.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'geometria', 'tales_dwusieczna_okrag', 2, 'Kąt wpisany ma $41^\circ$. Oblicz kąt środkowy oparty na tym samym łuku.', '82°', '["20,5°", "41°", "82°", "123°"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'geometria' and t.topic = 'tales_dwusieczna_okrag'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Kąt wpisany ma $41^\circ$. Oblicz kąt środkowy oparty na tym samym łuku.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'zadania_tekstowe', 'zadania_tekstowe', 2, 'Marek ma $50$ zł. Kupił $3$ bilety po $7,50$ zł. Ile pieniędzy mu zostało?', '27,50 zł', '["20,50 zł", "22,50 zł", "27,50 zł", "29,50 zł"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'zadania_tekstowe' and t.topic = 'zadania_tekstowe'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Marek ma $50$ zł. Kupił $3$ bilety po $7,50$ zł. Ile pieniędzy mu zostało?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'zadania_tekstowe', 'zadania_tekstowe', 1, 'Prostokąt ma boki $9$ cm i $4$ cm. Oblicz jego obwód.', '26 cm', '["13 cm", "26 cm", "36 cm", "72 cm"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'zadania_tekstowe' and t.topic = 'zadania_tekstowe'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Prostokąt ma boki $9$ cm i $4$ cm. Oblicz jego obwód.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'trygonometria', 'twierdzenie_sinusow_cosinusow', 2, 'W trójkącie boki $5$ i $7$ tworzą kąt $60^\circ$. Oblicz $c^2$, gdzie $c$ jest trzecim bokiem.', '39', '["35", "39", "49", "74"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'trygonometria' and t.topic = 'twierdzenie_sinusow_cosinusow'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie boki $5$ i $7$ tworzą kąt $60^\circ$. Oblicz $c^2$, gdzie $c$ jest trzecim bokiem.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'trygonometria', 'twierdzenie_sinusow_cosinusow', 2, 'W trójkącie $a=8$, $\alpha=30^\circ$, $\beta=90^\circ$. Oblicz $b$.', '16', '["4", "8", "16", "16\\sqrt{3}"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'trygonometria' and t.topic = 'twierdzenie_sinusow_cosinusow'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'W trójkącie $a=8$, $\alpha=30^\circ$, $\beta=90^\circ$. Oblicz $b$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'obliczenia_praktyczne', 'czas_droga_predkosc', 2, 'Pociąg jedzie z prędkością $90$ km/h przez $2,5$ h. Jaką drogę pokona?', '225 km', '["180 km", "225 km", "250 km", "360 km"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'obliczenia_praktyczne' and t.topic = 'czas_droga_predkosc'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Pociąg jedzie z prędkością $90$ km/h przez $2,5$ h. Jaką drogę pokona?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'obliczenia_praktyczne', 'czas_droga_predkosc', 2, 'Turysta przeszedł $6$ km w $1,5$ h. Z jaką średnią prędkością szedł?', '4 km/h', '["3 km/h", "4 km/h", "6 km/h", "9 km/h"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'obliczenia_praktyczne' and t.topic = 'czas_droga_predkosc'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Turysta przeszedł $6$ km w $1,5$ h. Z jaką średnią prędkością szedł?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'liczby', 'system_rzymski', 2, 'Zapisz liczbę $2026$ cyframi rzymskimi.', 'MMXXVI', '["MMXXVI", "MMXXIV", "MCMXXVI", "MMXVI"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'liczby' and t.topic = 'system_rzymski'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Zapisz liczbę $2026$ cyframi rzymskimi.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'optymalizacja', 'zadania_optymalizacyjne', 2, 'Prostokąt ma obwód $14$. Jaki jest bok kwadratu o największym polu przy tym obwodzie?', '3,5', '["3", "3,5", "4", "7"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'optymalizacja' and t.topic = 'zadania_optymalizacyjne'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Prostokąt ma obwód $14$. Jaki jest bok kwadratu o największym polu przy tym obwodzie?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'optymalizacja', 'zadania_optymalizacyjne', 2, 'Suma dwóch liczb wynosi $20$. Jaki jest największy możliwy iloczyn tych liczb?', '100', '["80", "90", "100", "400"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'optymalizacja' and t.topic = 'zadania_optymalizacyjne'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Suma dwóch liczb wynosi $20$. Jaki jest największy możliwy iloczyn tych liczb?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'optymalizacja', 'zadania_optymalizacyjne', 2, 'Funkcja $P(x)=-x^2+8x$ opisuje pole pewnej figury. Dla jakiego $x$ pole jest największe?', '4', '["2", "4", "6", "8"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'optymalizacja' and t.topic = 'zadania_optymalizacyjne'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Funkcja $P(x)=-x^2+8x$ opisuje pole pewnej figury. Dla jakiego $x$ pole jest największe?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Symetralna odcinka to prosta:', 'prostopadła do odcinka i przechodząca przez jego środek', '["przechodząca przez jeden z końców odcinka", "prostopadła do odcinka i przechodząca przez jego środek", "równoległa do odcinka i przechodząca przez jego środek", "dzieląca odcinek na trzy równe części"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Symetralna odcinka to prosta:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Punkt $P$ leży na symetralnej odcinka $AB$ i $|PA|=7$ cm. Ile wynosi $|PB|$?', '7 cm', '["3,5 cm", "7 cm", "14 cm", "nie da się ustalić"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Punkt $P$ leży na symetralnej odcinka $AB$ i $|PA|=7$ cm. Ile wynosi $|PB|$?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Dwusieczna kąta $84^\circ$ dzieli go na dwa kąty o mierze:', '42°', '["21°", "42°", "84°", "168°"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Dwusieczna kąta $84^\circ$ dzieli go na dwa kąty o mierze:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Każdy punkt leżący na dwusiecznej kąta jest:', 'równie odległy od obu ramion kąta', '["równie odległy od obu ramion kąta", "bliżej jednego ramienia", "równie odległy od wierzchołka i ramion", "zawsze środkiem okręgu wpisanego"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Każdy punkt leżący na dwusiecznej kąta jest:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Środek okręgu wpisanego w trójkąt to punkt przecięcia:', 'dwusiecznych kątów', '["symetralnych boków", "dwusiecznych kątów", "wysokości", "środkowych"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Środek okręgu wpisanego w trójkąt to punkt przecięcia:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Odcinek $AB$ ma $18$ cm. Symetralna przecina go w punkcie $M$. Ile wynosi $|AM|$?', '9 cm', '["4,5 cm", "9 cm", "18 cm", "36 cm"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Odcinek $AB$ ma $18$ cm. Symetralna przecina go w punkcie $M$. Ile wynosi $|AM|$?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'Dwusieczna kąta $130^\circ$ dzieli go na dwa kąty o mierze:', '65°', '["65°", "130°", "260°", "32,5°"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Dwusieczna kąta $130^\circ$ dzieli go na dwa kąty o mierze:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'obliczenia_praktyczne', 'jednostki_i_pieniadze', 1, 'Zamień $3,2$ kg na gramy.', '3 200 g', '["32 g", "320 g", "3 200 g", "32 000 g"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'obliczenia_praktyczne' and t.topic = 'jednostki_i_pieniadze'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Zamień $3,2$ kg na gramy.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'kombinatoryka', 'statystyka_zaawansowana', 2, 'Oblicz średnią ważoną: $4$ (waga $2$), $6$ (waga $3$).', '5,2', '["4,8", "5,2", "5,6", "6,0"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'kombinatoryka' and t.topic = 'statystyka_zaawansowana'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Oblicz średnią ważoną: $4$ (waga $2$), $6$ (waga $3$).'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'kombinatoryka', 'statystyka_zaawansowana', 2, 'Oblicz medianę danych $8,2,5,5,1$.', '5', '["2", "5", "5,5", "8"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'kombinatoryka' and t.topic = 'statystyka_zaawansowana'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Oblicz medianę danych $8,2,5,5,1$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'funkcja_logarytmiczna', 2, 'Oblicz $\log_5 25$.', '2', '["1", "2", "5", "25"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'funkcja_logarytmiczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Oblicz $\log_5 25$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'funkcja_logarytmiczna', 2, 'Podaj dziedzinę funkcji $f(x)=\log_3(x+2)$.', '$x>-2$', '["$x>-2$", "$x\\ge-2$", "$x>2$", "$x\\ne-2$"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'funkcja_logarytmiczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Podaj dziedzinę funkcji $f(x)=\log_3(x+2)$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'uklad_wspolrzednych', 'os_liczbowa', 2, 'Oblicz odległość między liczbami $-7$ i $5$ na osi liczbowej.', '12', '["2", "7", "12", "35"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'uklad_wspolrzednych' and t.topic = 'os_liczbowa'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Oblicz odległość między liczbami $-7$ i $5$ na osi liczbowej.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'algebra', 'wielomiany', 2, 'Oblicz $W(2)$ dla $W(x)=x^3-3x^2+2$.', '-2', '["-2", "0", "2", "6"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'algebra' and t.topic = 'wielomiany'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Oblicz $W(2)$ dla $W(x)=x^3-3x^2+2$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'algebra', 'wielomiany', 2, 'Iloczyn $(x-3)(x+3)$ jest równy:', '$x^2-9$', '["$x^2-9$", "$x^2+9$", "$x^2-6x+9$", "$x^2+6x+9$"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'algebra' and t.topic = 'wielomiany'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Iloczyn $(x-3)(x+3)$ jest równy:'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'proporcjonalnosc_odwrotna', 1, 'Wielkości są odwrotnie proporcjonalne i $y=\frac{24}{x}$. Oblicz $y$ dla $x=8$.', '3', '["2", "3", "4", "192"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'proporcjonalnosc_odwrotna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Wielkości są odwrotnie proporcjonalne i $y=\frac{24}{x}$. Oblicz $y$ dla $x=8$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'proporcjonalnosc_odwrotna', 1, 'Wielkości są odwrotnie proporcjonalne i $y=\frac{24}{x}$. Oblicz $x$ dla $y=6$.', '4', '["2", "4", "6", "18"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'proporcjonalnosc_odwrotna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Wielkości są odwrotnie proporcjonalne i $y=\frac{24}{x}$. Oblicz $x$ dla $y=6$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'proporcjonalnosc_odwrotna', 2, 'Wielkości są odwrotnie proporcjonalne. Dla $x=4$ mamy $y=6$. Oblicz $y$ dla $x=12$.', '2', '["1", "2", "3", "18"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'proporcjonalnosc_odwrotna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Wielkości są odwrotnie proporcjonalne. Dla $x=4$ mamy $y=6$. Oblicz $y$ dla $x=12$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'proporcjonalnosc_odwrotna', 2, '$8$ pracowników wykona pracę w $6$ dni. W ilu dniach wykona ją $12$ pracowników, jeśli tempo pracy jest takie samo?', '4 dni', '["2 dni", "4 dni", "9 dni", "16 dni"]'::jsonb, 17
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'proporcjonalnosc_odwrotna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = '$8$ pracowników wykona pracę w $6$ dni. W ilu dniach wykona ją $12$ pracowników, jeśli tempo pracy jest takie samo?'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'funkcje', 'proporcjonalnosc_odwrotna', 1, 'Podaj dziedzinę funkcji $f(x)=\frac{3}{x}$.', '$x\ne0$', '["$x\\ne3$", "$x\\ne0$", "$x>0$", "$x\\ge0$"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'funkcje' and t.topic = 'proporcjonalnosc_odwrotna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') = 'Podaj dziedzinę funkcji $f(x)=\frac{3}{x}$.'
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 1, 'W trójkącie $|AB|=30$, $|AC|=18$, $|BC|=32$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', '20', '["10", "12", "6", "20"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=10$, $|AC|=6$, $|BC|=32$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=30$, $|AC|=18$, $|BC|=32$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 2, 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', '20', '["10", "18", "9", "20"]'::jsonb, 18
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=10$, $|AC|=9$, $|BC|=38$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'geometria', 'symetralna_i_dwusieczna', 3, 'W trójkącie $|AB|=18$, $|AC|=27$, $|BC|=30$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', '12', '["6", "18", "12", "9"]'::jsonb, 22
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'geometria' and t.topic = 'symetralna_i_dwusieczna'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=6$, $|AC|=9$, $|BC|=30$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=18$, $|AC|=27$, $|BC|=30$. Dwusieczna z $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'geometria', 'tales_dwusieczna_okrag', 1, 'W trójkącie $|AB|=10$, $|AC|=15$, $|BC|=20$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', '8', '["8", "6", "4", "12"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'geometria' and t.topic = 'tales_dwusieczna_okrag'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=4$, $|AC|=6$, $|BC|=20$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=10$, $|AC|=15$, $|BC|=20$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'geometria', 'tales_dwusieczna_okrag', 2, 'W trójkącie $|AB|=14$, $|AC|=35$, $|BC|=42$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', '12', '["30", "15", "12", "6"]'::jsonb, 18
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'geometria' and t.topic = 'tales_dwusieczna_okrag'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=6$, $|AC|=15$, $|BC|=42$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=14$, $|AC|=35$, $|BC|=42$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select 'matura_podstawowa', 'geometria', 'tales_dwusieczna_okrag', 3, 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', '20', '["10", "9", "20", "18"]'::jsonb, 22
where not exists (
  select 1 from public.tasks t
  where t.exam_type = 'matura_podstawowa' and t.category = 'geometria' and t.topic = 'tales_dwusieczna_okrag'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('W trójkącie $|AB|=10$, $|AC|=9$, $|BC|=38$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.', 'W trójkącie $|AB|=40$, $|AC|=36$, $|BC|=38$. Dwusieczna z wierzchołka $A$ dzieli $BC$. Oblicz $|BD|$.')
);

insert into public.tasks (exam_type, category, topic, difficulty, content, correct_answer, options, xp_reward)
select '8_klasa', 'uklad_wspolrzednych', 'os_liczbowa', 1, 'Która liczba jest większa: $-6$ czy $-2$?', '-2', '["-12", "-5", "0", "-2"]'::jsonb, 14
where not exists (
  select 1 from public.tasks t
  where t.exam_type = '8_klasa' and t.category = 'uklad_wspolrzednych' and t.topic = 'os_liczbowa'
    and translate(t.content, E'\u200B\u200C\u200D\uFEFF', '') in ('Która liczba jest większa: $-6$ czy $-6$?', 'Która liczba jest większa: $-6$ czy $-2$?')
);

commit;

-- ===== WERYFIKACJA =====
-- Po uruchomieniu sprawdź:
-- select id, correct_answer, options from public.tasks where id in (
--   '0e3d9736-6bf9-4387-8764-e35477eb7c50', '0f5fe2a7-97a7-4371-9160-2fc75257c10c',
--   '1e3ba50d-903a-4274-a1fd-303b6117ad3f', 'f4fa9dd6-2832-44fe-81d4-ff4b823d695f',
--   'fd0f1122-8a7d-41dd-b204-9216930f1b4f', '38890e68-22d2-46e1-9f28-7dbceec7d178',
--   '8bf4d0ff-7707-4a79-a75c-0d3c47724177', 'dd7cbca7-bb8a-4aba-bbd2-1c03e7d2cbd6',
--   'b34c405f-61ba-47ff-9523-52d61a3f2381', '9fa1e3ee-11e3-4337-99d7-786f8c1847de');

-- ===== RĘCZNIE (nie naprawione automatycznie) =====
-- 64c58215-a753-4162-bc26-39e80d84e2b4 — 3*log2(8)-log2(27) nie daje czystej liczby; przepisz lub usuń.
-- b1983103-8f0e-4896-83eb-23ddbc0dc2a3 — (3x+1)^2-(3x-1)^2 = 12x; otwarte zadanie nie sprawdzi "12x".
-- 22 duże potęgi — klucze zaokrąglone; sprawdź ręcznie lub zostaw, jeśli wybór opcji działa.
-- 2 668 zadań słownych/CKE — poza automatyczną walidacją.
--
-- Opcjonalnie usuń dwa wadliwe zadania (odkomentuj po decyzji):
-- delete from public.tasks where id in ('64c58215-a753-4162-bc26-39e80d84e2b4', 'b1983103-8f0e-4896-83eb-23ddbc0dc2a3');
