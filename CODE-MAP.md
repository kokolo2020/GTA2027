# CODE MAP (generated: do not edit by hand)

Regenerate with `python3 scripts/make-code-map.py` after every release. It is also the quickest way to find code:
`sed -n 'START,ENDp' game/main.gd` on a line range below, or `grep -n 'func _career_' game/main.gd`.

## How the code is organised

- `game/main.gd` (35684 lines, 1269 functions): one big script holding the whole city. GDScript has no partial classes, so it is indexed rather than split: sections and name prefixes below.
- `game/world_biosphere.gd`: the World Biosphere (self-contained module, talks to main through `g`). The model for new modules.
- `game/hub_jokes.gd`, `game/natural_player_trial.gd`: small helper scripts.
- `scripts/`: publisher and tools. `docs/world-biosphere/0.55.2/*.py`: preview, verify (smoke), profile, export.
- Rule for new work: put a new system in its own file (like world_biosphere.gd) instead of growing main.gd.

## Sections of main.gd (labelled in the source)

| Lines | Section | Funcs |
|---|---|---|
| 1-653 | Core: constants, setup, input, driving, save/load, HUD (unlabelled) | 4 |
| 654-726 | v0.34.6: futuristic towers for the old city | 1 |
| 727-805 | v0.34.4: "100 years from now" skins for walls, roofs and pavements | 5 |
| 806-866 | v0.34.4: futuristic road surface | 2 |
| 867-2075 | v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt) | 57 |
| 2076-2567 | Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars. | 20 |
| 2568-2740 | v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop) | 11 |
| 2741-3259 | public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield | 26 |
| 3260-3314 | v0.12.0: player level (derived from progress, so old saves convert automatically) | 6 |
| 3315-3417 | v0.11.0: online police vs thief | 4 |
| 3418-4366 | v0.10.0: chase mode (offline) | 38 |
| 4367-5053 | v0.14.0: Blender-made people (player, pedestrians, online players on foot) | 23 |
| 5054-5172 | v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu) | 7 |
| 5173-5210 | v0.30.1: nothing to collect stands in a road | 4 |
| 5211-5350 | v0.30.1: quests are offered when you get near them; you choose to take them | 7 |
| 5351-5718 | v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets) | 13 |
| 5719-6218 | v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos | 31 |
| 6219-6469 | v0.33.5: track a player (the arrow follows them around the city) | 9 |
| 6470-6965 | v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz | 25 |
| 6966-7259 | Party Quiz: everyone in the quiz zone gets the same question at the same time | 11 |
| 7260-8935 | v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online) | 43 |
| 8936-11727 | v0.5.0: original synthesized radio and ambient pedestrians | 44 |
| 11728-12376 | v0.16.0: Skyline District (big downtown), traffic with signals, busier streets | 22 |
| 12377-12480 | old city and Bay details | 1 |
| 12481-12890 | traffic | 10 |
| 12891-13258 | v0.17.0: minimap, full map and camera views (Far / Close / In-car) | 14 |
| 13259-13539 | camera views | 10 |
| 13540-13787 | v0.17.0: level-up celebration | 8 |
| 13788-13909 | v0.18.0: walk-in stadium | 5 |
| 13910-14071 | v0.18.0: guidance arrows and checkpoints | 6 |
| 14072-14257 | checkpoints | 9 |
| 14258-14536 | v0.18.0: Harbor Dome social hub | 2 |
| 14537-14587 | v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents) | 3 |
| 14588-14911 | v0.56.5: one grand Christmas tree and luxury furniture | 16 |
| 14912-15067 | v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside | 1 |
| 15068-15316 | v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome | 8 |
| 15317-15531 | people: sitting pose, bots, bubbles, emotes | 6 |
| 15532-15650 | seats | 6 |
| 15651-15807 | game panel | 7 |
| 15808-15928 | tic-tac-toe | 7 |
| 15929-15980 | rock paper scissors | 4 |
| 15981-16063 | online table messages | 2 |
| 16064-16139 | comedy show | 4 |
| 16140-17039 | quick chat and emotes | 26 |
| 17040-17205 | v0.18.1: main chat feed and "looking for players" invites | 10 |
| 17206-17447 | v0.18.2: nickname and HUD relayout | 12 |
| 17448-17735 | v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park) | 11 |
| 17736-17845 | v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes) | 4 |
| 17846-18173 | circuit geometry | 12 |
| 18174-18271 | race car rental | 5 |
| 18272-18286 | speed effects | 2 |
| 18287-18337 | track helpers | 5 |
| 18338-18574 | events | 11 |
| 18575-18627 | boosters and spikes | 4 |
| 18628-18685 | online races | 2 |
| 18686-19041 | raceway panel, HUD, board | 10 |
| 19042-19249 | v0.22.0: Call Car | 6 |
| 19250-19723 | v0.23: RUN toggle and fast travel between districts | 26 |
| 19724-19797 | v0.24: "Scan to play" QR code (opens the browser version and turns Online on) | 4 |
| 19798-20234 | v0.24: starter crate (new players) / welcome-back crate (one time for existing saves) | 12 |
| 20235-20726 | v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once) | 15 |
| 20727-20877 | v0.24.1: Quests list (nearby quick quests, pick any one) | 8 |
| 20878-20912 | v0.24.1: your own name tag above your head (or above your car) | 2 |
| 20913-21227 | v0.33.6: Harbor Food Court (three street stands with crowds, old city) | 14 |
| 21228-21549 | v0.36: Harbor Commons, a modern park in the empty field by Bay Road | 4 |
| 21550-21864 | v0.36: the daily puzzle | 17 |
| 21865-22053 | v0.37 - v0.39: THE BIOSPHERE | 22 |
| 22054-22426 | building blocks | 23 |
| 22427-22928 | building | 16 |
| 22929-23084 | garden planting | 11 |
| 23085-23492 | the four layouts | 4 |
| 23493-23763 | animals | 8 |
| 23764-23901 | animation, spotting and rewards | 6 |
| 23902-24426 | v0.40: STYLE - hair, faces, builds, clothes, accessories and relics | 8 |
| 24427-24580 | your look: apply, save, share | 9 |
| 24581-25008 | stores and the wardrobe | 23 |
| 25009-25476 | HARBOR GALLERIA: the shopping mall | 14 |
| 25477-25628 | featured outfits and the Sky Run | 7 |
| 25629-25725 | v0.41: THE SKY GARDEN | 5 |
| 25726-25863 | building | 5 |
| 25864-26044 | plants | 6 |
| 26045-26164 | interacting | 7 |
| 26165-26408 | the garden screen | 9 |
| 26409-26447 | v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar | 2 |
| 26448-26479 | album | 2 |
| 26480-26531 | season | 6 |
| 26532-26539 | Harbor Night | 1 |
| 26540-26571 | check-in calendar | 1 |
| 26572-26748 | the panel | 8 |
| 26749-26987 | v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard") | 17 |
| 26988-27551 | v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard | 18 |
| 27552-27796 | v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news) | 8 |
| 27797-27975 | v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams) | 4 |
| 27976-28012 | v0.34.5: a parked car drives itself home after 2 minutes | 3 |
| 28013-28109 | v0.34.7: modern bus shelters with live displays, and city buses in traffic | 3 |
| 28110-28401 | v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online) | 15 |
| 28402-28502 | v0.24.1: glowing ring under real players (NPC walkers have none) | 3 |
| 28503-28826 | v0.24.1: FIND ME! (online hide-and-seek with prize money) | 12 |
| 28827-28937 | v0.24.2: road map (for moving people off the road) | 8 |
| 28938-29233 | v0.26: Sunset Beach (east island) and Westside (west of the Civic Center) | 7 |
| 29234-29428 | v0.27: one connected city, Harbor Loop sky train, day and night | 6 |
| 29429-30096 | Harbor Loop sky train | 27 |
| 30097-30470 | Day and night | 11 |
| 30471-31108 | v0.27 smoke test and screenshots | 2 |
| 31109-31525 | v0.27: Harbor International Airport (north of the city) | 10 |
| 31526-32039 | v0.44: people who walk around (Galleria, Biosphere, plazas) | 15 |
| 32040-32200 | v0.44: directions (signposts at junctions, Directions menu) | 4 |
| 32201-32297 | the Directions panel and chip | 7 |
| 32298-32839 | v0.44: Grand Central | 16 |
| 32840-33131 | v0.44: filling the empty land | 8 |
| 33132-33166 | v0.45: hover car underglow | 1 |
| 33167-33331 | v0.46: what is inside the Grand Central shops | 1 |
| 33332-33363 | v0.47: street stalls downtown | 2 |
| 33364-33462 | v0.48: places that open as you level up | 6 |
| 33463-33507 | v0.50: city careers | 5 |
| 33508-33558 | v0.52: careers as clear job loops | 3 |
| 33559-33566 | taxi | 1 |
| 33567-33570 | paramedic | 0 |
| 33571-33575 | police | 1 |
| 33576-33581 | firefighter | 1 |
| 33582-33591 | the step bar | 2 |
| 33592-33618 | cut scenes | 1 |
| 33619-33623 | siren | 0 |
| 33624-33635 | the Careers panel | 3 |
| 33636-34059 | v0.50: homes | 17 |
| 34060-34395 | decorating | 7 |
| 34396-34530 | v0.51: home layout (living room, bedroom, bathroom) | 6 |
| 34531-34964 | v0.51: Chapters (a guided story across the whole map) | 16 |
| 34965-35003 | v0.51.1: join and leave messages | 3 |
| 35004-35268 | v0.51.2: Photo mode (clean screenshots) | 9 |
| 35269-35567 | v0.51.3: stream joiners | 9 |
| 35568-35684 | v0.52.1: streamer mode shows only what the stream needs | 4 |

