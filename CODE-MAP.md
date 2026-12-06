# CODE MAP (generated: do not edit by hand)

Regenerate with `python3 scripts/make-code-map.py` after every release. It is also the quickest way to find code:
`sed -n 'START,ENDp' game/main.gd` on a line range below, or `grep -n 'func _career_' game/main.gd`.

## How the code is organised

- `game/main.gd` (36858 lines, 1285 functions): one big script holding the whole city. GDScript has no partial classes, so it is indexed rather than split: sections and name prefixes below.
- `game/world_biosphere.gd`: the World Biosphere (self-contained module, talks to main through `g`). The model for new modules.
- `game/hub_jokes.gd`, `game/natural_player_trial.gd`: small helper scripts.
- `scripts/`: publisher and tools. `docs/world-biosphere/0.55.2/*.py`: preview, verify (smoke), profile, export.
- Rule for new work: put a new system in its own file (like world_biosphere.gd) instead of growing main.gd.

## Sections of main.gd (labelled in the source)

| Lines | Section | Funcs |
|---|---|---|
| 1-709 | Core: constants, setup, input, driving, save/load, HUD (unlabelled) | 4 |
| 710-782 | v0.34.6: futuristic towers for the old city | 1 |
| 783-861 | v0.34.4: "100 years from now" skins for walls, roofs and pavements | 5 |
| 862-922 | v0.34.4: futuristic road surface | 2 |
| 923-2131 | v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt) | 57 |
| 2132-2634 | Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars. | 20 |
| 2635-2807 | v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop) | 11 |
| 2808-3327 | public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield | 26 |
| 3328-3382 | v0.12.0: player level (derived from progress, so old saves convert automatically) | 6 |
| 3383-3485 | v0.11.0: online police vs thief | 4 |
| 3486-4434 | v0.10.0: chase mode (offline) | 38 |
| 4435-5121 | v0.14.0: Blender-made people (player, pedestrians, online players on foot) | 23 |
| 5122-5240 | v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu) | 7 |
| 5241-5278 | v0.30.1: nothing to collect stands in a road | 4 |
| 5279-5418 | v0.30.1: quests are offered when you get near them; you choose to take them | 7 |
| 5419-5786 | v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets) | 13 |
| 5787-6286 | v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos | 31 |
| 6287-6537 | v0.33.5: track a player (the arrow follows them around the city) | 9 |
| 6538-7033 | v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz | 25 |
| 7034-7327 | Party Quiz: everyone in the quiz zone gets the same question at the same time | 11 |
| 7328-9061 | v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online) | 46 |
| 9062-12256 | v0.5.0: original synthesized radio and ambient pedestrians | 50 |
| 12257-12905 | v0.16.0: Skyline District (big downtown), traffic with signals, busier streets | 22 |
| 12906-13009 | old city and Bay details | 1 |
| 13010-13419 | traffic | 10 |
| 13420-13788 | v0.17.0: minimap, full map and camera views (Far / Close / In-car) | 14 |
| 13789-14069 | camera views | 10 |
| 14070-14317 | v0.17.0: level-up celebration | 8 |
| 14318-14439 | v0.18.0: walk-in stadium | 5 |
| 14440-14618 | v0.18.0: guidance arrows and checkpoints | 6 |
| 14619-14804 | checkpoints | 9 |
| 14805-15083 | v0.18.0: Harbor Dome social hub | 2 |
| 15084-15134 | v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents) | 3 |
| 15135-15458 | v0.56.5: one grand Christmas tree and luxury furniture | 16 |
| 15459-15614 | v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside | 1 |
| 15615-15863 | v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome | 8 |
| 15864-16078 | people: sitting pose, bots, bubbles, emotes | 6 |
| 16079-16197 | seats | 6 |
| 16198-16354 | game panel | 7 |
| 16355-16475 | tic-tac-toe | 7 |
| 16476-16527 | rock paper scissors | 4 |
| 16528-16610 | online table messages | 2 |
| 16611-16686 | comedy show | 4 |
| 16687-17587 | quick chat and emotes | 26 |
| 17588-17753 | v0.18.1: main chat feed and "looking for players" invites | 10 |
| 17754-17995 | v0.18.2: nickname and HUD relayout | 12 |
| 17996-18283 | v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park) | 11 |
| 18284-18393 | v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes) | 4 |
| 18394-18721 | circuit geometry | 12 |
| 18722-18819 | race car rental | 5 |
| 18820-18834 | speed effects | 2 |
| 18835-18885 | track helpers | 5 |
| 18886-19122 | events | 11 |
| 19123-19175 | boosters and spikes | 4 |
| 19176-19233 | online races | 2 |
| 19234-19589 | raceway panel, HUD, board | 10 |
| 19590-19797 | v0.22.0: Call Car | 6 |
| 19798-20271 | v0.23: RUN toggle and fast travel between districts | 26 |
| 20272-20345 | v0.24: "Scan to play" QR code (opens the browser version and turns Online on) | 4 |
| 20346-20782 | v0.24: starter crate (new players) / welcome-back crate (one time for existing saves) | 12 |
| 20783-21809 | v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once) | 20 |
| 21810-21960 | v0.24.1: Quests list (nearby quick quests, pick any one) | 8 |
| 21961-21995 | v0.24.1: your own name tag above your head (or above your car) | 2 |
| 21996-22310 | v0.33.6: Harbor Food Court (three street stands with crowds, old city) | 14 |
| 22311-22632 | v0.36: Harbor Commons, a modern park in the empty field by Bay Road | 4 |
| 22633-22947 | v0.36: the daily puzzle | 17 |
| 22948-23136 | v0.37 - v0.39: THE BIOSPHERE | 22 |
| 23137-23509 | building blocks | 23 |
| 23510-24011 | building | 16 |
| 24012-24167 | garden planting | 11 |
| 24168-24575 | the four layouts | 4 |
| 24576-24846 | animals | 8 |
| 24847-25000 | animation, spotting and rewards | 6 |
| 25001-25525 | v0.40: STYLE - hair, faces, builds, clothes, accessories and relics | 8 |
| 25526-25679 | your look: apply, save, share | 9 |
| 25680-26107 | stores and the wardrobe | 23 |
| 26108-26575 | HARBOR GALLERIA: the shopping mall | 14 |
| 26576-26727 | featured outfits and the Sky Run | 7 |
| 26728-26824 | v0.41: THE SKY GARDEN | 5 |
| 26825-26962 | building | 5 |
| 26963-27143 | plants | 6 |
| 27144-27263 | interacting | 7 |
| 27264-27507 | the garden screen | 9 |
| 27508-27546 | v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar | 2 |
| 27547-27578 | album | 2 |
| 27579-27630 | season | 6 |
| 27631-27638 | Harbor Night | 1 |
| 27639-27670 | check-in calendar | 1 |
| 27671-27847 | the panel | 8 |
| 27848-28086 | v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard") | 17 |
| 28087-28715 | v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard | 20 |
| 28716-28960 | v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news) | 8 |
| 28961-29139 | v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams) | 4 |
| 29140-29176 | v0.34.5: a parked car drives itself home after 2 minutes | 3 |
| 29177-29273 | v0.34.7: modern bus shelters with live displays, and city buses in traffic | 3 |
| 29274-29565 | v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online) | 15 |
| 29566-29666 | v0.24.1: glowing ring under real players (NPC walkers have none) | 3 |
| 29667-29990 | v0.24.1: FIND ME! (online hide-and-seek with prize money) | 12 |
| 29991-30101 | v0.24.2: road map (for moving people off the road) | 8 |
| 30102-30397 | v0.26: Sunset Beach (east island) and Westside (west of the Civic Center) | 7 |
| 30398-30592 | v0.27: one connected city, Harbor Loop sky train, day and night | 6 |
| 30593-31260 | Harbor Loop sky train | 27 |
| 31261-31644 | Day and night | 11 |
| 31645-32282 | v0.27 smoke test and screenshots | 2 |
| 32283-32699 | v0.27: Harbor International Airport (north of the city) | 10 |
| 32700-33213 | v0.44: people who walk around (Galleria, Biosphere, plazas) | 15 |
| 33214-33374 | v0.44: directions (signposts at junctions, Directions menu) | 4 |
| 33375-33471 | the Directions panel and chip | 7 |
| 33472-34013 | v0.44: Grand Central | 16 |
| 34014-34305 | v0.44: filling the empty land | 8 |
| 34306-34340 | v0.45: hover car underglow | 1 |
| 34341-34505 | v0.46: what is inside the Grand Central shops | 1 |
| 34506-34537 | v0.47: street stalls downtown | 2 |
| 34538-34636 | v0.48: places that open as you level up | 6 |
| 34637-34681 | v0.50: city careers | 5 |
| 34682-34732 | v0.52: careers as clear job loops | 3 |
| 34733-34740 | taxi | 1 |
| 34741-34744 | paramedic | 0 |
| 34745-34749 | police | 1 |
| 34750-34755 | firefighter | 1 |
| 34756-34765 | the step bar | 2 |
| 34766-34792 | cut scenes | 1 |
| 34793-34797 | siren | 0 |
| 34798-34809 | the Careers panel | 3 |
| 34810-35233 | v0.50: homes | 17 |
| 35234-35569 | decorating | 7 |
| 35570-35704 | v0.51: home layout (living room, bedroom, bathroom) | 6 |
| 35705-36138 | v0.51: Chapters (a guided story across the whole map) | 16 |
| 36139-36177 | v0.51.1: join and leave messages | 3 |
| 36178-36442 | v0.51.2: Photo mode (clean screenshots) | 9 |
| 36443-36741 | v0.51.3: stream joiners | 9 |
| 36742-36858 | v0.52.1: streamer mode shows only what the stream needs | 4 |

