# Libraries and built-ins found (search before coding)

| Need | Choice | Status |
|---|---|---|
| Weapon swing trails | Built-in **Trail3D** (Godot 4.8 has it) | Sent to the weapons coder |
| Hit sparks / blood | Built-in GPUParticles3D | Sent to the weapons coder |
| Camera collision | Built-in **SpringArm3D** | Sent to the character coder |
| IK (feet, hands) | Built-in TwoBoneIK3D / IKModifier3D / LookAtModifier3D (need a Skeleton3D) | Not applicable yet: our characters are segmented rigid parts, not skinned skeletons. Use if we move to Skeleton3D models |
| Enemy AI | **LimboAI** v1.9.0 (MIT, GDExtension for Godot 4.8, sha256 c518d61e…) https://github.com/limbonaut/limboai | Downloaded with the user's yes; installed in .worktrees/enemies and .worktrees/integrate (tests pass); migration queued for the enemies coder (LIMBOAI_TASK.md) |
| Minimap | DynamicMinimap (Asset Library listing says MIT, GitHub licence not asserted, 2 stars, 431 KB) https://github.com/SkooGamer/DynamicMinimap | Weak candidate; the map team has its own nearly built |
| Third-person camera rig | Phantom Camera (MIT) https://github.com/ramokz/phantom-camera | Not needed: SpringArm3D covers collision |
| Loot glint | godotshaders.com "3D Item Highlighter" (next-pass shader) https://godotshaders.com/shader/3d-item-highlighter-with-angle-adjustment/ | Reference for the UI team's glint; check its licence before copying |
| Slash VFX | Sword Slash VFX Pack (CC-BY-4.0, needs attribution) https://godotengine.org/asset-library/asset/5682 | Optional |