## Function families (name prefixes with 6+ functions)

The prefix usually names the system. Span = first to last function line (families can be interleaved with others).

| Prefix | What | Funcs | Lines (first-last) |
|---|---|---|---|
| `_future_*` | neon / futuristic look | 7 | 658-5707 |
| `_nearest_*` |  | 9 | 1309-17481 |
| `_car_*` |  | 7 | 1474-33135 |
| `_online_*` | Supabase realtime multiplayer | 23 | 2077-17101 |
| `_shop_*` | Marina Heights shops | 9 | 2698-16727 |
| `_bus_*` | Airport Line and city buses | 14 | 2742-28087 |
| `_level_*` | player levels | 7 | 3271-13653 |
| `_chase_*` | police chase mode | 11 | 3419-3666 |
| `_quest_*` | quests | 8 | 5257-20849 |
| `_sky_*` | Harbor Loop sky train, sky look | 32 | 5597-30075 |
| `_crew_*` | crews | 6 | 5786-6124 |
| `_style_*` | hair, clothes, wardrobe | 18 | 5842-24997 |
| `_social_*` | friends, invites | 8 | 5890-6348 |
| `_soc_*` | social extras | 8 | 5929-6222 |
| `_c4_*` | Connect Four | 9 | 6563-6679 |
| `_rx_*` | Reaction Duel | 6 | 6706-6781 |
| `_quiz_*` | party quiz | 9 | 7029-7226 |
| `_ach_*` | achievements | 8 | 7447-24992 |
| `_radio_*` | radio and ambience | 8 | 8940-9104 |
| `_smoke_*` | smoke tests | 47 | 9352-35631 |
| `_shot_*` | screenshot modes | 8 | 11710-35103 |
| `_hub_*` | Harbor Dome hub | 12 | 14316-17712 |
| `_lux_*` |  | 12 | 14731-14860 |
| `_ttt_*` | tic-tac-toe | 7 | 15811-15902 |
| `_chat_*` |  | 10 | 16279-16654 |
| `_sg_*` | Sky Garden | 28 | 16990-26278 |
| `_rw_*` | Raceway | 30 | 17861-18789 |
| `_crate_*` | starter crate | 8 | 19818-20139 |
| `_quick_*` | quick quests | 11 | 20276-20585 |
| `_fc_*` | food court and shared 3D part helpers | 13 | 20930-24533 |
| `_pz_*` | daily puzzle | 10 | 21573-21741 |
| `_bio_*` | OLD Biosphere (hex hub; the live one is world_biosphere.gd) | 79 | 21927-25444 |
| `_ga_*` | Galleria mall | 13 | 25045-25556 |
| `_season_*` | season pass | 6 | 26481-26513 |
| `_lb_*` | leaderboard | 12 | 26857-26941 |
| `_ds_*` | digital signs | 6 | 27584-27746 |
| `_treasure_*` | treasure hunt | 10 | 28128-28387 |
| `_fm_*` | Find Me | 11 | 28524-28697 |
| `_ap_*` | Harbor Airport | 7 | 31319-31439 |
| `_nav_*` | walker nav grids | 9 | 31540-31786 |
| `_dir_*` | Directions panel | 7 | 32075-32271 |
| `_gc_*` | Grand Central | 9 | 32327-33168 |
| `_career_*` | careers and jobs (taxi, medic, police, fire) | 12 | 33488-35485 |
| `_home_*` | homes | 21 | 33676-34475 |
| `_ch_*` | chapters | 6 | 34594-34641 |