## Function families (name prefixes with 6+ functions)

The prefix usually names the system. Span = first to last function line (families can be interleaved with others).

| Prefix | What | Funcs | Lines (first-last) |
|---|---|---|---|
| `_future_*` | neon / futuristic look | 7 | 714-5775 |
| `_nearest_*` |  | 9 | 1365-18029 |
| `_car_*` |  | 7 | 1530-34309 |
| `_online_*` | Supabase realtime multiplayer | 23 | 2133-17649 |
| `_shop_*` | Marina Heights shops | 9 | 2765-17275 |
| `_bus_*` | Airport Line and city buses | 14 | 2809-29251 |
| `_level_*` | player levels | 7 | 3339-14183 |
| `_chase_*` | police chase mode | 11 | 3487-3734 |
| `_quest_*` | quests | 8 | 5325-21932 |
| `_sky_*` | Harbor Loop sky train, sky look | 32 | 5665-31239 |
| `_crew_*` | crews | 6 | 5854-6192 |
| `_style_*` | hair, clothes, wardrobe | 18 | 5910-26096 |
| `_social_*` | friends, invites | 8 | 5958-6416 |
| `_soc_*` | social extras | 8 | 5997-6290 |
| `_c4_*` | Connect Four | 9 | 6631-6747 |
| `_rx_*` | Reaction Duel | 6 | 6774-6849 |
| `_quiz_*` | party quiz | 9 | 7097-7294 |
| `_ach_*` | achievements | 8 | 7515-26091 |
| `_radio_*` | radio and ambience | 8 | 9066-9230 |
| `_smoke_*` | smoke tests | 47 | 9478-36805 |
| `_pet_*` |  | 7 | 11092-28468 |
| `_shot_*` | screenshot modes | 8 | 12239-36277 |
| `_hub_*` | Harbor Dome hub | 12 | 14863-18260 |
| `_lux_*` |  | 12 | 15278-15407 |
| `_ttt_*` | tic-tac-toe | 7 | 16358-16449 |
| `_chat_*` |  | 10 | 16827-17202 |
| `_sg_*` | Sky Garden | 28 | 17538-27377 |
| `_rw_*` | Raceway | 30 | 18409-19337 |
| `_crate_*` | starter crate | 8 | 20366-20687 |
| `_quick_*` | quick quests | 11 | 20824-21668 |
| `_fc_*` | food court and shared 3D part helpers | 13 | 22013-25632 |
| `_pz_*` | daily puzzle | 10 | 22656-22824 |
| `_bio_*` | OLD Biosphere (hex hub; the live one is world_biosphere.gd) | 79 | 23010-26543 |
| `_ga_*` | Galleria mall | 13 | 26144-26655 |
| `_season_*` | season pass | 6 | 27580-27612 |
| `_lb_*` | leaderboard | 12 | 27956-28040 |
| `_ds_*` | digital signs | 6 | 28748-28910 |
| `_treasure_*` | treasure hunt | 10 | 29292-29551 |
| `_fm_*` | Find Me | 11 | 29688-29861 |
| `_ap_*` | Harbor Airport | 7 | 32493-32613 |
| `_nav_*` | walker nav grids | 9 | 32714-32960 |
| `_dir_*` | Directions panel | 7 | 33249-33445 |
| `_gc_*` | Grand Central | 9 | 33501-34342 |
| `_career_*` | careers and jobs (taxi, medic, police, fire) | 12 | 34662-36659 |
| `_home_*` | homes | 21 | 34850-35649 |
| `_ch_*` | chapters | 6 | 35768-35815 |

