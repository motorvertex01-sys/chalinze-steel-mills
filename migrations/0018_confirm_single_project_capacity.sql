UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.home.introSecondary',
  'The proposed integrated project is designed for a total annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA). It is one integrated development with no phases; commercial production has not commenced.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(published_json, '$.home.introSecondary'), 'Phase 1') > 0;

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.home.introSecondary',
  'The proposed integrated project is designed for a total annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA). It is one integrated development with no phases; commercial production has not commenced.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(draft_json, '$.home.introSecondary'), 'Phase 1') > 0;

UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.pages."/project".sections[2].title', 'Total steel-billet capacity',
  '$.pages."/project".sections[2].body',
  'The proposed integrated project is designed for a total annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA). It is one integrated development with no phases; commercial production has not commenced.',
  '$.pages."/project".sections[2].tag', 'Single integrated development · no phases'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(published_json, '$.pages."/project".sections[2].body'), 'approved capacity basis remains unresolved') > 0;

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.pages."/project".sections[2].title', 'Total steel-billet capacity',
  '$.pages."/project".sections[2].body',
  'The proposed integrated project is designed for a total annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA). It is one integrated development with no phases; commercial production has not commenced.',
  '$.pages."/project".sections[2].tag', 'Single integrated development · no phases'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(draft_json, '$.pages."/project".sections[2].body'), 'approved capacity basis remains unresolved') > 0;

UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.pages."/products".sections[1].body',
  'Steel billets are the planned downstream output after ironmaking, steelmaking and continuous casting. The integrated project is designed for a total annual capacity of 1.0 MTPA, with no phases. Two nominal cross-sections (130 × 130 mm and 150 × 150 mm) appear in project materials; final product specifications remain subject to confirmation.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(published_json, '$.pages."/products".sections[1].body'), 'approved capacity basis') > 0
  AND instr(json_extract(published_json, '$.pages."/products".sections[1].body'), 'unresolved') > 0;

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.pages."/products".sections[1].body',
  'Steel billets are the planned downstream output after ironmaking, steelmaking and continuous casting. The integrated project is designed for a total annual capacity of 1.0 MTPA, with no phases. Two nominal cross-sections (130 × 130 mm and 150 × 150 mm) appear in project materials; final product specifications remain subject to confirmation.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(draft_json, '$.pages."/products".sections[1].body'), 'approved capacity basis') > 0
  AND instr(json_extract(draft_json, '$.pages."/products".sections[1].body'), 'unresolved') > 0;

UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.pages."/development".sections[0].body',
  'Project definition, plant design and technical partnerships are identified as development activities. The integrated project is designed for a total annual steel-billet capacity of 1.0 MTPA with no phases; the ironmaking route remains subject to technical confirmation.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(published_json, '$.pages."/development".sections[0].body'), 'capacity and ironmaking route need formal resolution') > 0;

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.pages."/development".sections[0].body',
  'Project definition, plant design and technical partnerships are identified as development activities. The integrated project is designed for a total annual steel-billet capacity of 1.0 MTPA with no phases; the ironmaking route remains subject to technical confirmation.'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(draft_json, '$.pages."/development".sections[0].body'), 'capacity and ironmaking route need formal resolution') > 0;

UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.pages."/faqs".sections[3].body',
  'The total planned steel-billet capacity is 1.0 MTPA per annum for one integrated development with no phases. The ironmaking route remains subject to technical confirmation.',
  '$.pages."/faqs".sections[3].tag', 'Capacity confirmed · route pending'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(published_json, '$.pages."/faqs".sections[3].body'), 'production capacity and ironmaking route are unresolved in the source') > 0;

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.pages."/faqs".sections[3].body',
  'The total planned steel-billet capacity is 1.0 MTPA per annum for one integrated development with no phases. The ironmaking route remains subject to technical confirmation.',
  '$.pages."/faqs".sections[3].tag', 'Capacity confirmed · route pending'
)
WHERE content_key = 'site-config'
  AND instr(json_extract(draft_json, '$.pages."/faqs".sections[3].body'), 'production capacity and ironmaking route are unresolved in the source') > 0;