## Landmarks: entry points and builders (the core lives here, spread across sections)

Entry points: `_ready`:308, `_apply_car`:1435, `_collider`:1693, `_level`:3289, `_input`:7787, `_physics_process`:7929, `_refresh_hud`:8312, `_toggle_menu`:8498, `_show_toast`:8613, `_save_progress`:8617, `_load_progress`:8718, `_process`:9117, `_blocked_at`:10323, `_blocker`:10338, `_apply_view`:13327, `_place_lock_of`:33377

World builders (`_build_*`): `_build_world`:1111, `_build_collectibles`:1248, `_build_bay`:1550, `_build_north`:1820, `_build_nm_blocks`:1937, `_build_north_landscape`:2022, `_build_landscape`:2059, `_build_bus`:2748, `_build_marina`:2895, `_build_hat`:3007, `_build_ridge`:3854, `_build_panels`:4128, `_build_player`:4288, `_build_car`:4326, `_build_hud`:4814, `_build_quest_offer`:5227, `_build_future`:5392, `_build_neon`:5406, `_build_holograms`:5512, `_build_sky_traffic`:5579, `_build_social`:6143, `_build_dance_floor`:6322, `_build_arcade`:6512, `_build_arcade_panel`:6861, `_build_quiz`:7083, `_build_ach`:7582, `_build_peds`:9168, `_build_downtown`:12110, `_build_park`:12333, `_build_plaza`:12362, `_build_city_detail`:12378, `_build_traffic`:12482, `_build_minimap`:13045, `_build_view_controls`:13260, `_build_level_fx`:13551, `_build_stadium_walls`:13804, `_build_guidance`:13969, `_build_checkpoints`:14073, `_build_hub`:14320, `_build_hub_bots`:15343, `_build_game_panel`:15652, `_build_chat`:16162, `_build_feed`:17049, `_build_nick_panel`:17245, `_build_civic`:17547, `_build_raceway`:17947, `_build_rw_parking`:17981, `_build_rw_pits`:18026, `_build_rw_track`:18063, `_build_rw_trackside`:18104, `_build_raceway_ui`:18687, `_build_travel`:19312, `_build_qr`:19731, `_build_crate_ui`:19851, `_build_quick_props`:20387, `_build_quest_list`:20736, `_build_food_court`:21053, `_build_commons`:21286, `_build_puzzle_panel`:21710, `_build_biosphere`:22428, `_build_biosphere_legacy`:22432, `_build_style_panel`:24660, `_build_galleria`:25084, `_build_ga_fun`:25511, `_build_sky_garden`:25747, `_build_sg_panel`:26166, `_build_hp_panel`:26573, `_build_lb`:26799, `_build_market`:27013, `_build_gear`:27102, `_build_pet`:27176, `_build_market_panel`:27377, `_build_display`:27617, `_build_streamer`:27814, `_build_treasure_props`:28211, `_build_treasure`:28255, `_build_expansion`:29048, `_build_connect`:29275, `_build_skytrain`:29614, `_build_airport`:31143, `_build_signposts`:32098, `_build_dir_panel`:32202, `_build_grand_central`:32560, `_build_gc_towers`:32728, `_build_fill`:32909, `_build_gardens`:32977, `_build_fan_plaza`:33087, `_build_street_stalls`:33336, `_build_place_signs`:33394, `_build_career_panel`:33625, `_build_homes`:33691, `_build_home_panels`:34061, `_build_chapters_ui`:34733