## Landmarks: entry points and builders (the core lives here, spread across sections)

Entry points: `_ready`:327, `_apply_car`:1491, `_collider`:1749, `_level`:3357, `_input`:7867, `_physics_process`:8015, `_refresh_hud`:8402, `_toggle_menu`:8588, `_show_toast`:8703, `_save_progress`:8707, `_load_progress`:8826, `_process`:9243, `_blocked_at`:10449, `_blocker`:10464, `_apply_view`:13857, `_place_lock_of`:34551

World builders (`_build_*`): `_build_world`:1167, `_build_collectibles`:1304, `_build_bay`:1606, `_build_north`:1876, `_build_nm_blocks`:1993, `_build_north_landscape`:2078, `_build_landscape`:2115, `_build_bus`:2815, `_build_marina`:2962, `_build_hat`:3075, `_build_ridge`:3922, `_build_panels`:4196, `_build_player`:4356, `_build_car`:4394, `_build_hud`:4882, `_build_quest_offer`:5295, `_build_future`:5460, `_build_neon`:5474, `_build_holograms`:5580, `_build_sky_traffic`:5647, `_build_social`:6211, `_build_dance_floor`:6390, `_build_arcade`:6580, `_build_arcade_panel`:6929, `_build_quiz`:7151, `_build_ach`:7650, `_build_peds`:9294, `_build_downtown`:12639, `_build_park`:12862, `_build_plaza`:12891, `_build_city_detail`:12907, `_build_traffic`:13011, `_build_minimap`:13575, `_build_view_controls`:13790, `_build_level_fx`:14081, `_build_stadium_walls`:14334, `_build_guidance`:14499, `_build_checkpoints`:14620, `_build_hub`:14867, `_build_hub_bots`:15890, `_build_game_panel`:16199, `_build_chat`:16710, `_build_feed`:17597, `_build_nick_panel`:17793, `_build_civic`:18095, `_build_raceway`:18495, `_build_rw_parking`:18529, `_build_rw_pits`:18574, `_build_rw_track`:18611, `_build_rw_trackside`:18652, `_build_raceway_ui`:19235, `_build_travel`:19860, `_build_qr`:20279, `_build_crate_ui`:20399, `_build_quick_props`:20935, `_build_quest_list`:21819, `_build_food_court`:22136, `_build_commons`:22369, `_build_puzzle_panel`:22793, `_build_biosphere`:23511, `_build_biosphere_legacy`:23515, `_build_style_panel`:25759, `_build_galleria`:26183, `_build_ga_fun`:26610, `_build_sky_garden`:26846, `_build_sg_panel`:27265, `_build_hp_panel`:27672, `_build_lb`:27898, `_build_market`:28112, `_build_gear`:28201, `_build_pet`:28275, `_build_market_panel`:28528, `_build_display`:28781, `_build_streamer`:28978, `_build_treasure_props`:29375, `_build_treasure`:29419, `_build_expansion`:30212, `_build_connect`:30439, `_build_skytrain`:30778, `_build_airport`:32317, `_build_signposts`:33272, `_build_dir_panel`:33376, `_build_grand_central`:33734, `_build_gc_towers`:33902, `_build_fill`:34083, `_build_gardens`:34151, `_build_fan_plaza`:34261, `_build_street_stalls`:34510, `_build_place_signs`:34568, `_build_career_panel`:34799, `_build_homes`:34865, `_build_home_panels`:35235, `_build_chapters_ui`:35907


## Smoke tests in main.gd

- `_smoke_test` line 9478
- `_smoke_chase` line 10131
- `_smoke_orole` line 10164
- `_smoke_levels` line 10193
- `_smoke_bus` line 10234
- `_smoke_chase_extras` line 10319
- `_smoke_marina` line 10347
- `_smoke_radio_peds` line 10489
- `_smoke_typed_chat` line 10559
- `_smoke_chat_touch` line 10578
- `_smoke_cafe` line 10599
- `_smoke_boutique` line 10625
- `_smoke_models` line 10653
- `_smoke_garage_ridge` line 10677
- `_smoke_downtown` line 13262
- `_smoke_views` line 14007
- `_smoke_level_fx` line 14284
- `_smoke_stadium_eye` line 14371
- `_smoke_guidance_checkpoints` line 14729
- `_smoke_hub` line 17028
- `_smoke_nick` line 17915
- `_smoke_sites_reachable` line 17965
- `_smoke_raceway` line 19371
- `_smoke_follow_call` line 19692
- `_smoke_travel` line 20146
- `_smoke_qr` line 20339
- `_smoke_crate` line 20639
- `_smoke_quick` line 21701
- `_smoke_quests` line 21935
- `_smoke_chat` line 22865
- `_smoke_feet` line 22903
- `_smoke_commons` line 22924
- `_smoke_biosphere` line 24997
- `_smoke_style` line 25266
- `_smoke_car_barriers` line 27383
- `_smoke_sky_garden` line 27424
- `_smoke_pass` line 27785
- `_smoke_treasure` line 29624
- `_smoke_findme` line 29917
- `_smoke_v27` line 31646
- `_smoke_airport` line 32656
- `_smoke_strollers` line 33098
- `_smoke_careers_homes` line 35360
- `_smoke_chapters` line 35993
- `_smoke_photo` line 36349
- `_smoke_stream_join` line 36576
- `_smoke_streamer_clean` line 36805

## Other scripts

### game/autoplay.gd (498 lines, 26 funcs)

Functions: `_init`:44, `_ready`:47, `goto`:57, `steer`:64, `watchdog`:85, `ready_to_play`:103, `_physics_process`:106, `clear_screen`:173, `force_travel`:186, `start_dome_route`:204, `walk_route_tick`:218, `on_enter`:230, `dome_quest_tick`:246, `prepare_station`:269, `station_tick`:279, `wait_tick`:298, `ride_tick`:312, `arrive_city`:328, `road_edge_dist`:350, `sidewalk_ok`:363, `path_clear`:371, `note_trail`:399, `novelty`:405, `pick_wander`:412, `city_tick`:453, `shot_tick`:489

### game/boss_models.gd (413 lines, 22 funcs)

