# Next task for the enemies coder: move the enemy AI onto LimboAI

Do this AFTER you have finished your current brief and written REPORT.md for it.

LimboAI v1.9.0 (behaviour trees + hierarchical state machines, MIT, https://github.com/limbonaut/limboai, docs https://limboai.readthedocs.io/) is installed in your worktree at addons/limboai (the GDExtension build for Godot 4.8; the hub checked that it loads and that every test still passes with it). Use it instead of the hand-written state machine; do not re-implement what it provides.

Files: scripts/enemies/* (the AI only), new behaviour trees as .tres under scripts/enemies/bt/, custom tasks as GDScript under scripts/enemies/bt/tasks/ (extends BTAction / BTCondition), tests/test_enemies.gd. Also: tools/install_addons.sh must fetch LimboAI the same way it fetches the other addons (release limbonaut/limboai v1.9.0, asset limboai+v1.9.0.gdextension-4.8.zip, sha256 c518d61e2d9e4e8a1224eb2f92181af6ad3f4f407948db5b584e9c1cc435da53, extract only addons/limboai), and .gitignore must ignore /addons/limboai/bin/. Do not touch other teams' files.

Interfaces that must not change: everything in the team contract's "Enemies & combat" section (group "enemy", enemy_id, spawn_uid, health, max_health, faction, state, take_hit(), signals damaged/died/barked/state_changed, Spawner.spawn), and the state names that other code reads (idle, patrol, alert, chase, windup, attack, recover, flee, dead).

Design: one LimboHSM per enemy with those states; chase/attack decisions as a BehaviorTree per behaviour (rusher, flanker, thrower, pack, brute, ambusher) chosen from data/enemies.json; the Blackboard holds the target, last seen position, path and timers. Keep the telegraphed windup timing exactly as now. Use LimboAI's update throttling per distance band (far enemies update at 5-10 Hz).

Check: every tests/*.gd passes (in particular all ~90 enemy tests), --check-only clean on every script you touched, and the physics-cost test stays at or under 1.5 ms. Write REPORT_LIMBOAI.md: what moved where (file:function), test output, numbers before and after.