## Smoke tests in main.gd

- `_smoke_test` line 9352
- `_smoke_chase` line 10005
- `_smoke_orole` line 10038
- `_smoke_levels` line 10067
- `_smoke_bus` line 10108
- `_smoke_chase_extras` line 10193
- `_smoke_marina` line 10221
- `_smoke_radio_peds` line 10363
- `_smoke_typed_chat` line 10433
- `_smoke_chat_touch` line 10452
- `_smoke_cafe` line 10473
- `_smoke_boutique` line 10499
- `_smoke_models` line 10527
- `_smoke_garage_ridge` line 10551
- `_smoke_downtown` line 12733
- `_smoke_views` line 13477
- `_smoke_level_fx` line 13754
- `_smoke_stadium_eye` line 13841
- `_smoke_guidance_checkpoints` line 14182
- `_smoke_hub` line 16480
- `_smoke_nick` line 17367
- `_smoke_sites_reachable` line 17417
- `_smoke_raceway` line 18823
- `_smoke_follow_call` line 19144
- `_smoke_travel` line 19598
- `_smoke_qr` line 19791
- `_smoke_crate` line 20091
- `_smoke_quick` line 20618
- `_smoke_quests` line 20852
- `_smoke_chat` line 21782
- `_smoke_feet` line 21820
- `_smoke_commons` line 21841
- `_smoke_biosphere` line 23898
- `_smoke_style` line 24167
- `_smoke_car_barriers` line 26284
- `_smoke_sky_garden` line 26325
- `_smoke_pass` line 26686
- `_smoke_treasure` line 28460
- `_smoke_findme` line 28753
- `_smoke_v27` line 30472
- `_smoke_airport` line 31482
- `_smoke_strollers` line 31924
- `_smoke_careers_homes` line 34186
- `_smoke_chapters` line 34819
- `_smoke_photo` line 35175
- `_smoke_stream_join` line 35402
- `_smoke_streamer_clean` line 35631