Sections: 122 Blender-made versions; 196 the dragon (Paris): red scales, big wings, a tail, fire in its mouth; 239 the neon serpent (Tokyo): a coiled body, a raised cobra head with a glowing hood; 270 the rock giant (New York): grey stone, glowing gold cracks, mossy shoulders, crystal crown; 309 the river kraken (Bangkok): a big teal dome head, glowing eyes and waving tentacles; 340 THE WORLD EATER (the Ultimate boss): a dark crystal core with a giant eye, spinning rings, a crown of spikes,

Functions: `_init`:12, `mat`:15, `glow`:18, `part`:21, `ball`:26, `cone`:29, `box`:32, `pivot`:35, `anim`:42, `animate`:47, `glb`:75, `has_glb`:91, `build`:94, `dragon_glb`:123, `serpent_glb`:144, `golem_glb`:157, `kraken_glb`:168, `dragon`:197, `serpent`:240, `golem`:271, `kraken`:310, `ultimate`:342

### game/cafe.gd (618 lines, 28 funcs)

Sections: 281 the lounge: a big partitioned hang-out area with booth bays (white, porthole screens, glowing strips); 406 interaction; 484 ordering

Functions: `_init`:40, `rng_f`:44, `lp`:48, `prop`:51, `solid`:62, `glass`:71, `tangent_box`:80, `build_cafe`:85, `build_lounge`:282, `in_lounge`:376, `counter_spot`:379, `holding_cup`:383, `build_cup`:387, `tint_cup`:395, `near`:407, `button_text`:412, `hour_number`:415, `special_index`:418, `price_of`:421, `speed_mult`:425, `_process`:428, `build_panel`:485, `open`:509, `close`:515, `refresh`:519, `player_name`:559, `pick`:563, `finish_order`:583

### game/cafe_inside.gd (1165 lines, 53 funcs)

Sections: 92 small helpers; 230 the doorway in the Harbor Dome; 275 the room; 604 coming and going; 658 today's quests; 876 every frame; 1015 the quest strip and the action card; 1143 save

Functions: `_init`:89, `live`:94, `today`:97, `day_num`:100, `m`:103, `bx`:120, `cyl`:131, `ball`:144, `solid`:158, `quad`:168, `tex_mat`:180, `label3`:187, `shadow`:202, `build_door`:232, `build`:277, `windows`:321, `front`:358, `counter`:374, `chair`:440, `table`:453, `plant`:465, `seating`:476, `corner`:497, `lamps`:541, `npc`:559, `people`:580, `inside`:606, `go`:612, `leave`:627, `seat_camera`:639, `special_i`:660, `roll`:663, `steps_for`:672, `fmt`:747, `left_today`:760, `start_next`:767, `drop_quest`:781, `target`:790, `guide`:798, `tap`:804, `complete`:833, `finish`:847, `tick`:878, `enter`:925, `quest_tick`:937, `pose`:997, `build_ui`:1017, `big`:1053, `card`:1063, `place_ring`:1105, `hide_ring`:1139, `save_state`:1145, `load_state`:1152

### game/careers.gd (1231 lines, 64 funcs)

Functions: `_init`:7, `_career_rank`:10, `_career_rank_name`:17, `_career_mult`:20, `_career_spots`:23, `_career_pick`:51, `_career_block_reason`:62, `_career_start`:75, `_career_lights`:94, `_career_lights_off`:109, `_career_end`:118, `_career_clear_job`:134, `_cid`:147, `_career_place_name`:150, `_career_tag`:162, `_career_person`:179, `_cj_pp`:206, `_cj_anim`:209, `_cj_pose`:215, `_cj_pose_tick`:240, `_cj_hands_up`:245, `_cj_face`:248, `_career_fire`:254, `_career_next`:318, `_career_target`:356, `_career_pay`:366, `_career_rank_line`:374, `_career_job_done`:380, `_career_job_failed`:399, `_career_tick`:407, `_taxi_meter`:469, `_taxi_tip`:489, `_cs_taxi_pickup`:495, `_taxi_seat`:528, `_cs_taxi_dropoff`:540, `_stretcher`:584, `_cs_medic_load`:596, `_cs_medic_unload`:635, `_cs_police_radio`:666, `_career_chase_over`:679, `_fire_aimed`:722, `_fire_hose_tick`:732, `_cs_fire_out`:789, `_career_bar_build`:818, `_career_steps_bbcode`:848, `_career_bar_text`:862, `_career_bar_tick`:891, `_career_hud`:908, `_cs_play`:915, `_cs_tick`:929, `_cs_skip`:946, `_cs_finish`:952, `_cs_side_cam`:968, `_cs_cam`:987, `_cs_ui`:1001, `_cs_caption`:1052, `_cs_mirror`:1071, `_siren_sound`:1118, `_siren`:1140, `_build_career_panel`:1153, `_open_careers`:1192, `_career_ach_line`:1210, `_career_close`:1225, `_career_end_close`:1229

### game/city_round.gd (150 lines, 15 funcs)

Functions: `_init`:27, `live`:30, `today`:33, `fresh`:36, `count`:42, `bonus`:49, `mark`:53, `line`:83, `summary`:89, `indoors`:96, `tick`:99, `build`:124, `open`:135, `save_state`:139, `load_state`:145

### game/comeback.gd (390 lines, 37 funcs)

Sections: 42 Boss Night; 204 invite codes; 379 save

Functions: `_init`:36, `live`:39, `now`:44, `day_start`:47, `on`:50, `left`:55, `until`:58, `city`:68, `night_in`:77, `city_name`:81, `boss_name`:86, `local_time`:91, `span`:98, `info_line`:104, `show_info`:109, `tick`:112, `night_tick`:122, `banner_tick`:141, `banner_build`:167, `go`:193, `dismiss`:199, `my_code`:206, `clean`:209, `use_code`:216, `web_invite`:242, `invite_tick`:253, `net`:262, `link`:289, `copy_link`:292, `summary`:296, `refresh`:312, `open`:318, `close`:324, `is_open`:331, `build`:334, `save_state`:381, `load_state`:386

### game/cure.gd (2627 lines, 105 funcs)

Sections: 317 the infected that roam the city; 595 the cure gun; 1144 v0.76: victory; 1292 boss music: an original loop, made in code a little each frame so nothing stutters; 1417 every frame; 1575 the boss; 2341 quest tracker rows; 2608 save

