UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.home.heroEyebrow', 'Integrated iron ore mining & billet manufacturing · Vigwaza, Tanzania',
  '$.home.heroDescription', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing at Vigwaza Area, Chalinze District, Pwani Region, Tanzania. The proposed single integrated development is designed for 1.0 MTPA of steel billets.',
  '$.home.introHeadline', 'From Tanzanian ore' || char(10) || 'to steel billets.',
  '$.home.introPrimary', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. The proposed single integrated development at Vigwaza Area, Chalinze District, Pwani Region, Tanzania, is designed for an annual steel-billet capacity of 1.0 million tonnes (1.0 MTPA).',
  '$.home.introSecondary', 'Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.footer.tagline', 'Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.navigation[3].links[0].label', 'Integrated mine-to-billet overview',
  '$.navigation[4].links[0].label', 'Iron ore & steel billets',
  '$.navigation[4].links[1].label', 'Separate downstream opportunities',
  '$.pages."/company".summary', 'Chalinze Steel Mills Ltd is a Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.pages."/company".sections[0].body', 'Chalinze Steel Mills Ltd is a Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.pages."/company".sections[0].tag', 'Integrated mining & steel manufacturing',
  '$.pages."/project".summary', 'An integrated iron ore mining and steel billet manufacturing investment at Vigwaza, Chalinze District, Pwani Region.',
  '$.pages."/project".sections[0].body', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.pages."/project".sections[0].tag', 'Integrated mining & billet manufacturing',
  '$.pages."/project".sections[2].body', 'The single integrated project is designed for an annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA).',
  '$.pages."/project".sections[2].tag', '1.0 MTPA · single integrated development',
  '$.pages."/products".summary', 'The proposed investment integrates iron ore mining with steel billet manufacturing. Rebar, structural steel and other finished products are separate downstream opportunities outside its scope.',
  '$.pages."/products".sections', json('[{"title":"Integrated iron ore mining","body":"The project begins with mining and preparation of iron ore, including crushing, screening, beneficiation and material handling based on ore characteristics and the selected process route.","tag":"Core project scope"},{"title":"Steel billets","body":"Steel billets are the planned steel product of the integrated iron ore mining and manufacturing investment. The project is designed for 1.0 MTPA of billets as one development. Nominal cross-sections in project materials are subject to final engineering confirmation.","tag":"1.0 MTPA · integrated output"},{"title":"Separate downstream opportunity","body":"Further conversion of billets into rebar, structural steel, wire rod and other finished products is outside the proposed investment and represents an independent industrial manufacturing opportunity for future market participants.","tag":"Outside the investment scope"}]'),
  '$.pages."/markets".summary', 'The proposed investment will produce steel billets; further conversion into finished steel products is a separate opportunity for future market participants.',
  '$.pages."/markets".sections[2].title', 'Steel billet customers',
  '$.pages."/markets".sections[2].body', 'Steel billets from the integrated project are intended for steel processors and industrial customers. Customer relationships and supply arrangements are managed through direct company engagement.',
  '$.pages."/markets".sections[2].tag', 'Steel billet markets',
  '$.pages."/markets".sections[3].title', 'Future manufacturing opportunity',
  '$.pages."/markets".sections[3].body', 'Further conversion into rebar, structural steel and other finished steel products falls outside the proposed investment and represents a separate industrial opportunity for future market participants.',
  '$.pages."/markets".sections[3].tag', 'Separate downstream opportunity',
  '$.pages."/faqs".summary', 'Answers explain the integrated iron ore mining and steel billet manufacturing investment and the separate opportunity in finished steel products.',
  '$.pages."/faqs".sections[0].title', 'Project products',
  '$.pages."/faqs".sections[0].body', 'The proposed investment integrates iron ore mining with steel billet manufacturing. Its designed capacity is 1.0 MTPA as one integrated development.',
  '$.pages."/faqs".sections[0].tag', 'See Products',
  '$.pages."/faqs".sections[1].title', 'Separate downstream opportunity',
  '$.pages."/faqs".sections[1].body', 'Conversion of billets into rebar, structural steel and other finished steel products is outside the proposed investment and is a separate opportunity for future market participants.',
  '$.pages."/faqs".sections[1].tag', 'See Markets'
)
WHERE content_key = 'site-config';

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.home.heroEyebrow', 'Integrated iron ore mining & billet manufacturing · Vigwaza, Tanzania',
  '$.home.heroDescription', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing at Vigwaza Area, Chalinze District, Pwani Region, Tanzania. The proposed single integrated development is designed for 1.0 MTPA of steel billets.',
  '$.home.introHeadline', 'From Tanzanian ore' || char(10) || 'to steel billets.',
  '$.home.introPrimary', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. The proposed single integrated development at Vigwaza Area, Chalinze District, Pwani Region, Tanzania, is designed for an annual steel-billet capacity of 1.0 million tonnes (1.0 MTPA).',
  '$.home.introSecondary', 'Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.footer.tagline', 'Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.navigation[3].links[0].label', 'Integrated mine-to-billet overview',
  '$.navigation[4].links[0].label', 'Iron ore & steel billets',
  '$.navigation[4].links[1].label', 'Separate downstream opportunities',
  '$.pages."/company".summary', 'Chalinze Steel Mills Ltd is a Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.pages."/company".sections[0].body', 'Chalinze Steel Mills Ltd is a Tanzanian company focused exclusively on integrated iron ore mining and steel billet manufacturing.',
  '$.pages."/company".sections[0].tag', 'Integrated mining & steel manufacturing',
  '$.pages."/project".summary', 'An integrated iron ore mining and steel billet manufacturing investment at Vigwaza, Chalinze District, Pwani Region.',
  '$.pages."/project".sections[0].body', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.pages."/project".sections[0].tag', 'Integrated mining & billet manufacturing',
  '$.pages."/project".sections[2].body', 'The single integrated project is designed for an annual steel-billet capacity of 1,000,000 tonnes (1.0 MTPA).',
  '$.pages."/project".sections[2].tag', '1.0 MTPA · single integrated development',
  '$.pages."/products".summary', 'The proposed investment integrates iron ore mining with steel billet manufacturing. Rebar, structural steel and other finished products are separate downstream opportunities outside its scope.',
  '$.pages."/products".sections', json('[{"title":"Integrated iron ore mining","body":"The project begins with mining and preparation of iron ore, including crushing, screening, beneficiation and material handling based on ore characteristics and the selected process route.","tag":"Core project scope"},{"title":"Steel billets","body":"Steel billets are the planned steel product of the integrated iron ore mining and manufacturing investment. The project is designed for 1.0 MTPA of billets as one development. Nominal cross-sections in project materials are subject to final engineering confirmation.","tag":"1.0 MTPA · integrated output"},{"title":"Separate downstream opportunity","body":"Further conversion of billets into rebar, structural steel, wire rod and other finished products is outside the proposed investment and represents an independent industrial manufacturing opportunity for future market participants.","tag":"Outside the investment scope"}]'),
  '$.pages."/markets".summary', 'The proposed investment will produce steel billets; further conversion into finished steel products is a separate opportunity for future market participants.',
  '$.pages."/markets".sections[2].title', 'Steel billet customers',
  '$.pages."/markets".sections[2].body', 'Steel billets from the integrated project are intended for steel processors and industrial customers. Customer relationships and supply arrangements are managed through direct company engagement.',
  '$.pages."/markets".sections[2].tag', 'Steel billet markets',
  '$.pages."/markets".sections[3].title', 'Future manufacturing opportunity',
  '$.pages."/markets".sections[3].body', 'Further conversion into rebar, structural steel and other finished steel products falls outside the proposed investment and represents a separate industrial opportunity for future market participants.',
  '$.pages."/markets".sections[3].tag', 'Separate downstream opportunity',
  '$.pages."/faqs".summary', 'Answers explain the integrated iron ore mining and steel billet manufacturing investment and the separate opportunity in finished steel products.',
  '$.pages."/faqs".sections[0].title', 'Project products',
  '$.pages."/faqs".sections[0].body', 'The proposed investment integrates iron ore mining with steel billet manufacturing. Its designed capacity is 1.0 MTPA as one integrated development.',
  '$.pages."/faqs".sections[0].tag', 'See Products',
  '$.pages."/faqs".sections[1].title', 'Separate downstream opportunity',
  '$.pages."/faqs".sections[1].body', 'Conversion of billets into rebar, structural steel and other finished steel products is outside the proposed investment and is a separate opportunity for future market participants.',
  '$.pages."/faqs".sections[1].tag', 'See Markets'
)
WHERE content_key = 'site-config';