## Other scripts

### game/autoplay.gd (498 lines, 26 funcs)

Functions: `_init`:44, `_ready`:47, `goto`:57, `steer`:64, `watchdog`:85, `ready_to_play`:103, `_physics_process`:106, `clear_screen`:173, `force_travel`:186, `start_dome_route`:204, `walk_route_tick`:218, `on_enter`:230, `dome_quest_tick`:246, `prepare_station`:269, `station_tick`:279, `wait_tick`:298, `ride_tick`:312, `arrive_city`:328, `road_edge_dist`:350, `sidewalk_ok`:363, `path_clear`:371, `note_trail`:399, `novelty`:405, `pick_wander`:412, `city_tick`:453, `shot_tick`:489

### game/boss_models.gd (413 lines, 22 funcs)

Sections: 122 Blender-made versions; 196 the dragon (Paris): red scales, big wings, a tail, fire in its mouth; 239 the neon serpent (Tokyo): a coiled body, a raised cobra head with a glowing hood; 270 the rock giant (New York): grey stone, glowing gold cracks, mossy shoulders, crystal crown; 309 the river kraken (Bangkok): a big teal dome head, glowing eyes and waving tentacles; 340 THE WORLD EATER (the Ultimate boss): a dark crystal core with a giant eye, spinning rings, a crown of spikes,

