UPDATE site_content
SET published_json = json_set(published_json, '$.header.height', 100)
WHERE content_key = 'site-config'
  AND json_extract(published_json, '$.header.layout') = 'stacked'
  AND json_extract(published_json, '$.header.height') = 170
  AND json_extract(published_json, '$.header.logoSize') = 70;

UPDATE site_content
SET draft_json = json_set(draft_json, '$.header.height', 100)
WHERE content_key = 'site-config'
  AND json_extract(draft_json, '$.header.layout') = 'stacked'
  AND json_extract(draft_json, '$.header.height') = 170
  AND json_extract(draft_json, '$.header.logoSize') = 70;
