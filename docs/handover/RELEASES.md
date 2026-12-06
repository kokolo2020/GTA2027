# Release notes for handover (newest first; 0.55.x). Older releases: docs/handover/HISTORY.md and docs/releases/*.md

## 0.85.0 (code 165, 2026-12-03)
Koko after 0.84.0 on the Fold: wants arrows ("barista is hard to know"), a day of about 15 minutes in seven parts, and the four stream chips hidden. `day_run.gd` rewritten: 14 steps, phases (0 go, 1 menu, 2 acts, 3 news), action card, `guide()` feeds `_guide_target()`; save key `dayrun/v` = 2. `day_jobs.gd`: nurse and gym jobs, longer rounds, two-column picker, `next_station()`/`guide()` and a bouncing cone for the barista. `QUICK_CHIPS := false` hides `chat_quick`. Rough: all quests but the barista are cards; "Drive home" is a teleport; no real seat at lunch.

## 0.84.0 (code 164, 2026-12-03)
Koko's "my world" idea, narrowed to a personal home base plus the real city. New files: `my_world.gd` (home at C far from the city; diary parser; the copy of you acts the home stops and drives off for anything else), `day_jobs.gd` (five jobs with own XP/ranks; work pads in front of Civic Center buildings; card rounds; `hand_mode` barista behind the Roastery counter using stations under `g.cafe.root`), `day_run.gd` (MY DAY: nine guided steps, day bonus once per real day, streak). Dev flags: `--myworld-shots`, `--jobs-shots` (sets `card_only`), `--barista-shots`, `--dayrun-shots`. Untested on the phone at release. Known rough: other four jobs are cards, sofa/bed are arm poses only, ORDER COFFEE button shows during the barista shift.

## 0.83.2 (code 163, 2026-11-30)
Koko: "i cant leave the raid island. No option". Cause: `ultimate.simple()` hides every other CanvasLayer while `on`, and the spawn (62 m) is inside ENGAGE (95 m), so the menu was never reachable. Fix: `leave_btn` in `build_hud()` calls `go_raid()` (toggle -> `g.paris.go_portal()`). `_raid_shots` now presses it and checks the player left. Seen once in a test run and not reproduced: `u.node` null after 200 fight frames.

## 0.83.1 (code 162, 2026-11-30)
Koko: "The boss is too high cant see it. Bring it on the ground". `ultimate.gd` HOVER 21 -> 3 (tail tip touches the crust, face about 10 m up); raid shot cameras retargeted.

## 0.83.0 (code 161, 2026-11-30)
Koko: "plantation area better design with exotic plants and quests", "full quests set maybe 50k", "fun run with the ultimate boss on a special island ... HP equal 100 max-level players ... 5+ x1.5, 10+ x2, 20+ x3 ... at least 8h", "every raider 50k, top 5 500k 300k 200k 100k" (5th = 75k), "gigantic and scary scene, burning lava floor", "lava hurt players but not much", "dramatic apocalyptic music". New `garden_exotic.gd` (SPOTS, FIND_PAY 600, ALL_PAY 50000, daily watering; save section "exotic"; `clearings()` excluded in garden.gd). `garden_quests.gd` ALL_PAY 50000 with `set50` top-up. `ultimate.gd` is now the weekly World Raid: UHP 85M, RAID_C (12000,300,700), `power()`, `go_raid()`, `build_island()` (lava ShaderMaterial LAVA_SHADER, moat `in_lava()` LAVA_BURN 0.07/s, spikes, vents, embers), SCALE 13 / HOVER 21, `red_sky()` sets g.infect_amt and g.raid_dark (new block in `_daynight_apply`), `net_tick()` posts rpc/raid_hit every 4 s (offline fallback), `reward()` PAY_ALL 50000 + PAY_TOP [500k,300k,200k,100k,75k] from raid_damage top 5, raid music (music_score/music_step/music_tick, meta "raid_music", 16 kHz, 23 s loop). Server: docs/raid/raid.sql run on project yklbetbggdhjfxdohlyf on 2026-11-30 (tables raid_boss, raid_damage, function raid_hit; select granted to anon). A row player_id 'claude-test' (7 dmg) is left from testing. main.gd: GO menu "Raid Island", dev flags --raid-shots / --exotic-shots, and Realtime position sends cut (ONLINE_SLOW 2.0 s when alone or unchanged, 0.2 s only with peers and a changed payload) because the Supabase org exceeded 2M Realtime messages (3.4M in Nov; grace period ends 22 Dec 2026). Old summon/retreat code and the ultimate part of `_boss_shots` are unused/stale. Not verified: weekly refill and kill on the live server, two real clients with the new send rate, music in the running game, Fold5.

## 0.82.0 (code 160, 2026-11-30)
Koko: "3 rings ... not esthetic" (picks 2, 4, 5), "make the wings rainbow", "profile section", "HP concept for each level ... damage also goes by level", "when character appears don't show the hovercraft" (= the hover car), plus the earlier Pixar-style face pass. `legend_aura.gd` rewritten: six-feather rainbow wings (hue drifts, flap faster when moving), an orbiting star with a particle trail, a ground sigil (two flat rings + pentagram mesh via SurfaceTool); `ring_hidden` shrinks `my_ring` while the sigil shows (main.gd pulse line honours it). `main.gd`: `fx_wings/fx_star/fx_sigil` saved in [progress]; new PROFILE menu page (index 2; SETTINGS is now 5) with Wardrobe, Nickname, My level (`_show_profile`) and three `_toggle_fx` switches; at start `_car_away()` when on foot (not in dev modes); rim light on Skin/Hair. `cure.gd`: `lvl()`, `mhp()` = 100 + 8 per level (tank x2 in a fight), `dmg_mult()` = 1 + 0.02 per level applied to shots, spells, curse and pets; heals = max(60, 30 % of max); regen as a share of max; `hp_lbl` numbers on the health bar; incoming hit clamp doubled. `g.hp_level_test` pins the level for tests (v72_check sets 1, new V82 block checks 1/10/20/40). `blender-src/make_player.py`: new head (lash line, smile, blush, smooth hair cap, swept fringe). Not checked on the Fold5; the car-free start and the health-bar numbers were not looked at on screen. Tried and reverted: sleek car_0/bus (`blender-src/make_sleek.py`, not committed). Roblox Paris slice lives in `roblox/` (git-excluded).