Functions: `_init`:12, `mat`:15, `glow`:18, `part`:21, `ball`:26, `cone`:29, `box`:32, `pivot`:35, `anim`:42, `animate`:47, `glb`:75, `has_glb`:91, `build`:94, `dragon_glb`:123, `serpent_glb`:144, `golem_glb`:157, `kraken_glb`:168, `dragon`:197, `serpent`:240, `golem`:271, `kraken`:310, `ultimate`:342

### game/cafe.gd (618 lines, 28 funcs)

Sections: 281 the lounge: a big partitioned hang-out area with booth bays (white, porthole screens, glowing strips); 406 interaction; 484 ordering

Functions: `_init`:40, `rng_f`:44, `lp`:48, `prop`:51, `solid`:62, `glass`:71, `tangent_box`:80, `build_cafe`:85, `build_lounge`:282, `in_lounge`:376, `counter_spot`:379, `holding_cup`:383, `build_cup`:387, `tint_cup`:395, `near`:407, `button_text`:412, `hour_number`:415, `special_index`:418, `price_of`:421, `speed_mult`:425, `_process`:428, `build_panel`:485, `open`:509, `close`:515, `refresh`:519, `player_name`:559, `pick`:563, `finish_order`:583

### game/careers.gd (1231 lines, 64 funcs)

Functions: `_init`:7, `_career_rank`:10, `_career_rank_name`:17, `_career_mult`:20, `_career_spots`:23, `_career_pick`:51, `_career_block_reason`:62, `_career_start`:75, `_career_lights`:94, `_career_lights_off`:109, `_career_end`:118, `_career_clear_job`:134, `_cid`:147, `_career_place_name`:150, `_career_tag`:162, `_career_person`:179, `_cj_pp`:206, `_cj_anim`:209, `_cj_pose`:215, `_cj_pose_tick`:240, `_cj_hands_up`:245, `_cj_face`:248, `_career_fire`:254, `_career_next`:318, `_career_target`:356, `_career_pay`:366, `_career_rank_line`:374, `_career_job_done`:380, `_career_job_failed`:399, `_career_tick`:407, `_taxi_meter`:469, `_taxi_tip`:489, `_cs_taxi_pickup`:495, `_taxi_seat`:528, `_cs_taxi_dropoff`:540, `_stretcher`:584, `_cs_medic_load`:596, `_cs_medic_unload`:635, `_cs_police_radio`:666, `_career_chase_over`:679, `_fire_aimed`:722, `_fire_hose_tick`:732, `_cs_fire_out`:789, `_career_bar_build`:818, `_career_steps_bbcode`:848, `_career_bar_text`:862, `_career_bar_tick`:891, `_career_hud`:908, `_cs_play`:915, `_cs_tick`:929, `_cs_skip`:946, `_cs_finish`:952, `_cs_side_cam`:968, `_cs_cam`:987, `_cs_ui`:1001, `_cs_caption`:1052, `_cs_mirror`:1071, `_siren_sound`:1118, `_siren`:1140, `_build_career_panel`:1153, `_open_careers`:1192, `_career_ach_line`:1210, `_career_close`:1225, `_career_end_close`:1229

### game/cure.gd (2615 lines, 104 funcs)

Sections: 311 the infected that roam the city; 589 the cure gun; 1138 v0.76: victory; 1283 boss music: an original loop, made in code a little each frame so nothing stutters; 1408 every frame; 1566 the boss; 2329 quest tracker rows; 2596 save