Functions: `_init`:190, `today`:195, `roll_day`:198, `boss`:207, `bhp`:210, `boss_name`:213, `local`:216, `world`:219, `arena`:222, `arena_pos`:294, `players_here`:297, `need`:308, `power`:312, `bases`:318, `open_at`:327, `free_spot`:330, `add_zombie`:342, `populate`:360, `build_lair`:389, `make_sleeper`:490, `creature`:501, `boss_dress`:510, `simple`:549, `despawn`:566, `targets`:592, `fire`:596, `role`:641, `lvl`:655, `dmg_mult`:658, `mhp`:661, `add_charge`:666, `blast`:669, `spell_target`:672, `cure_around`:692, `spell`:703, `freeze_boss`:783, `heal_me`:788, `float_num`:799, `flush_nums`:810, `aim_p`:822, `kill_hit`:828, `cast`:832, `cast_pose`:837, `_cast_body`:925, `heal_fx`:941, `blast_fx`:963, `hit_zombie`:985, `cure`:997, `check_quests`:1036, `beam`:1046, `tone`:1071, `sfx_cast`:1098, `sfx_hit`:1110, `sfx_heal`:1113, `sfx_siren`:1116, `sfx_sting`:1121, `zap`:1125, `roar`:1128, `thunder`:1133, `show_title`:1137, `level_up_now`:1145, `victory`:1156, `firework`:1235, `fanfare`:1266, `party_tick`:1279, `music_begin`:1293, `music_score`:1298, `music_step`:1331, `music_play`:1395, `music_stop`:1408, `thud`:1414, `tick`:1418, `move_zombies`:1488, `damage`:1519, `die`:1527, `tick_trapped`:1536, `rescue`:1553, `prompt`:1576, `owns`:1583, `interact`:1586, `wake`:1589, `call_help`:1609, `send`:1622, `net`:1626, `party_net`:1667, `party_clear`:1701, `boss_start`:1708, `pet_fight`:1824, `role_hit`:1878, `role_pet`:1882, `_pet_bolt`:1900, `_pet_lunge`:1917, `hit_boss`:1925, `haz_tick`:1945, `boss_tick`:1983, `boss_end`:2266, `goto_arena`:2335, `quest_items`:2342, `bar`:2375, `out_label`:2390, `build_hud`:2400, `hud`:2487, `set_sky`:2600, `save_state`:2609, `load_state`:2619

### game/daily.gd (249 lines, 19 funcs)

Functions: `_init`:35, `live`:38, `today`:42, `day_num`:45, `roll`:48, `check_in`:62, `bump`:94, `value`:102, `settle`:105, `tick`:128, `bump_quiet`:146, `summary`:153, `track`:170, `refresh`:180, `open`:184, `close`:190, `build`:194, `save_state`:223, `load_state`:234

### game/day_jobs.gd (852 lines, 45 funcs)

Sections: 156 screen; 371 where to?; 493 a shift

Functions: `_init`:118, `dry`:122, `today`:125, `rank`:128, `rank_name`:135, `next_line`:138, `save_state`:144, `load_state`:149, `build_ui`:157, `btn`:241, `clear`:253, `close_all`:258, `busy`:265, `cafe_ok`:268, `hs_world`:271, `build_set`:274, `next_station`:317, `guide`:327, `build_strip`:331, `serve`:363, `open_where`:372, `offer`:404, `move`:427, `spot_of`:433, `place_of`:445, `build_pads`:452, `sign_pads`:468, `city`:473, `taxi`:478, `go_home`:484, `again`:489, `start`:494, `mult`:526, `next_round`:529, `choice`:612, `show_steps`:619, `market_fill`:633, `market_change`:650, `tap`:671, `win`:723, `miss`:740, `lose`:747, `after`:753, `finish`:759, `tick`:787

### game/day_run.gd (568 lines, 30 funcs)

Sections: 295 the action card

Functions: `_init`:71, `dry`:74, `today`:77, `save_state`:80, `load_state`:89, `at_home`:99, `shifts_sum`:102, `where_of`:109, `acts_of`:114, `target`:119, `reach`:136, `guide`:140, `build_ui`:150, `big`:191, `enter`:201, `begin`:214, `advance`:232, `finish`:251, `shortcut`:272, `home_now`:290, `pick`:296, `do_act`:311, `next_news`:316, `choose_evening`:323, `card`:332, `arm`:400, `pose`:414, `place_ring`:438, `hide_ring`:473, `tick`:477

### game/dome_quests.gd (531 lines, 30 funcs)

Sections: 148 state; 200 rewards; 312 3D gift boxes

Functions: `_init`:62, `today`:65, `done_count`:68, `gift_count`:75, `gift_pos`:82, `gift_pay`:94, `total_today`:97, `quest_pos`:105, `progress`:126, `_bits`:141, `new_day`:149, `save_state`:167, `load_state`:183, `pay`:201, `award`:213, `take_gift`:229, `cafe_order`:244, `cafe_check`:251, `check_at`:264, `build_presents`:313, `refresh_presents`:351, `build`:356, `in_dome`:387, `refresh_ui`:390, `draw`:397, `guide`:416, `open`:423, `close`:429, `_process`:433, `selftest`:466

### game/explore.gd (298 lines, 20 funcs)

Functions: `noop`:31, `_init`:34, `can_enter`:37, `enter`:40, `exit`:69, `add_button`:88, `build_ui`:98, `cycle_speed`:126, `update_speed`:130, `aim`:134, `jump`:140, `min_y`:166, `apply_camera`:172, `tick`:178, `look`:199, `hit_button`:204, `press`:211, `release`:229, `drag`:244, `input`:266

### game/festive.gd (270 lines, 13 funcs)

Sections: 91 the catalogue: [id, name, slot, price]. Suits also recolour the shirt and trousers.

Functions: `_init`:11, `mat`:14, `add`:28, `box`:37, `ball`:42, `torus`:52, `cyl`:60, `rod`:69, `feather`:81, `suit_colors`:110, `build`:119, `dress`:248, `spin`:265

### game/festive_shop.gd (318 lines, 20 funcs)

Sections: 22 the building; 115 ownership / wearing; 149 the panel; 304 save

Functions: `_init`:18, `build_boutique`:23, `near`:99, `button_text`:104, `_process`:107, `item`:116, `shown`:122, `put_on`:125, `tint_look`:136, `dress_player`:144, `build_panel`:150, `open`:180, `finish`:193, `close`:199, `face_camera`:203, `refresh`:213, `pick`:262, `strip`:296, `save_to`:305, `load_from`:309

### game/garden.gd (325 lines, 20 funcs)