## 0.81.0 (code 159, 2026-11-29)
Koko: "refine our boss fight, more premium and appealing" (picks 7, 1, 4, 10). `cure.gd`: sfx_cast/sfx_hit/sfx_heal/sfx_siren/sfx_sting synth sounds hooked into spell(), hit_boss, heal_me, the killer move and enrage; runic floor per city in build_lair (shared pulsing `rune_m`); the killer ring now has a filling disc and a closing inner ring (meta k2,k3); `haz_tick()` floor hazards (fire, neon, rubble, tide pools; warn 1.5 s, live 5 s, 10 % max hp per second inside; cleaned in boss_end; `haz_force` for tests). v72_check R81 block. Not checked on the Fold5.

## 0.80.0 (code 158, 2026-11-29)
Koko: "7 and 3" (Stream Mode polish and boss variety). `cure.gd`: Phase 2 at half health (`PHASE2` titles): `b_enraged` now also shows a title card, shakes, roars, grows the boss 12 %, resets the attack list to a second list `atk2` per boss and calls a minion wave at once. Eight new blast patterns: Paris `firewave` (ring of 9 at 12.5 m) and `inferno` (spiral), Tokyo `xline` (two crossing rows) and `surge` (two lanes, middle safe), New York `avalanche` (rocks everywhere + 3 on you) and `pillars` (3x3 grid, stand in the gap), Bangkok `whirl` (spinning spiral) and `geyser` (two rings round you). `stream_boss.gd` (new, loaded by `main.gd` next to `autoplay.gd` when `--autoplay`; `STREAM_BOSS_OFF=1` disables, `STREAM_BOSS_FAST=1` first fight after 20 s): an always-on banner (NEXT BOSS FIGHT countdown, TYPE JOIN IN THE CHAT, PLAY FREE link; own CanvasLayer 90 under root, so `clear_screen()` leaves it); first fight after 7 min then every 25 min: pauses autoplay, enters the next city (Paris, Tokyo, New York, Bangkok in turn), `goto_arena()`, `wake()`, casts both spells on cooldown, keeps 17 m from the boss, runs out of red rings (killer move, slam, meteor targets), shows the boss HUD (`cu.layer`) and a FIGHT LIVE banner; after the fight (win, loss or 330 s) goes home and restarts autoplay (`start_dome_route`, `to_dome`). `autoplay.gd` is untouched (another session has unreleased edits there). v72 test PHASE2 (all four bosses, every atk2 pattern, 12 % growth). Tested: Paris bot fight 300 s start to end, back to the walk.