Functions: `_init`:190, `today`:195, `roll_day`:198, `boss`:207, `bhp`:210, `boss_name`:213, `local`:216, `world`:219, `arena`:222, `arena_pos`:294, `players_here`:297, `power`:308, `bases`:312, `open_at`:321, `free_spot`:324, `add_zombie`:336, `populate`:354, `build_lair`:383, `make_sleeper`:484, `creature`:495, `boss_dress`:504, `simple`:543, `despawn`:560, `targets`:586, `fire`:590, `role`:635, `lvl`:649, `dmg_mult`:652, `mhp`:655, `add_charge`:660, `blast`:663, `spell_target`:666, `cure_around`:686, `spell`:697, `freeze_boss`:777, `heal_me`:782, `float_num`:793, `flush_nums`:804, `aim_p`:816, `kill_hit`:822, `cast`:826, `cast_pose`:831, `_cast_body`:919, `heal_fx`:935, `blast_fx`:957, `hit_zombie`:979, `cure`:991, `check_quests`:1030, `beam`:1040, `tone`:1065, `sfx_cast`:1092, `sfx_hit`:1104, `sfx_heal`:1107, `sfx_siren`:1110, `sfx_sting`:1115, `zap`:1119, `roar`:1122, `thunder`:1127, `show_title`:1131, `level_up_now`:1139, `victory`:1150, `firework`:1226, `fanfare`:1257, `party_tick`:1270, `music_begin`:1284, `music_score`:1289, `music_step`:1322, `music_play`:1386, `music_stop`:1399, `thud`:1405, `tick`:1409, `move_zombies`:1479, `damage`:1510, `die`:1518, `tick_trapped`:1527, `rescue`:1544, `prompt`:1567, `owns`:1574, `interact`:1577, `wake`:1580, `call_help`:1600, `send`:1613, `net`:1617, `party_net`:1658, `party_clear`:1692, `boss_start`:1699, `pet_fight`:1812, `role_hit`:1866, `role_pet`:1870, `_pet_bolt`:1888, `_pet_lunge`:1905, `hit_boss`:1913, `haz_tick`:1933, `boss_tick`:1971, `boss_end`:2254, `goto_arena`:2323, `quest_items`:2330, `bar`:2363, `out_label`:2378, `build_hud`:2388, `hud`:2475, `set_sky`:2588, `save_state`:2597, `load_state`:2607

### game/daily.gd (227 lines, 18 funcs)

Functions: `_init`:33, `live`:36, `today`:40, `day_num`:43, `roll`:46, `check_in`:60, `bump`:87, `value`:95, `settle`:98, `tick`:121, `bump_quiet`:139, `summary`:146, `refresh`:159, `open`:163, `close`:169, `build`:173, `save_state`:201, `load_state`:212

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

### game/garden.gd (322 lines, 20 funcs)

Functions: `_init`:20, `_reset`:61, `_ground`:64, `_tint`:74, `_add`:78, `_flush`:82, `_ok`:105, `_dir`:114, `_build`:120, `_block`:154, `_plant`:173, `_round_tree`:186, `_palm`:201, `_banana`:217, `_papaya`:231, `_dragon`:243, `_melon`:255, `_rows`:263, `_grapes`:284, `_extras`:299

### game/garden_quests.gd (431 lines, 22 funcs)

Sections: 113 fruit on the ground; 209 picking and rewards; 375 save

Functions: `_init`:70, `in_garden`:73, `today`:76, `chain_done`:79, `current`:82, `title`:92, `qname`:101, `kinds_found`:106, `spot_in`:116, `clear_picks`:139, `add_pick`:145, `spawn`:175, `pay`:210, `pick`:220, `finish`:244, `fail_speed`:262, `build_hud`:271, `refresh`:304, `tick`:309, `save_state`:376, `load_state`:384, `selftest`:406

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

### game/natural_player_trial.gd (285 lines, 0 funcs)

Functions: 

### game/outbreak.gd (526 lines, 25 funcs)

Functions: `_init`:42, `build_post`:47, `refresh_post`:57, `prompt`:61, `owns`:73, `interact`:76, `spot`:87, `figure`:100, `block_figure`:184, `mist`:197, `start`:214, `build_hud`:270, `order_text`:328, `update_hud`:334, `tick`:347, `tick_zombies`:377, `die`:415, `rescue`:426, `press_valve`:437, `seal`:461, `timeout`:483, `abort`:490, `cleanup`:498, `save_state`:519, `load_state`:523