Functions: `_init`:20, `_reset`:64, `_ground`:67, `_tint`:77, `_add`:81, `_flush`:85, `_ok`:108, `_dir`:117, `_build`:123, `_block`:157, `_plant`:176, `_round_tree`:189, `_palm`:204, `_banana`:220, `_papaya`:234, `_dragon`:246, `_melon`:258, `_rows`:266, `_grapes`:287, `_extras`:302

### game/garden_exotic.gd (404 lines, 27 funcs)

Sections: 65 quests; 150 building

Functions: `_init`:40, `today`:62, `tick`:66, `watered_today`:109, `_pay`:117, `status`:128, `save_state`:135, `load_state`:141, `A`:151, `T`:154, `R`:157, `_beam`:160, `_clearing`:180, `_leaf`:193, `_p_rafflesia`:198, `_p_titan`:211, `_p_lily`:220, `_p_bamboo`:239, `_p_flytrap`:254, `_p_rainbow`:272, `_p_traveller`:286, `_p_orchid`:298, `_saguaro`:318, `_p_cactus`:330, `_p_dragonblood`:347, `_border_plant`:358, `_borders`:385

### game/garden_quests.gd (440 lines, 22 funcs)

Sections: 115 fruit on the ground; 211 picking and rewards; 382 save

Functions: `_init`:72, `in_garden`:75, `today`:78, `chain_done`:81, `current`:84, `title`:94, `qname`:103, `kinds_found`:108, `spot_in`:118, `clear_picks`:141, `add_pick`:147, `spawn`:177, `pay`:212, `pick`:222, `finish`:246, `fail_speed`:264, `build_hud`:273, `refresh`:306, `tick`:311, `save_state`:383, `load_state`:392, `selftest`:415

### game/horizon.gd (95 lines, 7 funcs)

Functions: `_init`:11, `_mat`:21, `_part`:28, `_sea`:37, `_mountains`:43, `_boats`:61, `tick`:85

### game/hourly_challenge.gd (424 lines, 25 funcs)

Sections: 116 puzzle generation (deterministic per hour); 267 panel; 379 sign + announcements

Functions: `build_terminal`:34, `_init`:70, `now_hour`:73, `secs_left`:76, `near`:79, `button_text`:85, `build_panel`:88, `neighbours`:117, `flip`:127, `make`:131, `is_done`:185, `tap`:198, `cycle`:214, `check`:220, `win`:244, `open`:268, `close`:279, `reset`:283, `style_btn`:290, `draw`:294, `reward_line`:336, `draw_code`:341, `refresh_sign`:380, `_process`:392, `selftest`:405

### game/hub_jokes.gd (102 lines, 0 funcs)

Functions: 

### game/infected.gd (352 lines, 16 funcs)

Functions: `_init`:25, `post_local`:30, `ash_ground`:33, `reset`:90, `clear`:96, `dress`:121, `part`:155, `box`:167, `wreck`:172, `smoke`:208, `litter`:260, `barricade`:282, `fire`:292, `safe_zone`:306, `spawn_runners`:324, `tick`:339

### game/legend_aura.gd (218 lines, 9 funcs)

Functions: `_init`:27, `is_max`:30, `tick`:33, `build`:80, `_alpha`:162, `_wing`:170, `_feather`:191, `_flat_ring`:206, `_line`:214

### game/mall_inside.gd (1195 lines, 73 funcs)

Sections: 91 what is for sale; 213 building helpers; 351 the doorway at Civic Mall; 374 the atrium; 656 coming and going; 687 today's quests; 864 every frame; 990 screen; 1165 save

Functions: `_init`:79, `live`:82, `today`:85, `day_num`:88, `plush_today`:93, `plush_count`:96, `deal`:103, `home_price`:108, `pet_price`:113, `pet_name`:118, `deal_text`:121, `home_sig`:127, `spend`:130, `buy_plush`:141, `buy_home`:160, `buy_pet`:169, `buy_snack`:188, `after_buy`:207, `m`:215, `bx`:232, `cyl`:243, `ball`:256, `solid`:270, `quad`:280, `tex_mat`:291, `label3`:298, `shadow`:311, `plush_toy`:338, `build_door`:353, `build`:376, `entrance`:428, `planter`:439, `bench`:450, `centre`:460, `person`:479, `keeper`:493, `shop_front`:499, `giftbox`:516, `bites`:533, `paws`:548, `home_model`:574, `nest`:610, `info`:624, `home_items`:638, `inside`:658, `go`:664, `leave`:680, `roll`:689, `steps_for`:698, `fmt`:747, `left_today`:754, `start_next`:761, `drop_quest`:775, `target`:781, `guide`:789, `tap`:795, `complete`:823, `finish`:835, `tick`:866, `enter`:902, `near_shop`:914, `quest_tick`:922, `pose`:975, `build_ui`:992, `big`:1028, `clear_card`:1038, `head`:1045, `card`:1051, `shop_card`:1082, `place_ring`:1127, `hide_ring`:1161, `save_state`:1167, `load_state`:1178

### game/my_world.gd (1313 lines, 50 funcs)

Sections: 76 reading the text; 235 save; 250 going there; 277 building; 616 the copy of you; 856 what you do at each place; 1193 screen

Functions: `_init`:72, `today`:174, `level`:177, `recount`:182, `add_entry`:192, `dry`:232, `save_state`:236, `load_state`:240, `spawn_pos`:251, `at`:254, `go`:260, `signature`:297, `build`:300, `tag`:342, `bounds`:354, `fit`:369, `plant`:385, `to_home`:392, `front`:396, `parking`:401, `house`:409, `lot`:487, `put`:543, `tree`:554, `park`:568, `extras`:585, `spawn_me`:638, `hour`:673, `now_item`:676, `ring_route`:686, `plan`:700, `tick`:731, `make_station`:857, `chair`:974, `cup`:980, `puffs`:993, `steam`:1019, `rain`:1022, `limb`:1025, `arm`:1032, `stop_act`:1042, `do_act`:1060, `build_ui`:1194, `go_out`:1259, `open_panel`:1264, `typing`:1274, `close_panel`:1277, `example`:1286, `submit`:1290, `reset`:1304

### game/natural_player_trial.gd (285 lines, 0 funcs)

Functions: 

### game/outbreak.gd (526 lines, 25 funcs)

Functions: `_init`:42, `build_post`:47, `refresh_post`:57, `prompt`:61, `owns`:73, `interact`:76, `spot`:87, `figure`:100, `block_figure`:184, `mist`:197, `start`:214, `build_hud`:270, `order_text`:328, `update_hud`:334, `tick`:347, `tick_zombies`:377, `die`:415, `rescue`:426, `press_valve`:437, `seal`:461, `timeout`:483, `abort`:490, `cleanup`:498, `save_state`:519, `load_state`:523