## 0.79.2 (code 157, 2026-11-29)
Koko: "reset the boss fight for a livestream" (fresh bosses + today's big reward). `worlds.gd`: save key [sky] stream_reset; on the first load without it every city `cu.boss_won=false`, `boss_day=""` (so the next win pays WIN_PAY again and the quest row shows not done). Bosses already start at full health every fight. v72 test STREAM RESET.

## 0.79.1 (code 156, 2026-11-29)
Koko: "I want a clear view of all boss fights, not in a tight space; move them to a clear, big area". `cure.gd` `arena()`: tries clearings of 38/34/30/26/22 m before the old sizes, 40 sample points (incl. a ring beyond the edge), no trees inside a clearing of 22 m or more, must sit inside the city area; Paris first looks for a 22 m+ clearing beside the Eiffel Tower (`arena_near`), else the biggest anywhere; `arena_r` up to 16, `BOSS_RANGE` 70, flame wall scales with the lair. Result: Paris 30, Tokyo 30, New York 18 (dense city, no bigger spot within 170 m), Bangkok 38.

## 0.79.0 (code 155, 2026-11-29)
Koko: Ultimate boss on hold; city bosses reset daily; Warlock DoT too strong; boss damage x2 and a killer move; party panel; no quests in a fight; damage and heal numbers; roles only Healer, Tank, Warlock, Mage with two spells each; Tank hp doubles in a fight; Paris boss beside the Eiffel Tower. `ultimate.gd`: `ENABLED := false` (tick and net do nothing). `worlds.gd`: `PICK` [2,1,0,4] on the role screen (2x2), old saves 3 -> Mage, 5 -> Warlock, `boss_on()`. `cure.gd`: `SPELLS`/`SPELL_CD`, `spell(n)` (Mage FROST 3 s freeze + FIREBALL, Tank TAUNT 8 s + SHIELD UP, Healer FULL HEAL, Warlock CURSE 6 dps x power for 8 s, no stacking, + SHADOW BOLT), two spell buttons (keys G, H); no blast meter, no automatic frost/poison; `mhp()` 200 for the Tank only in a fight; `damage()` x2 in a fight; killer move (`b_kill`, red ring `KILL_R` 9 m, 3.2 s warning, `kill_hit()` = half of max health, shield cuts 80 %; every 40 s, 28 s enraged); frozen boss stops walking, attacking and animating; `party_net()` heartbeat `pt` every 0.5 s, party panel top left, hp bars over players, floating numbers (boss hits, damage you take, heals); `arena()` for Paris picks the open ground next to the Eiffel Tower. `main.gd`: QUESTS button hidden while a boss fight is on. v72 tests rewritten for all of it.

## 0.78.2 (code 154, 2026-11-28)
Koko: "when a player chooses a role it should stay unless they want to switch, no asking every time". `worlds.gd`: `role_set` (saved in [sky] role_set); `ask_role(then, force)` skips the picker once a role was chosen; `role_near()` returns `ALTAR` (99) at the summit altar, prompt CHANGE ROLE, interact opens the picker (forced). Existing saves are asked once more. The Ultimate fight never asked; it uses the saved role. Ultimate timer (`UTIME` 600 s): at 10 min `retreat()` heals the boss to full, toast TIME'S UP, 25 s calm, can be started again.

## 0.78.1 (code 153, 2026-11-28)
Koko: "remove the tank, healer, mage thing (you choose the role entering the portal) and redesign the portals, they look like lemon slices, more like a real/futuristic portal". `worlds.gd`: `STONE_ROLES := 0` (no role stones on the summit; `role_near()` returns -1). `paris.gd` `make_portal()`: dark metal plinth with glowing ring, two pylons with light strips and orbs, arch with a turning ring of light bars, orbiting pearls and a swirling energy surface (shader `blend_add`); labels moved up. Used by all gates and the BACK portals. `v72_check.gd`: role stone test replaced by `role_near()==-1`; summit shots `v78-gates-*`.

## 0.78.0 (code 152, 2026-11-28)
Koko: "health regeneration is still on and my dragon pet not attacking", "redo the landscape of the boss arenas, taller better trees", "choose a role going through a portal: healer, tank (double hp), dps (2x damage), mage, warlock, hunter (pets that attack)", "the Ultimate boss should be a giant alien". `worlds.gd`: ROLES now 6 (old save indexes 0-2 unchanged: MAGE, TANK, HEALER; new 3 DPS, 4 WARLOCK, 5 HUNTER), `ask_role()`/`pick_build()` role screen on every city gate and JOIN (skipped when `dry`), `STONE_ROLES` = 3 stones kept. `cure.gd`: `dmg_mult()` (DPS x2), no passive or safe-zone regen while `b_on` (Healer self-regen 4/s plus HEAL WAVE), `PET_ROLES` [0,4,5] only: pets fight, `role_pet()` gives a free pet in the fight when none is owned, Hunter pet x3 damage and faster; `role_hit()` Mage frost (`b_frost` slows the boss walk phase `b_ph`) and Warlock poison (`dot_*`); pet shots are big with a hit flash and damage number. `ultimate.gd`: same (DPS x2, regen only Healer, Warlock poison, Tank half damage, market-pet bites). `build_lair()`: 14 tall themed Blender trees (ember, sakura, crystal, mangrove) and rocks, tinted outer ground, old spikes only as fallback. `make_bosses.py`: alien `ultimate_shell`, `ultimate_claw`, `lair_tree_*`, `lair_rock`; `boss_models.gd` alien arms at the shoulders. v72 tests: roles, regen by role, pet via `boss_tick`.

## 0.77.3 (code 151, 2026-11-28)
Koko: "having a pet should also let the pet attack or remove from the fight scene". `cure.gd`: `pet_fight()` (called from `boss_tick`): your own pet (any of the four) dashes at the nearest minion within 18 m every 1.4 s and removes it (half a blast charge, no cash), and with none left nips the boss for 20 every 2.2 s (`PET_BOSS_DMG`). `main.gd`: `pet_lunge` offset in `_market_tick`. `v72_check.gd` tests both. Other players' pets do not fight.

## 0.77.2 (code 150, 2026-11-28)
Koko: "make the character do some movement when casting a spell" and "in boss fight no hoverboard". `cure.gd`: new `_cast_body()` adds whole-body motion to the three casts (bolt lunge, blast crouch-leap-slam, cheer hops), bigger orb, longer `cast_len`. `main.gd`: `_board_blocked()` (ultimate on, or a boss fight active) stops `_walk_speed` board speed, `_toggle_board` (toast), `_board_tick`, the board pose and the BOARD button. `v72_check.gd` tests `_board_blocked()`. Renders reviewed: blast up (leap, arms raised) and down (slam).

## 0.77.1 (code 149, 2026-11-28)
Koko: "use blender to refine the boss fight design" and "how did the account get over 1.7m". New `blender-src/make_bosses.py` (22 parts -> `game/models/boss_*.glb`: dragon body/head/jaw/wings/tail, serpent head/segments/coil, golem torso/head/arms/leg, kraken head/tentacle, ultimate shell/neck), `boss_models.gd` loads them with `glb()` and falls back to the old shape-built versions if a part is missing (`has_glb`). `main.gd`: `cash` has a setter that logs every payout by `file:function` (via `get_stack()`, so the web build says "other") into `cash_log` (saved in [progress]); Menu > Cash log (`_show_cash_log`). Test runs never log. Run `run-boss-models.command` (Blender then Godot --import) after editing the Blender script. Not checked on the Fold5 or with 11 real players.

## 0.77.0 (code 148, 2026-11-28)
Koko: "there are 4 bosses and they all look the same" (dragon, giant snake, rock giant; different attacks; when all four are beaten an Ultimate boss invades Harbor Dome and needs more than 10 players) and "when it reach top level 40 it should make the character special and maybe glowing". New `boss_models.gd` (dragon, serpent, golem, kraken, ultimate builders, `animate`), `cure.gd` BOSSES have model/hover/atk lists and ATK_NAMES (breath, line, coil, zigzag, stomp, rockfall, quake, cross, tentacles, wave), new `ultimate.gd` (THE WORLD EATER: UHP 150000, UNEED 11, summoned when all four bosses are won today, sync event "bz" with u:1, never saves in dry/test runs), new `legend_aura.gd` (level 40 glow, local player only), leaderboard no longer posts from test runs (`_lb_test_run`). Dev flags `--boss-shots`, `--legend-shots`. Not checked on the Fold5 or with 11 real players; other players do not see the level 40 glow yet.

## 0.76.0 (code 147, 2026-11-28)
Koko after a real boss fight ("cool boss fight"): send the team home when time runs out, make every city boss different, a "JOIN THE FIGHT NOW" message, and a victory with a very nice visual, 100k for everyone and an instant level up. `cure.gd`: `BOSSES` per city (body/skin/glow/fire colours, scale, hp via `bhp()`, pace, signature attack `sig`, minion colour and wave size, music pitch, `deco` in `boss_dress`): Paris Iron Ghoul (meteor), Tokyo Neon Oni (fast, `line`), New York Times Titan (big, 15,000 hp, slow, `stomp`), Bangkok River Giant (`cross`, 6 minions a wave). `boss_end(false)` on timeout sets `home_t` -> `w.go_home()`. `victory()`: WIN_PAY 100,000 + `level_up_now()` on the first win in that city each day, WIN_AGAIN 10,000 after; `party_tick` fireworks for 10 s, coin fountain, gold rings, light pillar, `fanfare()`, cheer pose (`cast(3)`), full health. Banner and news line now say JOIN THE FIGHT NOW. BOSS_FIRST/BOSS_DAILY are no longer used.

## 0.75.1 (code 146, 2026-11-28)
Koko: no call to action reached other players when he summoned a boss. Not reproduced (needs real devices); the old call was one `start` message that put a row in the small chat feed. Now `worlds.gd` shows a big banner with a JOIN button (`banner_tick`, own CanvasLayer 70) on every player who is not in that city, for as long as the fight's `st` heartbeat (every 2 s), `call` or `start` keeps arriving (`calls`, fresh for BANNER_FRESH 9 s); X hides it for 90 s. `start` now also wakes the boss at once for players already in the city. The summoner gets a toast saying how many players were called, or that they are offline. Auto-calls go out every 8 s while fewer than 3 players are there.

## 0.75.0 (code 145, 2026-11-28)
First step of Koko's role idea (healer, tank, damage; later mage/warlock/hunter with pet once there is a player base). `worlds.gd`: `ROLES` (0 MAGE, 1 TANK, 2 HEALER), three role stones on the Portal Summit (`role_near`, `role_prompt`, `set_role`), `role` saved in section "sky". `cure.gd`: `role()`, `mhp()` (tank 200), `blast()` branches: mage = CURE BLAST as before; tank = SHIELD SLAM (`shield_t` 7 s, damage x0.2, blue bubble, cures around, 60% blast damage); healer = HEAL WAVE (self to full, online event `bz` `a:"heal"` with x,z heals players within HEAL_R 22 m by 60, cures within 9.6 m, 30% blast damage). The special button shows BLAST / SHIELD / HEAL. Roles are not shown on name tags yet and the boss does not target the tank specially (each client runs its own boss attacks).

## 0.74.0 (code 144, 2026-11-28)
Renamed by Koko: Chit Chat City -> **Bonkers City: Boss Night!** ("Bonkers City" is the name, "Boss Night!" the subtitle). Every "Chit Chat City" string in game/*.gd, web_shell.html (logo + loading text), site/index.html, export_presets `package/name` and project.godot `config/name` now says Bonkers City. Package id com.koko.harborcity, signing key and the save folder (`custom_user_dir_name="Harbor City"`) are unchanged, so it installs over the old app and keeps progress. The Chit Chat Roastery café keeps its name. NOT changed yet: the app icon, the site hero image (ccc-hero.jpg, which has the old name drawn in it), the repo name GTA2027, and file names like CLAUDE-HANDOVER. project.godot is kept out of commits by the release launcher (local edits on the Mac), so its `config/name` was edited in place on the Mac.

## 0.73.1 (code 143, 2026-11-28)
Koko: the character should cast its spells with hand movements, not just stand. `cure.gd`: `cast(kind)` from `fire()` (1) and `blast()` (2); `cast_pose(person,delta)` is called by main right after the player's `_pose_person` (via `worlds.cast_pose`) and lays arm/forearm/head rotations over the walk, plus a glowing `orb` child of the player. Forward sign `fs` is worked out from the arm's parent basis (people models and the player face opposite ways). `fire()` also turns the player to face the target and starts the bolt at the hand. Local only: other players do not see your casting yet (not sent over the network). `cast_hold` freezes a pose for screenshots.

## 0.73.0 (code 142, 2026-11-28)
After Koko's first real 3-player boss kill: he asked for a special attack that takes the boss down faster, and a simple screen in boss fights (attack and special only). `cure.gd`: `charge` (0-100; +5 per hit, +12 per cure), `blast()` (BLAST button, key G): cures every infected within BLAST_R 16 m and hits the boss for BLAST 100 x power (1000 with 3 players = 25 shots); `hit` messages now accept up to BLAST*POWER. `simple(on)`: while the boss is awake every other CanvasLayer/Control under main is hidden (like explore.gd) and cure's own layer shows a stick, FIRE, BLAST, LEAVE, boss bar, health and a mirror of the toast; opening the menu restores the normal screen. tracker.gd hides while `cu.b_on`. Then (same release): `arena()` scans the map for the widest circle with no buildings and no trees (`w.tree_pts`, new in paris.gd), `arena_clear` 22/18/14/11/8 m; `build_lair()` ritual ground + `make_sleeper()` (boss buried to the chest); `boss_start` rise (`b_rise` 2.4 s), flame wall `b_fire`, `show_title`, lightning `b_bolt`/`thunder()`, ENRAGED below 50%; second attack meteor rain (`b_kind` alternates, `b_mets`); boss music: `music_score()` lists notes, `music_step(ms)` renders a few per frame into an AudioStreamWAV loop stored in `g` meta `boss_music` (16 kHz, 8 bars, 150 bpm), `music_play/stop` (pauses the radio). Minions: kind `minion` in `add_zombie` (scale 0.58, own stats `MINION`, temp), waves from `boss_tick` via `b_minion` (4 per wave, max 10), no cured-person figure and not counted in the daily cure quest.

## 0.72.1 (code 141, 2026-11-28)
Koko: move the portals to the top at the Summit Lookout, with a rock design and a magical area. `worlds.gd build_hub()`: Portal Summit = solid round rock mesa (MESA_R 18.5, CylinderShape3D, top y 5.7) at HUB_C+(-67.7,5.7,-62) = (142.3,5.7,-30), joined to the lookout plateau by a rock bridge; the plateau's north rail has a 9 m gap (main.gd `_build_ridge`). Five gates on GATE_R 12.6 (190-350 deg), standing stones between them, boulders, crystals, two turning rune rings, floating rocks, motes, light. `gate_tick` compares height with hub_pos.y. `--v72-check` also walks the bridge. Web leaderboard fix: `accept_gzip = false` on web for lb_get/lb_put/ds_get (console showed stream_peer_gzip failures, board empty); `_lb_got` now treats a failed result as a network error.

## 0.72.0 (code 140, 2026-11-28)
Koko's asks: leaderboard not updating, 10-20 fruit quests, more rescue quests + a cure gun, a call to action so anyone can join a portal city, a 3-player boss per city (10x power), portals moved to their own place on the Ridge edge with walk-through gates.
- Leaderboard: Supabase table has `check (level between 1 and 20)`; levels go to 40 since v0.4x, so every upsert of a Lv 21+ player failed. `_lb_me()` now clamps; `_lb_level(row)` derives the shown level from xp. No database change needed.
- `game/garden_quests.gd` (`g.gq`): 16-quest chain + daily harvest; pickups from `spot_in()` (open ground via `garden._ok`); HUD chip + arrow; save section `garden_q`.
- `game/cure.gd` (`w.cu`, one per world): roaming infected, `fire()` (FIRE button registered in `touch_buttons`, key F), trapped people, daily quests (`quest_items()` feeds tracker.gd), boss (`wake`, `boss_tick`, `hit_boss`, `boss_end`), own health bar, lair found by `arena()` (needs a 9 m clear circle). Online event `bz` (`a`: start, st, hit, win, call) handled by `worlds.net_msg`; JOIN = `worlds.join_call` via `_accept_invite` (`invite.boss`).
- `worlds.gd`: Portal Terrace at HUB_C+(-114,0,-76) = (96,0,-44); `gates`, `gate_tick()` (armed flag so you do not bounce back), `near_hub()` now false (no OPEN WORLD PORTAL prompt), `players_in()`, `live_line()`.
- main.gd: peers are kept up to x 10200 / y 400 (was 950 / 60, which dropped everyone in a portal city).
- tracker.gd: finished rows fold away; rows and toggle registered in `touch_buttons` (they never got finger taps before).
- Dev flag `-- --v72-check` (`game/v72_check.gd`): self-test, prints `V72_CHECK OK`; `HC_V72=shots` renders v72-*.png; restores the save itself.
- Open: Fold5 check; a real 3-device boss fight; boss position is local per client (paces a fixed path from elapsed time), health is shared.

## 0.71.0 (code 139, 2026-11-27)
Fruit Garden: game/garden.gd (new, MultiMesh orchards, no collision) covers the Marina Heights island with 13 fruit blocks, paths, crates, signs; the three shops, fountain, yacht club, boardwalk and lighthouse are kept. Built at the end of _build_marina. Dev: --sky-shots now includes garden spots.

## 0.70.0 (code 138, 2026-11-27)
Sky view (View button: walk_view 4 / view_mode 3): high bay camera, far 3200, fog 700+. game/horizon.gd adds sea, mountains, boats only in Sky view. _sky_grade lifts photo grass to green in Sky view. Sunset DAY_KEYS made purple-blue. Dev flag --sky-shots.

## 0.69.0 (code 137, 2026-11-27)
Pets rebuilt (main.gd _build_pet): baby flying Mini Dragon (hovers, flapping wings), Robo Pup, Hover Cat, Star Fox; tails and wings animate (_pet_anim). Dev flag --pet-shots.

## 0.68.0 (code 136, 2026-11-26)
Quest tracker (game/tracker.gd): QUESTS panel, arrow and beam in Paris, Tokyo, New York, Bangkok.

## 0.67.0 (code 135, 2026-11-26)
- Infected zones in outbreak missions: game/infected.gd (brute/runner zombie kinds, wrecks, barricades, safe zone, dead palette via g.infect_amt in _daynight_apply). Dev check: --infected-shots (HC_WORLD index). Biodome Asia Godot rebuild is shelved in docs/shelved/asia-godot-rebuild (not in game).

## 0.66.0 (code 134, 2026-11-26)
- daily.gd (new, g.daily): login streak (check_in 5 s after boot, only when no cmdline args), 3 daily goals of 4 (seal, rescue, quests, earn), overlay panel from Menu > PLAY, save section "daily"; hooks in outbreak.gd rescue/seal; test prints DAILY.

## 0.65.0 (code 133, 2026-11-26)
- outbreak.gd: figure() uses person_N.glb (recoloured, posed arms/legs, tweens); block_figure fallback; zombies chase within 13 m (tick_zombies), hp bar + hurt flash, die() respawns at world RET; big countdown label; main.gd test prints DEATH.

## 0.64.0 (code 132, 2026-11-26)
- Look pass: main.gd DAY_KEYS midday sun 1.08/warm, ambient 0.4 cool, tonemap exposure 0.98, contrast/saturation 1.12; paris.gd vmat albedo 0.86 + concrete triplanar texture (_real_setup); worlds.gd ground/grass colours darker; outbreak.gd green vignette (vig) grows with time.

## 0.63.0 (code 131, 2026-11-26)
- outbreak.gd (new): per-world rescue mission (ob in paris.gd; post at RET+(-5,0), 3 survivors near clues, 3 valves, 240 s, wrong order -20 s). worlds.gd: sealed_count, check_seal_bonus ($50000), seal_bonus saved in "sky". paris.gd: prompt/interact/tick/save hooks. Smoke test banner check made robust (hides lvl_root first).

## 0.62.0 (code 130, 2026-11-25)
- Explore mode: free camera tour of the city, 4 worlds and sky island (game/explore.gd).

## 0.61.1 (code 129, 2026-11-25)
- worlds.gd: shrine reward $100000+5000 XP, wish $5000; paris.gd: relic $10000, daily case 2000/200. build_sky: shrine floor rings, halos (tweened torus), orbiting crystals, sky beam.

## 0.61.0 (code 128, 2026-11-25)
- paris.gd: mystery (W clues/riddles/code/relic; clue orbs, case board at ret+(5,0,0), found_clue, submit_case, clue/relic save keys). worlds.gd: sky island at (9600,260,700) built lazily, relic_count/sky_open/enter_sky, shrine prompt, "sky" save section. main.gd: case_panel (_open_case, digit spinners), sky_button in world picker, shots test runs the mystery + sky flow.

## 0.60.0 (code 127, 2026-11-25)
- New game/worlds.gd (manager, DEFS for Paris/Tokyo/New York/Bangkok at C x=900/3200/5200/7200, z=700; hub portal + beam; picker API; save/load forwarding). paris.gd is now a data-driven per-world instance (W dict: landmark eiffel/crossing/times/prang, café, quests, save section). New data game/map/{tokyo,newyork,bangkok}_osm.json. main.gd: `paris` var is now a Worlds instance; world_panel picker (_open_worlds/_world_go), _portal_pressed, GO menu "World portal", _paris_shots loops all worlds.

## 0.59.2 (code 126, 2026-11-25)
- paris.gd PORTAL_REL now (-126,0,-40) = world (84,0,-8) on the Ridge lawn (the old south-of-dome spot was water); in_paris(). main.gd: portal_button "WORLD PORTAL"/"PORTAL HOME" (_build_travel, _place_portal_button, _portal_pressed, shown in the HUD refresh, hidden on clean screen / Stream Mode).

## 0.59.1 (code 125, 2026-11-25)
- paris.gd: light beam (140 m CylinderMesh, unshaded alpha) over the hub portal; go_portal() teleports next to it. main.gd: Menu GO list gets "Paris portal" (_menu_go.bind(paris.go_portal)).

## 0.59.0 (code 124, 2026-11-25)
- New game/paris.gd (RefCounted, built lazily on first portal entry at C=(900,0,700); hub portal at HUB_C+(0,0,64), return portal at C+(95,0,115)). Data game/map/paris_osm.json (OSM metres from the tower, lat0 48.8583 lon0 2.2945). Chunked building meshes + trimesh collider, window mesh visibility_range_end 170, MultiMesh roads/trees/lamps/tower. 4 quests, state saved via save_state/load_state. main.gd hooks: paris var, interact, action button prompt, save/load, _biosphere_tick, --paris-shots. OSM credit in menu line + credits.txt.

## 0.58.0 (code 123, 2026-11-24)
- New game/weather.gd (clock-seeded random showers, GPUParticles3D drops, under_roof ray, sets g.rain_amt; main.gd _daynight_apply greys sky/sun, fog closes in, road_mats go wet; Menu > Settings > Weather, saved as progress/weather_on; --rain forces it; dev modes stay dry). main.gd: _touch_text_focus() (touch -> LineEdit.edit(), tested in _smoke_typed_chat), filmic tonemap + new DAY_KEYS day rows, SSAO + radiance 128 on desktop only, sky train _speak() lines, Harbor Dome wall 40 m + lid. world_biosphere.gd: build_corner_rails()/rail(), park_lamp(), hedges via nature("nature_hedge"/"nature_hedge2") from blender-src/make_hedge.py. cafe.gd: toy palette (make_cafe.py TOY_COL override), barista arm pose with ForeArm. dome_quests.gd gift_pos keeps 14 m off the café. Sky train pillars over roads become portal frames (legs 1.1 m past the road edge, beam in caps). autoplay.gd: sidewalk_ok/path_clear/road_edge_dist, force_travel() every TRAVEL_EVERY=300 s, clear_screen() (AUTOPLAY_UI=1 keeps the HUD).

## 0.57.1 (code 122, 2026-11-24)
- cafe.gd rebuilt: pearl layout (alcove, wallpanel, canopy), StaticBody solids (solid()), barista arms +1.05, counter_spot at the plaza, plaza + lounge seats via g._hub_seat(...,"lounge"), lounge opens toward the tree. blender-src/make_cafe.py adds cafe_alcove/cafe_wallpanel. world_biosphere.gd hex_roof: edges clipped to the base ring. --cafe-shots sets dq.dry.

## 0.57.0 (code 121, 2026-11-24)
- New game/cafe.gd (Roastery + lounge, build_lounge, props from blender-src/make_cafe.py -> game/models/cafe_*.glb), hooks in main.gd (cafe var, interact, panel, speed perk, --cafe-shots, _smoke_cafe). dome_quests.gd: 10 café quests (idx 11-20), cq_* state saved. world_biosphere.gd: round beams, hex_roof, sign_frame.

## 0.56.10 (code 120, 2026-11-24)
- world_biosphere.gd: spotting no longer needs the camera frustum within 22 m; passport lists STILL TO SPOT animals. Site: Play in browser button first, ~60 MB note. main.gd smoke: _my_ach_tier() >= 2.

## 0.56.9 (code 119, 2026-11-23)
- Free chat: main.gd chat_edit LineEdit (max 150) + Send in chat_panel, _chat_send_text, _chat_clean (strips control/zero-width chars, links -> [link], CHAT_BAD words starred, cut at CHAT_MAX), _chat_wrap (26 per line), _chat_fit (panel stays on screen), _typing() guard in _input/keyboard poll. Net: position frame carries "qt" (text) for 4 s after sending; peers clean it again before showing (bubble + log). Smoke: _smoke_typed_chat. Shots: --chat-shots.

## 0.56.8 (code 118, 2026-11-23)
- Renamed to Chit Chat City (CCC): project.godot config/name (use_custom_user_dir + custom_user_dir_name="Harbor City" keeps the desktop save folder), export package/name, main.gd player-facing strings, web_shell.html, site pages, publish-release.py release title. Package id com.koko.harborcity and APK file name unchanged on purpose. New game/icon.png (ChatGPT-made CCC icon; config/icon), site favicon, site/assets/ccc-hero.jpg banner, web_shell loading background (base64).

## 0.56.7 (code 117, 2026-11-23)
- New game/festive_shop.gd (built by main as fest_shop, HUB_C+(-14,0,-24)): boutique pavilion, extra_panels shop UI (try/buy/wear), items from festive.gd ITEMS, save keys progress/fest_own + fest_worn. main.gd hooks: interact + action button, _apply_look (suit tint via tint_look, then dress_player), _toggle_menu finish, _layout_panels right-hand panel, face_camera in _process, _smoke_boutique, --shop-shots (_shop_shots).

## 0.56.6 (code 116, 2026-11-23)
- game/models/car_0..4.glb replaced by rev2 rounded hover vehicles (source ~/hover-vehicle-study/rev2, converted by blender-src/convert_new_cars.py: ~9.5k tris, 2x4.2 m, ~1.2 m tall, materials Body/Cabin/Glass/Light/Tail/Seat/Jet/Dark/Chrome/Beacon; old cars in reports/old-cars/). main.gd: --car-shots (_car_shots), peer cop-light boxes y=1.25. Slots: 0 Silver Coupe, 1 Taxi, 2 Police, 3 Shuttle, 4 Racer.

## 0.56.5 (code 115, 2026-11-23)
- main.gd: _hub_christmas now builds only _xm_grand_tree(HUB_C+(-8,0,0)) (8 cone tiers, MultiMesh garlands/fairy lights/ornaments, star, 30 gifts with ribbons); ring of small trees and gate planters removed. Luxury furniture: _lux_sofa_mesh/_lux_chair_mesh/_lux_table_mesh/_lux_pouf_mesh (SurfaceTool ArrayMesh, velvet+gold+marble) placed with _lux_batch; replaces sofa/chair/game_table/beanbag glb in _build_hub and _hub_vip. dome_quests TREE=(-8,0,0), tree check radius 7. New-player spawn HUB_C+(-24,0.9,0). Shots: hub-grand-tree, hub-lux-tables, hub-lux-sofas.

## 0.56.4 (code 114, 2026-11-23)
- main.gd: snow removed from _hub_christmas; floor disc is a darker polished StandardMaterial3D. New _hub_polish() (gold plaza rings, compass spokes, wall uplights), _hub_gate() (gold arch, pillars, open glass doors, welcome signs, red carpet, lamps; geodesic lattice carved at the west doorway), _hub_vip() (VIP_C=(234,0,52): dais, five sofas with seats, curved bar with stools, velvet ropes, chandelier, palms). dome_quests.gd: 11th quest "Relax in the VIP Lounge (20 s)" via vip_secs. Shots: hub-gate-front, hub-vip-front, hub-vip-inside.

## 0.56.3 (code 113, 2026-11-23)
- game/dome_quests.gd (Dome Quests: 10 daily quests, 12 gift boxes, streak, all-done bonus; saved under [domequests]; selftest asserted in smoke). hourly_challenge.gd now builds its own Challenge Corner via build_terminal(HUB_C+(-18,0,12)) (no sun_dome dependency). _hub_geodesic() in main.gd: icosphere frequency 5 hemisphere frame (MultiMesh struts and joint balls), amber outside-only film, base ring, interior omni lights; glass alpha 0.13.

## 0.56.2 (code 112, 2026-11-23)
- _hub_christmas() in main.gd (end of _build_hub): CPUParticles3D snow, _xm_tree, presents, string-light rings, snowmen, MERRY CHRISTMAS sign; always on. New players (ch_idx 0, step 0, no deliveries) spawn at HUB_C+(-10,0.9,0) after _load_progress. Chapter 1 gained steps Dome gate (150,0,32) and Ridge Pass (69,0,5.5); saves without chapters/intro and step>0 get +2. Sun Dome call, SPAWN_SUN_DOME and --sundome-shots removed (sun_dome.gd left unused); hourly challenge has no terminal.

## 0.56.1 (code 111, 2026-11-23)
- Sun Dome (game/sun_dome.gd: lattice, glass, sun core, pylons, floor inlays, Challenge Core with seats; built after _build_commons, skip with HC_SKIP=sundome). Spawn moved to SPAWN_SUN_DOME (-93,0.9,-22). Hourly Challenge (game/hourly_challenge.gd: kinds by UTC hour %3, selftest(), save keys hr_done/hr_total, hooks in action handler and action button). Stream Mode no longer blocks online autostart. Shots: run-sundome-shots.command (--sundome-shots). Next: Christmas theme, hangout features (emotes, jukebox), Blender animals.

## 0.56.0 (code 110, 2026-11-23)
- Stream Mode: game/autoplay.gd (state machine boot/to_dome/dome_quests/dome_stroll/leave_dome/to_station/waiting/riding/city; steers via g.stick), hook in main.gd after `booted = true`, launched with `--autoplay --autoplay-hours=N`. Run notes: docs/stream/RUN-STREAM-MODE.md. Next: taxi/careers phase, 3 h soak, Blender animals.

## 0.55.13 (code 109, 2026-11-23)
- Extra animals (spawn k=100+, RESERVE_FILL groups k=120+ in empty slots), livelier free roam (rest 0.4-3.5 s, speed 1.0), lantern quest no longer needs dusk, smaller sign, monolith cap removed. Next idea: Blender animal model rework.

## 0.55.12 (code 108, 2026-11-23)
- AFRICA_Y 3.4 -> 2.4 (all reserve domes); path_clear() keeps zone trees/boulders/mounds off the bridges (dome 0 zone props unchanged); PATHS gates set to "" (gate code kept, unused).

## 0.55.11 (code 107, 2026-11-23)
- Open reserve layout in all 7 domes (game/world_biosphere.gd: RESERVE_DOMES, RESERVE_SLOTS, RESERVE_PLAN, THEMES, PATHS, reserve_build/reserve_zone/reserve_wow/reserve_detail, reserve(i)). Per-dome boardwalk design in PATHS (arms, width, pier end, gate). Dome-specific old layouts (rich_landscape, phase2_landscape, garden_ring, sky_gallery) skipped for reserve domes. Shots: HC_DOME=n with --africa-shots (run-reserve-shots.command).

## 0.55.10 (code 106, 2026-11-23)
- Africa fixes: foyer walkway width 5.0 starting at z -38.4 (was 7.2, left an open end edge beside the ramp foot); inside_signpost() no longer called in domes; lanterns moved to rail edge. Next job: Savanna-style open habitats for the other 6 domes.

## 0.55.9 (code 105, 2026-11-23)
- Africa dome (dome 0) rebuilt as open Savanna Reserve in game/world_biosphere.gd (africa_reserve, africa_wow, africa_detail, AFRICA_ZONES, AFRICA_ARM_W/E): no pens, `a["free"]` roaming, raised boardwalk (ramp, deck, pier, 2 arms), 30 m spotting. Other 6 domes NOT converted yet. Dev flag --africa-shots (run-africa-shots.command).

## 0.55.8 (code 104, 2026-11-23)
- Glowing car-only road barrier (game/road_barrier.gd), cars put back on the road, checkpoint cars on the road, job stops on the kerb, Central Park and Union Station checkpoints moved. Careers code split into game/careers.gd.

## 0.55.7 (code 103, 2026-11-22)
Trials and Chase removed from the PLAY menu; `HIDDEN_PLACES` (Ridge Trailhead, Bay Promenade, Marina Heights) hidden from fast travel, pads, minimap icons, Directions, job spots; chapter Sun, Sea and Speed shortened. Docs: CODE-MAP*.md, docs/handover/*. Road barrier NOT included (next job).

## 0.55.6 (code 102, 2026-11-22)
Koko's feedback after 0.55.5. Dome entrance sign boards (`NAME BIODOME`, ENTER, FREE ENTRY); hub wall solid except 8 doors via `shell(..., gaps)` + `hub_doors()`; 23 waypoint visitors (`build_visitors`, `tick_visitors`); quests auto-start on entering a dome, `quest_guide()` arrow + distance, marker beams, auto-run on arrival (`auto_quest`; smoke sets it false). Tests added to `smoke()`: hub wall solid, doors open, quest auto-start. Release https://github.com/kokolo2020/GTA2027/releases/tag/v0.55.6 , APK 53,195,258 bytes, SHA256 e57ac40470c3874aad15580d51024c17dfd7b5e6a9b23f82124ad2fd7fd34ade. Not phone-tested.

## 0.55.5 (code 101)
Hub door frames (main.gd, old hex hub), `sky_gallery()` spiral walkway + 8 m lookout in 6 domes (not Asia), ring rails (`collision_wall`) and car fence `BIO_CAR_FENCE_R=168`.

## 0.55.4 (code 95-100 line)
Gold ENTER/EXIT door markers, visible plinth + glass walls in `shell()`, open ring loop `RING_R=72`, city-style signposts.

## 0.55.3
Old Biosphere look: thick saturated ribs, flower hedges, lamp posts, oaks, `garden_ring`, `colonnade`.

## 0.86.0 (code 166, 2026-12-05)
Koko: "we need to build the buzz and let players come back", then "Build", then "Release". New `game/comeback.gd` (g.comeback): Boss Night = one hour a day from `NIGHT_UTC_HOUR` (13:00 UTC = 20:00 Bangkok), city = day number % worlds; banner with GO (hidden while a live JOIN banner shows); `cure.gd need()` returns 1 during Boss Night in tonight's city (otherwise BOSS_NEED 3) and `victory()` pays x2. Invite codes: code = first 6 hex of sha256(uid); invitee paid at once, inviter paid over Online event "iv" (claim/ok, permanent id in key "u"); browser link `?invite=CODE`. `daily.gd`: 7-day track in the panel, day-7 prize = pet index 5 "Sun Dragon" (PETS entry with 4th element "streak", built as the Mini Dragon then `_pet_gild`). Menu > PLAY > Boss Night / Invite friends. Dev check: `-- --comeback-shots` (run-comeback.command). Not tested on the Fold5 or with two phones.

## 0.87.0 (code 167, 2026-12-05)
Koko: wants deeper exploration, buildings you walk into and live in "like real life", daily quests that start as you enter (cafe: order, pay, sit, drink); bosses stay as the break from routine. First building: new `game/cafe_inside.gd` (g.cafe_in). The room is built lazily at `C` (-14000,300,-900), far from the city like My Home; walls and ceiling are one-sided quads facing inward so no camera is ever blocked. Entry: doorway beside the dome Roastery (`build_door`, auto-teleport within 1.3 m, `armed` stops ping-pong) or Menu > GO > Cafe (`go`); exit mat inside (`leave`). Quests: `ORDER` pool of 7, three a day (`roll`), steps as dicts from `steps_for` (at/text/btn/opts/t/sit/stand/pay/pose/say), phases 0 walk, 1 card, 2 doing; `guide()` feeds `_guide_target()`. Sitting uses main's `hub_seats` with kind "lounge"; seats from `seat0` up are ours and are NOT sent to other players (main sends s=-1 for them, and now bounds-checks a peer's seat) because older clients would index past their seat list. `seat_camera` replaces main's dome seat camera inside. Dev check: `-- --cafein-shots` (run-cafein.command; env HC_CAFE_DAY picks the day). Not tested: the dome doorway by hand, four of the seven quests, the Fold5. Next buildings in the same pattern: school, shopping mall.

## 0.88.0 (code 168, 2026-12-05)
Koko after the cafe: "add shooting targets... a range where you have 2 mins to find and shoot all the targets. Not too easy", "near police station but have to pay". New `game/range_inside.gd` (g.range_in), same pattern as cafe_inside.gd: hall built lazily at `C` (-14000,300,-1500) with one-sided walls; door at `DOOR_AT` on the pavement beside the Police Station (auto-teleport) or Menu > GO > Shooting range; exit mat inside. A run (`start_run`, fee `FEE` 2000): `RUN_TIME` 120 s, `SHOTS` 30, `NEED` 20 real targets + 4 blue friends (-5 s). The run forces `walk_view` 3 (eye view) and restores it; FIRE button or key F calls `fire` -> `shoot_ray` from the camera (closest-approach test against target centres, physics ray for cover, aim help 1.35x radius on phone/web). Target kinds: static, pop (up 2.4 of 5.6 s), move (rails), far (small). Daily layout from a seeded RNG over the slot lists (`spawn_targets`). Medals bronze 12 / silver 20 / gold 20 with 20 s left; `TIER_PAY` is the total for the day (pays the difference on improving), repeats pay `REPEAT_PAY`. Gold sets `gold_day`: `cure.power()` x1.1 that day. Dev check: `-- --range-shots` (run-rangein.command). Not tested: aiming by hand, the door by hand, the Fold5. Not built: online leaderboard, daily range quest.

## 0.89.0 (code 169, 2026-12-06)
Koko: "We have a cafe and shooting range. Next is ?" -> mall, "Go". New `game/mall_inside.gd` (g.mall_in), same pattern as cafe_inside.gd: atrium built lazily at `C` (-14000,300,-2200); door at `DOOR_AT` on the pavement at Civic Mall (auto-teleport) or Menu > GO > Mall; exit mat inside. Standing at a shop spot (`near_shop`, `shop_card`) shows what it sells: GIFTBOX (`plush_today` = day number % 8, `PLUSH_PRICE`, mask `plush`, full set pays `PLUSH_SET_PAY` once), BITES (`SNACKS`: speed via `cafe.boost_until`, +15 XP once an hour), PAWS (main `PETS` idx 6 Shadow Cat and 7 Snow Fox, tag "mall"; Snow Fox needs `range_in.gold_day` set once), NEST (`HOME` mask `home`; `home_items(h)` draws them and the plush shelf in `my_world.house()`, and `my_world.signature()` includes `home_sig()` so the home rebuilds), INFO (`deal()`: 30% off one home item or pet, by day number). Mall pets are recolours: `_build_pet` maps kind {5:3,6:2,7:4} and `_pet_tint(node,body,accent)`; the Pet Palace list shows them as "sold only at PAWS" and its display stops at 5 pets. Quests: pool `ORDER` of six, three a day (`roll`), steps from `steps_for`, same pay as the cafe. Saved in section "mall_in". Dev check: `-- --mall-shots` (run-mallin.command) plays all six quests and buys from every shop. Not tested: by hand, the Fold5, what older clients show for a peer's mall pet (they clamp to the Sun Dragon). Not built: clothes shop, shared daily track across buildings.