### game/paris.gd (1182 lines, 60 funcs)

Sections: 103 helpers; 191 portals; 280 the district; 992 play

Functions: `_init`:83, `in_area`:104, `poly_area`:107, `to_poly`:114, `mm_boxes`:122, `seg_xf`:139, `beam_xf`:146, `finish`:155, `load_data`:181, `make_portal`:192, `label`:267, `ensure_built`:281, `build_ground`:317, `build_river`:327, `build_water`:370, `build_parks`:392, `build_roads`:419, `facade_details`:455, `dormers`:482, `prism`:493, `cap`:510, `build_buildings`:518, `in_building`:576, `build_trees`:593, `build_lamps`:679, `build_landmark`:727, `lm_radius`:740, `hw`:743, `build_tower`:746, `build_cafe`:800, `clue_world`:818, `build_mystery`:822, `update_clues`:843, `clue_text`:847, `found_clue`:850, `clue_count`:865, `submit_case`:872, `facing`:894, `panel`:898, `build_crossing`:910, `build_times`:939, `build_prang`:956, `build_statue`:980, `near`:993, `in_paris`:996, `lm_pos`:1000, `prompt`:1004, `busy`:1022, `interact`:1025, `move_player`:1048, `enter`:1056, `go_home`:1079, `order`:1086, `done_count`:1090, `roll_day`:1097, `pay`:1108, `award`:1121, `tick`:1134, `save_state`:1157, `load_state`:1170

### game/promo.gd (346 lines, 15 funcs)

Functions: `_init`:16, `_ready`:19, `_process`:24, `frames`:38, `smooth`:42, `mark`:45, `move`:48, `visitor`:59, `newest_only`:66, `me_say`:73, `say`:77, `emote`:86, `clear_cast`:93, `put_player`:102, `run`:109

### game/road_barrier.gd (314 lines, 18 funcs)

Sections: 167 finding the road; 260 safety net; 288 checks

Functions: `_init`:25, `in_zone`:28, `_inside`:36, `on_road`:40, `_in_gap`:46, `_solid_cell`:52, `build`:63, `_emit`:117, `_visuals`:127, `nearest_road`:168, `road_dist`:186, `cp_car`:190, `_free_road_spot`:196, `call_car_spot`:208, `kerb_spot`:215, `rescue`:261, `tick`:270, `smoke`:289

### game/stream_boss.gd (256 lines, 15 funcs)

Functions: `_init`:30, `_ready`:34, `build_banner`:39, `mk_label`:53, `place_banner`:62, `fmt`:70, `safe_now`:74, `world`:78, `resume_walk`:81, `abort`:87, `_physics_process`:98, `begin`:161, `show_hud`:171, `danger_dir`:183, `fight_tick`:206

### game/sun_dome.gd (183 lines, 8 funcs)

Functions: `_init`:19, `pt`:25, `rib`:28, `multimesh`:39, `spin`:52, `part`:57, `build`:60, `build_core`:148

### game/tracker.gd (233 lines, 8 funcs)

Functions: `_init`:23, `build`:27, `place`:93, `set_open`:97, `collect`:102, `pick_default`:142, `rebuild_rows`:153, `tick`:189

### game/ultimate.gd (673 lines, 32 funcs)

Sections: 126 appearing; 201 every frame; 406 fighting back; 494 online; 523 save; 530 the screen

Functions: `_init`:78, `today`:81, `centre`:84, `helper`:87, `near_dome`:95, `players_here`:99, `power`:110, `four_done`:113, `send`:121, `summon`:127, `build_node`:148, `free_node`:189, `tick`:202, `engage`:245, `fight_tick`:267, `start_attack`:329, `resolve`:367, `retreat`:392, `rl`:407, `fire`:410, `blast`:425, `hit`:438, `win`:451, `party_tick`:483, `net`:495, `save_state`:524, `load_state`:527, `bar`:531, `build_hud`:534, `simple`:584, `hud_hide`:601, `hud`:606

### game/v72_check.gd (839 lines, 7 funcs)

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

