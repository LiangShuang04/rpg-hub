# TASK: story-world — the new cultivation world: lore, realms, main + side quests, notes

## Goal
The game is now an ORIGINAL cultivation (xianxia) action RPG (read CLAUDE.md). Replace the post-apocalyptic story
completely with polished original content: a young cultivator ("you", never named or gendered) rises through realms.

## Premise (manager's canon; expand it, keep the facts) — title: "Lanterns Above the Mist"
- The world is mountains standing above the Mistsea, a sea of spirit fog. Breathing it feeds cultivation; drowning
  in it makes beasts and people lose themselves. Every year it should ebb; for thirteen years it has only risen.
- Nine stone Tide Lanterns on nine peaks used to govern the ebb. The Lantern Hall sect that tended them was
  destroyed in one night. You are the last outer disciple, a lamp-oil carrier nobody thought worth killing.
- The Hall's Warden, a stone guardian construct (enemy id bell_warden, the realm-boss), now guards the ninth
  lantern against everyone, including you.
- Invent the rest: who put out the lanterns (a sympathetic reason), sects, a market village, factions, places.
- Realms, nine, each with stages Low/Middle/Full: Dew Gathering, Rill Opening, Deep Well, River Forging,
  Still Lake, Cloud Rising, Rain Calling, Thunder Ford, Sky Sea. The game's quests span realms 1-4.
- NEVER copy names, realms, techniques, sects or plot from Battle Through The Heavens, Coiling Dragon, Against the
  Gods, Martial Peak, I Shall Seal the Heavens or any other work. No "Qi Condensation", "Golden Core", "Heavenly
  Flame", "Dou". No post-apocalypse or sci-fi words at all (scrap, robot, radio, orbital, rust, caps, ghoul).

## Files (you own them; overwrite the old content)
- data/lore.json (same schema as now; currency "spirit shards"; 4 characters: an elder who is the main quest giver,
  a rival sect disciple, a herbalist/alchemist, a young trader; keep character ids short snake_case)
- data/realms.json: {"realms":[{"id","name","order":1-9,"stages":["Low","Middle","Full"],"description",
  "breakthrough":str (what the breakthrough feels like)}]}
- data/quests.json: remove the six q_main_* and four q_side_* npc quests and write new ones, same schema and same
  step types (kill/collect/visit/read; dialogue flags talk_<npc>_<topic>), 6 main (30-45 min, ending with killing
  bell_warden) + 4 side. Kill targets: existing ids in data/enemies.json (refer to them in step text by new
  cultivation names that fit the creature) or bell_warden. Collect targets: existing item ids (same rule for names).
  Visit targets: the site names in data/landmarks.json EXACTLY (they get renamed later). Leave the older
  radio/note quests untouched.
- data/notes_story.json (same schema; main-quest notes + 6 ambient: jade slips, stele inscriptions, letters)
- data/name_map.json: {"items":{id:{"name","description"}}, "enemies":{id:{"name","description"}},
  "sites":{old_site_name:new_name}} covering EVERY item, enemy and landmarks site, for a later agent to apply.
  Items that cannot belong in this world (guns, batteries...) get the closest cultivation equivalent.
- tests/test_story.gd: update to the above (schemas, realms 9 in order, name_map covers every id/site, forbidden words
  including the ones listed here, bell_warden allowed as kill target).

## Check
--import twice; --check-only tests/test_story.gd; test_story and run_tests pass (test_backend validator failures for
npc quests are expected, another agent fixes them). REPORT.md (counts, list of invented proper names), then DONE.