### game/paris.gd (1182 lines, 60 funcs)

Sections: 103 helpers; 191 portals; 280 the district; 992 play

Functions: `_init`:83, `in_area`:104, `poly_area`:107, `to_poly`:114, `mm_boxes`:122, `seg_xf`:139, `beam_xf`:146, `finish`:155, `load_data`:181, `make_portal`:192, `label`:267, `ensure_built`:281, `build_ground`:317, `build_river`:327, `build_water`:370, `build_parks`:392, `build_roads`:419, `facade_details`:455, `dormers`:482, `prism`:493, `cap`:510, `build_buildings`:518, `in_building`:576, `build_trees`:593, `build_lamps`:679, `build_landmark`:727, `lm_radius`:740, `hw`:743, `build_tower`:746, `build_cafe`:800, `clue_world`:818, `build_mystery`:822, `update_clues`:843, `clue_text`:847, `found_clue`:850, `clue_count`:865, `submit_case`:872, `facing`:894, `panel`:898, `build_crossing`:910, `build_times`:939, `build_prang`:956, `build_statue`:980, `near`:993, `in_paris`:996, `lm_pos`:1000, `prompt`:1004, `busy`:1022, `interact`:1025, `move_player`:1048, `enter`:1056, `go_home`:1079, `order`:1086, `done_count`:1090, `roll_day`:1097, `pay`:1108, `award`:1121, `tick`:1134, `save_state`:1157, `load_state`:1170

### game/promo.gd (346 lines, 15 funcs)

Functions: `_init`:16, `_ready`:19, `_process`:24, `frames`:38, `smooth`:42, `mark`:45, `move`:48, `visitor`:59, `newest_only`:66, `me_say`:73, `say`:77, `emote`:86, `clear_cast`:93, `put_player`:102, `run`:109

### game/range_inside.gd (775 lines, 38 funcs)

Sections: 99 building helpers; 211 the doorway beside the Police Station; 235 the hall; 363 targets; 455 coming and going; 488 a run; 619 every frame; 686 screen; 761 save

Functions: `_init`:84, `live`:87, `today`:90, `day_num`:93, `gold_today`:96, `m`:101, `bx`:118, `cyl`:129, `solid`:142, `quad`:153, `tex_mat`:164, `label3`:171, `shadow`:184, `build_door`:213, `build`:237, `course`:285, `lobby`:320, `board_text`:353, `make_target`:365, `pick`:386, `spawn_targets`:397, `add_target`:418, `clear_targets`:424, `move_targets`:431, `inside`:457, `go`:463, `leave`:479, `start_run`:490, `fire`:519, `shoot_ray`:534, `hit_target`:559, `medal`:569, `end_run`:574, `tick`:621, `build_ui`:688, `show_card`:732, `save_state`:763, `load_state`:770

### game/road_barrier.gd (314 lines, 18 funcs)

Sections: 167 finding the road; 260 safety net; 288 checks

Functions: `_init`:25, `in_zone`:28, `_inside`:36, `on_road`:40, `_in_gap`:46, `_solid_cell`:52, `build`:63, `_emit`:117, `_visuals`:127, `nearest_road`:168, `road_dist`:186, `cp_car`:190, `_free_road_spot`:196, `call_car_spot`:208, `kerb_spot`:215, `rescue`:261, `tick`:270, `smoke`:289

### game/stream_boss.gd (256 lines, 15 funcs)

Functions: `_init`:30, `_ready`:34, `build_banner`:39, `mk_label`:53, `place_banner`:62, `fmt`:70, `safe_now`:74, `world`:78, `resume_walk`:81, `abort`:87, `_physics_process`:98, `begin`:161, `show_hud`:171, `danger_dir`:183, `fight_tick`:206

### game/sun_dome.gd (183 lines, 8 funcs)

Functions: `_init`:19, `pt`:25, `rib`:28, `multimesh`:39, `spin`:52, `part`:57, `build`:60, `build_core`:148

### game/tracker.gd (233 lines, 8 funcs)

Functions: `_init`:23, `build`:27, `place`:93, `set_open`:97, `collect`:102, `pick_default`:142, `rebuild_rows`:153, `tick`:189

### game/ultimate.gd (1179 lines, 53 funcs)

Sections: 201 Raid Island; 502 appearing; 577 every frame; 634 the shared health bar (server); 901 fighting back; 989 online; 1004 save; 1023 the screen

Functions: `_init`:144, `today`:147, `centre`:150, `helper`:153, `near_dome`:161, `players_here`:165, `power`:176, `pmax`:180, `lvl_mult`:183, `left_text`:193, `spawn_pos`:202, `at_raid`:205, `go_raid`:211, `lava_mat`:224, `flat_disc`:233, `build_island`:248, `in_lava`:349, `music_add`:357, `music_score`:365, `music_step`:391, `music_tick`:450, `music_stop`:473, `red_sky`:480, `four_done`:489, `send`:497, `summon`:503, `build_node`:524, `free_node`:565, `tick`:578, `net_tick`:635, `_on_hit`:668, `reward`:694, `_on_top`:714, `top_pay`:733, `engage`:742, `fight_tick`:765, `start_attack`:824, `resolve`:862, `retreat`:887, `rl`:902, `fire`:905, `blast`:920, `hit`:934, `win`:951, `party_tick`:978, `net`:990, `save_state`:1005, `load_state`:1014, `bar`:1024, `build_hud`:1027, `simple`:1086, `hud_hide`:1103, `hud`:1108

### game/v72_check.gd (889 lines, 7 funcs)

Functions: `_init`:5, `ground_y`:8, `probe`:14, `run`:34, `frames`:69, `shots`:74, `checks`:277

### game/weather.gd (129 lines, 7 funcs)

Functions: `_init`:23, `_ready`:26, `_hash01`:36, `target`:39, `_build_drops`:58, `under_roof`:88, `_physics_process`:101

### game/world_biosphere.gd (4427 lines, 187 funcs)

Sections: 2996 0.55.0: three new continents, stable appended animal and quest IDs.; 3318 0.55.1: continuous floor transitions, protected paths and rescue.; 3999 0.55.11: open reserve layout shared by all seven domes. No pens: every species roams a big open habitat