UPDATE site_content
SET published_json = json_set(
  published_json,
  '$.eyebrow', 'Integrated iron ore mining & steel billet manufacturing',
  '$.headline', 'FROM TANZANIAN IRON ORE TO STEEL BILLETS',
  '$.introduction', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. The proposed investment connects mining and ore preparation with ironmaking, steelmaking and continuous casting to produce 1.0 million tonnes of steel billets per annum as one integrated development.',
  '$.valueStatement', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.stages[5].hotspots[1].detail', 'Prepared iron-bearing materials move from ore preparation into ironmaking within the integrated steel-billet manufacturing process.',
  '$.billet.description', 'Steel billets are the designed steel product of the integrated iron ore mining and manufacturing investment. The project connects ore preparation with ironmaking, steelmaking and continuous casting. Further billet conversion into rebar, structural steel and other finished steel products is outside the proposed investment and represents a separate opportunity for future market participants.',
  '$.billet.specificationNote', 'Grades, chemistry, length, weight, tolerances, standards, production volumes and availability remain subject to final engineering confirmation.',
  '$.industries[0].detail', 'Future manufacturers may produce rebar and structural steel for construction and public-infrastructure applications.',
  '$.industries[1].detail', 'Independent manufacturers may supply steel components and structures for mining and mineral-processing projects.',
  '$.industries[2].detail', 'Future steel processors may serve energy and utility projects with products suited to their specifications.',
  '$.industries[3].detail', 'Steel processors, engineering firms and fabricators represent separate opportunities for further downstream manufacturing.',
  '$.approvalNote', 'This page presents the proposed integrated iron ore mining and steel billet manufacturing investment. Further conversion into rebar, structural steel and other finished products is a separate opportunity outside its scope. Technical routes, equipment and product specifications remain subject to engineering confirmation. Beneficiation and agglomeration are route-dependent and should be established through mineralogical characterisation, metallurgical testing and technology selection.'
)
WHERE content_key = 'manufacturing';

