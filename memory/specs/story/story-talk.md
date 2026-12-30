# TASK: story-talk — NPC dialogue for "Lanterns Above the Mist" + one test fix

## A. Dialogue content
Create data/dialogue_<id>.json for elder_mu, rival_shu, herbalist_lin, trader_an (ids/voices: data/lore.json
"characters"). Exact JSON format: see scripts/story/dialogue.gd (validate()) and data/dialogue_test.json.
- Every "npc" quest in data/quests.json is started by exactly one NPC: main chain in order (offered only when the
  previous is done), side quests by their NPC. Every talk_* target in quests.json is set by some node.
- Before bell_warden is fought, elder_mu may use effect spawn_boss ["bell_warden", "<site of the kill step>"].
- Sensible lines for every state, a few real choices, original characterful prose; elder_mu gives the ending.
- "site" = a name in data/landmarks.json; "name"/"title" from lore.
Test tests/test_story_talk.gd (run_tests.gd pattern, JSON only): Dialogue.validate passes, all nodes reachable,
quests startable by exactly one NPC, every talk_* flag set.

## B. Fix tests/test_backend.gd
Its validate_data cases copy the repo data to a temp dir and now miss data/notes_story.json, so story quests fail
there. Make the copies include it (the "missing notes_story" case excepted: that one must use a quest set that
needs no note ids). The failure "unknown enemy 'bell_warden'" is expected until the enemies team lands: leave it,
do not edit the validator or enemies.json.

## Check
--import twice; test_story_talk, test_story, test_story_dialogue pass; test_backend fails only on bell_warden.
Touch nothing else. REPORT.md, then DONE.