Functions: `_init`:139, `reset_state`:143, `load_state`:146, `save_state`:155, `changed`:158, `dome_c`:162, `local_point`:166, `inside`:172, `dome_at`:184, `material`:191, `shape`:197, `box`:219, `ball`:222, `beam`:225, `text`:241, `flush`:254, `disc`:273, `entrance_ramp`:285, `build`:297, `round_rail_mesh`:402, `hex_roof`:422, `shell`:465, `sign_frame`:593, `hub_doors`:602, `gate`:633, `nature`:657, `tree`:678, `tree_parts`:684, `landscape`:698, `walkway`:763, `habitats`:766, `recolor`:867, `spawn_animal`:876, `quest_markers`:921, `quest_point`:947, `now`:970, `today`:973, `day_number`:976, `feeding`:979, `rare_event`:986, `baby_dome`:993, `rank_index`:996, `rank_name`:1003, `reward`:1006, `achieve`:1013, `species_mask`:1019, `page_ready`:1026, `finish_passport`:1033, `claim_page`:1039, `spot`:1048, `start_quest`:1055, `quest_step`:1062, `coop_near`:1065, `advance_quest`:1074, `prompt`:1100, `dusk`:1111, `interact`:1114, `keeper`:1159, `keeper_here`:1168, `auto_keeper`:1172, `finish_keeper`:1176, `photo_target`:1210, `photo_capture`:1234, `tick`:1249, `tick_impl`:1261, `animate_animal`:1422, `reset_stick`:1494, `close_panel`:1501, `open_panel`:1507, `ui_label`:1532, `ui_button`:1540, `select_page`:1545, `forget_buttons`:1549, `refresh_panel`:1556, `smoke`:1610, `drive_body`:1941, `dome_shots`:1947, `screenshots`:1985, `backdrop`:2077, `walk_route`:2106, `rich_landscape`:2138, `planting_clear`:2197, `rain_ring`:2229, `gallery_points`:2256, `gallery_clear`:2267, `sky_gallery`:2288, `route_clear`:2313, `park_lamp`:2327, `rail`:2342, `build_corner_rails`:2346, `build_dome_loop`:2375, `quest_guide`:2413, `visitor_y`:2432, `add_visitor`:2441, `build_visitors`:2459, `tick_visitors`:2478, `door_point`:2529, `dome_signpost`:2532, `outside_signposts`:2563, `inside_signpost`:2576, `door_markers`:2585, `colonnade`:2603, `garden_ring`:2636, `glass_edge`:2668, `waterfall`:2676, `soft_mist`:2700, `ground_route`:2729, `ground_trails`:2744, `africa_lookout`:2756, `asia_route`:2777, `asia_rainwalk`:2786, `antarctic_route`:2816, `antarctic_spiral`:2825, `tree_fort`:2841, `floe_approach`:2851, `habitat_layers`:2870, `upper_animal`:2924, `high_habitat`:2961, `x_layer`:2980, `z_layer`:2984, `tall_tree`:2987, `phase2_pen`:2997, `phase2_route`:3001, `phase2_quest_point`:3012, `phase2_interact`:3033, `phase2_action`:3058, `phase2_landscape`:3071, `phase2_layers`:3170, `phase2_walkway`:3181, `sweep_join`:3188, `build_sweeps`:3216, `refined_coat`:3251, `profile_report`:3270, `profile_node_count`:3284, `profile_node`:3290, `rim_bevel`:3319, `collision_wall`:3351, `flush_guard_batches`:3361, `detail_index`:3377, `register_walk`:3383, `register_deck`:3390, `project_segment`:3399, `surface_distance`:3404, `finish_guards`:3418, `inside_pen`:3458, `open_path_point`:3465, `safety_net`:3484, `can_fly`:3509, `record_scenery`:3513, `scenery_aabb`:3522, `clear_scenery_bounds`:3530, `resolve_scenery`:3578, `register_habitats`:3635, `unload_detail`:3664, `load_dome`:3697, `activate_dome`:3742, `capture_exterior`:3762, `campus_surface`:3770, `build_open_paths`:3774, `build_garden_edges`:3801, `foliage_mesh`:3846, `small_foliage_texture`:3874, `apply_dome_quality`:3890, `restore_dome_quality`:3903, `profile_audio`:3911, `assign_feeding_slots`:3921, `feeding_target`:3932, `visitor_stage_route`:3947, `path_floor`:3962, `flush_walk_meshes`:3970, `reserve`:4043, `reserve_zone`:4046, `path_arms`:4052, `africa_path_nodes`:4055, `africa_blob`:4061, `africa_ramp_y`:4072, `reserve_station`:4075, `reserve_tree`:4079, `reserve_build`:4088, `path_clear`:4183, `reserve_zone_props`:4189, `africa_zone_props`:4207, `reserve_wow`:4232, `africa_path_segs`:4285, `africa_path_dist`:4294, `reserve_detail`:4304, `africa_shots`:4390

### game/worlds.gd (952 lines, 45 funcs)

Sections: 651 v0.72: calls for help and the boss channel

Functions: `relic_count`:133, `sky_open`:140, `in_sky`:143, `sky_portal_pos`:146, `build_sky`:149, `enter_sky`:236, `sky_prompt`:247, `sky_interact`:259, `_init`:282, `_set_dry`:289, `build_hub`:294, `current`:494, `player_in_world`:503, `role_near`:508, `role_prompt`:521, `set_role`:529, `near_hub`:539, `ask_role`:548, `pick_build`:562, `pick_choose`:605, `pick_cancel`:615, `gate_tick`:620, `players_in`:652, `net_msg`:664, `banner_build`:701, `banner_go`:727, `banner_dismiss`:732, `banner_world`:736, `banner_tick`:748, `join_call`:774, `cast_pose`:791, `live_line`:796, `prompt`:804, `interact`:816, `boss_on`:838, `busy`:847, `enter`:853, `go_home`:858, `go_portal`:868, `tick`:877, `sealed_count`:895, `check_seal_bonus`:902, `save_state`:913, `load_state`:925, `summary`:941

## Finding things fast

- Jobs/careers (taxi, paramedic, police, firefighter): `_career_*`, `_cs_*` cut scenes, `_cj_*`.
- Checkpoints and fast travel: `CHECKPOINTS`, `_build_checkpoints`, `_checkpoint_spawn`, `_travel_*`.
- Roads: `road_rects`, `_note_road`, `_on_road`; car layer fence `HUB_CAR_LAYER`, `_car_barrier`.
- Driving physics: `_physics_process`, `_eff_accel`, `_eff_max`, `car_speed`.
- Biosphere (current): `game/world_biosphere.gd` (build, shell, quests, visitors). Old Biosphere: `_bio_*` in main.gd.