UPDATE site_content
SET draft_json = json_set(
  draft_json,
  '$.eyebrow', 'Integrated iron ore mining & steel billet manufacturing',
  '$.headline', 'FROM TANZANIAN IRON ORE TO STEEL BILLETS',
  '$.introduction', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. The proposed investment connects mining and ore preparation with ironmaking, steelmaking and continuous casting to produce 1.0 million tonnes of steel billets per annum as one integrated development.',
  '$.valueStatement', 'Chalinze Steel Mills Ltd will focus exclusively on integrated iron ore mining and steel billet manufacturing. Further downstream conversion of steel billets into rebar, structural steel and other finished steel products falls outside the scope of the proposed investment and represents a separate industrial manufacturing opportunity for future market participants.',
  '$.stages[5].hotspots[1].detail', 'Prepared iron-bearing materials move from ore preparation into ironmaking within the integrated steel-billet manufacturing process.',
  '$.billet.description', 'Steel billets are the designed steel product of the integrated iron ore mining and manufacturing investment. The project connects ore preparation with ironmaking, steelmaking and continuous casting. Further billet conversion into rebar, structural steel and other finished steel products is outside the proposed investment and represents a separate opportunity for future market participants.',
  '$.billet.specificationNote', 'Grades, chemistry, length, weight, tolerances, standards, production volumes and availability remain subject to final engineering confirmation.',
  '$.industries[0].detail', 'Future manufacturers may produce rebar and structural steel for construction and public-infrastructure applications.',
  '$.industries[1].detail', 'Independent manufacturers may supply steel components and structures for mining and mineral-processing projects.',
  '$.industries[2].detail', 'Future steel processors may serve energy and utility projects with products suited to their specifications.',
  '$.industries[3].detail', 'Steel processors, engineering firms and fabricators represent separate opportunities for further downstream manufacturing.',
  '$.approvalNote', 'This page presents the proposed integrated iron ore mining and steel billet manufacturing investment. Further conversion into rebar, structural steel and other finished products is a separate opportunity outside its scope. Technical routes, equipment and product specifications remain subject to engineering confirmation. Beneficiation and agglomeration are route-dependent and should be established through mineralogical characterisation, metallurgical testing and technology selection.'
)
WHERE content_key = 'manufacturing';
