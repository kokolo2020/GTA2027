# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-653  Core (unlabelled)

`_symbol_font`:296, `_ready`:308, `_surf_texture`:596, `_surface_material`:618

## 654-726  v0.34.6: futuristic towers for the old city

`_future_tower`:658

## 727-805  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:734, `_skin_common`:769, `_future_wall`:777, `_future_roof`:791, `_future_pave`:799

## 806-866  v0.34.4: futuristic road surface

`_road_textures`:813, `_future_road`:847

## 867-2075  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:886, `_real_tex`:927, `_real_setup`:935, `_real_kind`:956, `_realify`:962, `_real_glass`:999, `_make_window_textures`:1019, `_material`:1052, `_box`:1077, `_sign`:1099, `_build_world`:1111, `_future_kiosk`:1222, `_build_collectibles`:1248, `_auto_collect_tick`:1281, `_find_count`:1302, `_nearest_find`:1309, `_destination`:1323, `_toggle_activity`:1359, `_collect_find`:1388, `_owned_count`:1403, `_ridge_open`:1410, `_ridge_count`:1414, `_nearest_ridge`:1421, `_apply_car`:1435, `_tune_level`:1465, `_tune_cost`:1468, `_car_stats`:1474, `_buy_tune`:1481, `_open_tune`:1502, `_back_to_garage`:1508, `_refresh_tune`:1512, `_bay_open`:1523, `_area_open`:1526, `_bay_count`:1529, `_nearest_bay`:1536, `_build_bay`:1550, `_check_bay`:1603, `_discover_bay`:1616, `_north_count`:1629, `_north_open`:1636, `_nearest_north`:1639, `_check_north`:1653, `_discover_north`:1666, `_prop`:1679, `_collider`:1693, `_first_mesh`:1703, `_scatter`:1712, `_prop_stretch`:1746, `_north_token`:1755, `_nm_roads`:1782, `_prop_big`:1797, `_nm_near_cross`:1813, `_build_north`:1820, `_build_nm_blocks`:1937, `_build_north_landscape`:2022, `_nm_free`:2049, `_build_landscape`:2059

## 2076-2567  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2077, `_online_toggle`:2091, `_online_autostart`:2117, `_online_connect`:2136, `_online_stop`:2143, `_online_next_ref`:2154, `_online_send`:2158, `_online_join_frame`:2162, `_online_pos_frame`:2165, `_online_tick`:2174, `_online_handle`:2208, `_online_clean_name`:2268, `_online_peer_update`:2277, `_online_make_peer`:2347, `_peer_look`:2388, `_online_tint`:2445, `_paint_mat`:2461, `_online_update_peers`:2473, `_online_clear_peers`:2553, `_online_refresh_button`:2558

## 2568-2740  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2648, `_marina_count`:2651, `_nearest_marina`:2658, `_check_marina`:2672, `_discover_marina`:2685, `_shop_available`:2698, `_nearest_shop`:2701, `_premium_cars`:2709, `_glass`:2716, `_shop_building`:2722, `_shop_pad`:2732

## 2741-3259  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2742, `_bus_last`:2745, `_build_bus`:2748, `_bus_boxes`:2775, `_bus_skin`:2785, `_bus_side`:2798, `_bus_reset`:2801, `_bus_text`:2810, `_bus_tick`:2815, `_bus_near`:2855, `_bus_board`:2866, `_bus_alight`:2881, `_build_marina`:2895, `_set_hat`:3004, `_build_hat`:3007, `_cyl`:3072, `_hat_part`:3081, `_apply_avatar`:3090, `_shop_count`:3102, `_shop_open`:3112, `_shop_step`:3130, `_shop_close`:3136, `_owned_text`:3149, `_refresh_shop`:3152, `_shop_action`:3205, `_journal_flip`:3256

## 3260-3314  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3271, `_xp`:3274, `_level_for`:3281, `_level`:3289, `_level_text`:3292, `_check_level`:3302

## 3315-3417  v0.11.0: online police vs thief

`_orole_ready`:3316, `_orole_start`:3319, `_orole_end`:3346, `_orole_tick`:3355

## 3418-4366  v0.10.0: chase mode (offline)

`_chase_open`:3419, `_chase_clear`:3424, `_chase_make_unit`:3438, `_chase_spawn_point`:3468, `_chase_start`:3477, `_chase_end`:3513, `_chase_steer`:3532, `_chase_roadblock`:3568, `_chase_heli_build`:3613, `_chase_extras`:3639, `_chase_tick`:3666, `_start_trial`:3730, `_cancel_trial`:3757, `_check_trial`:3762, `_finish_trial`:3779, `_trial_count`:3795, `_open_trials`:3802, `_refresh_trials`:3806, `_update_gate`:3818, `_slab`:3836, `_build_ridge`:3854, `_check_ridge`:3922, `_discover`:3935, `_mission_progress`:3949, `_check_missions`:4011, `_open_garage`:4022, `_open_journal`:4027, `_close_sub`:4032, `_bar`:4035, `_refresh_garage`:4039, `_garage_step`:4064, `_garage_action`:4068, `_refresh_journal`:4088, `_visited_shops`:4121, `_build_panels`:4128, `_build_player`:4288, `_build_car`:4326, `_try_model`:4355

## 4367-5053  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4368, `_kshader`:4442, `_ksync`:4448, `_kskin`:4463, `_make_kperson`:4469, `_hat_y`:4533, `_sit_drop`:4536, `_kplay`:4539, `_kpeople_tick`:4549, `_pose_person`:4578, `_pose_limbs`:4595, `_person_lift`:4657, `_snap_crowd_feet`:4670, `_people_life_tick`:4686, `_life_one`:4723, `_cull_person`:4733, `_recolor_car_model`:4741, `_apply_car_model`:4755, `_landmark`:4775, `_label`:4785, `_button`:4792, `_panel`:4804, `_build_hud`:4814

## 5054-5172  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5060, `_menu_tab`:5066, `_watch_tick`:5089, `_watch_count`:5131, `_online_pill_tap`:5138, `_online_pill_tick`:5144, `online_config_ok`:5170

## 5173-5210  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5176, `_offroad`:5182, `_ground_near`:5195, `_collectibles_on_road`:5202

## 5211-5350  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5223, `_build_quest_offer`:5227, `_quest_offer_tick`:5257, `_quest_auto_pick`:5307, `_quest_accept`:5322, `_quest_decline`:5336, `_quest_stop`:5342

## 5351-5718  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5375, `_holo_material`:5384, `_build_future`:5392, `_build_neon`:5406, `_model_profile`:5475, `_model_body_box`:5498, `_build_holograms`:5512, `_holo_tick`:5562, `_build_sky_traffic`:5579, `_sky_hover_car`:5597, `_sky_drone`:5644, `_sky_traffic_tick`:5688, `_future_lights`:5707

## 5719-6218  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5778, `_crew_col`:5786, `_peer_crewmate`:5789, `_set_ring_color`:5792, `_level_color`:5819, `_tier_color`:5832, `_my_ach_tier`:5835, `_style_ring`:5842, `_social_peer_extras`:5890, `_social_tag`:5904, `_my_tag_extra`:5916, `_soc_send`:5929, `_social_msg`:5944, `_social_accept`:5983, `_social_go`:6004, `_soc_friend`:6023, `_soc_invite`:6030, `_soc_goto`:6035, `_soc_high_five`:6043, `_soc_gift`:6063, `_soc_crew_invite`:6080, `_gift_day_check`:6087, `_crew_create`:6093, `_crew_cycle_color`:6103, `_crew_leave`:6108, `_crew_mate_near`:6116, `_crew_board`:6124, `_build_social`:6143, `_social_online`:6205, `_open_social`:6209, `_close_social`:6215

## 6219-6469  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6222, `_track_pos`:6231, `_social_row_button`:6242, `_refresh_social`:6249, `_on_dance_floor`:6311, `_toggle_dance`:6314, `_build_dance_floor`:6322, `_social_tick`:6348, `_photo`:6420

## 6470-6965  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6492, `_game_state`:6500, `_build_arcade`:6512, `_c4_empty`:6563, `_c4_drop_row`:6569, `_c4_winner`:6575, `_c4_bot_move`:6596, `_c4_code`:6625, `_c4_ready`:6631, `_c4_tap`:6634, `_c4_check`:6655, `_c4_tick`:6679, `_rx_ready`:6706, `_rx_start`:6709, `_rx_tap`:6723, `_rx_send_time`:6748, `_rx_resolve`:6755, `_rx_tick`:6781, `_mem_start`:6796, `_mem_tap`:6812, `_mem_finish`:6827, `_mem_tick`:6843, `_mem_board_text`:6850, `_build_arcade_panel`:6861, `_refresh_arcade_panel`:6904

## 6966-7259  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7029, `_quiz_slot`:7032, `_quiz_question`:7042, `_quiz_bot_score`:7071, `_in_quiz`:7080, `_build_quiz`:7083, `_quiz_answer`:7153, `_quiz_msg`:7166, `_quiz_board`:7174, `_quiz_tick`:7184, `_quiz_refresh`:7226

## 7260-8935  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7431, `_sites_found`:7434, `_sites_total`:7437, `_bits`:7440, `_ach_value`:7447, `_ach_tick`:7502, `_ach_check`:7527, `_ach_by_id`:7563, `_ach_msg`:7569, `_build_ach`:7582, `_ach_show`:7613, `_open_ach`:7633, `_close_ach`:7639, `_refresh_ach`:7643, `_ach_num`:7674, `_minimap_tap`:7677, `_menu_go`:7684, `_menu_stay`:7689, `_menu_call_car`:7693, `_toggle_clean_hud`:7699, `_toggle_fx`:7705, `_show_profile`:7717, `_refresh_menu_buttons`:7727, `_clean_hud_tick`:7741, `_draw_joystick`:7782, `_input`:7787, `_touch_text_focus`:7888, `_stick_zone`:7908, `_notification`:7912, `_physics_process`:7929, `_follow_camera`:8085, `_follow_walk_camera`:8127, `_interact`:8150, `_refresh_hud`:8312, `_open_panel`:8441, `_layout_panels`:8471, `_toggle_menu`:8498, `_rescue`:8544, `_cash_note`:8578, `_show_cash_log`:8596, `_show_toast`:8613, `_save_progress`:8617, `_load_progress`:8718

## 8936-11727  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:8937, `_radio_voice`:8940, `_radio_make`:8973, `_radio_set`:9044, `_radio_play`:9066, `_radio_next`:9071, `_radio_talk_line`:9075, `_radio_caption`:9096, `_radio_refresh`:9104, `_process`:9117, `_build_peds`:9168, `_update_peds`:9279, `_update_ped`:9298, `_smoke_test`:9352, `_smoke_chase`:10005, `_smoke_orole`:10038, `_smoke_levels`:10067, `_smoke_bus`:10108, `_smoke_chase_extras`:10193, `_smoke_marina`:10221, `_blocked_at`:10323, `_blocker`:10338, `_on_screen`:10351, `_wait_radio`:10356, `_smoke_radio_peds`:10363, `_smoke_typed_chat`:10433, `_smoke_chat_touch`:10452, `_smoke_cafe`:10473, `_smoke_boutique`:10499, `_smoke_models`:10527, `_smoke_garage_ridge`:10551, `_save_shot`:10927, `_sky_shots`:10937, `_pet_shots`:10966, `_tracker_shots`:11001, `_infected_shots`:11035, `_legend_shots`:11086, `star_ok_check`:11144, `_boss_shots`:11148, `_paris_shots`:11245, `_people_shots`:11475, `_shots`:11516, `_shot_car`:11710, `_capture_preview`:11720

## 11728-12376  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:11795, `_downtown_count`:11798, `_nearest_downtown`:11805, `_check_downtown`:11819, `_discover_downtown`:11832, `_box_batch`:11846, `_model_batch`:11866, `_cut_ranges`:11920, `_dt_ranges`:11932, `_dt_has`:11939, `_dt_near_cross`:11945, `_place`:11951, `_signal_pole`:11962, `_cyl_batch`:11981, `_city_signals`:12005, `_ensure_light_mats`:12056, `_city_lamps`:12066, `_build_downtown`:12110, `_dt_block`:12310, `_downtown_token`:12316, `_build_park`:12333, `_build_plaza`:12362

## 12377-12480  old city and Bay details

`_build_city_detail`:12378

## 12481-12890  traffic

`_build_traffic`:12482, `_path_sample`:12577, `_light_look`:12591, `_light_green`:12599, `_traffic_place`:12603, `_traffic_blocked_by`:12615, `_traffic_tick`:12627, `_smoke_downtown`:12733, `_skyline_shot`:12845, `_skyline_shots`:12853

## 12891-13258  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:12937, `_web_scale`:13000, `_web_fps_tick`:13010, `_world_to_uv`:13034, `_map_angle`:13037, `_build_minimap`:13045, `_open_map`:13118, `_close_map`:13129, `_mini_point`:13136, `_site_markers`:13140, `_draw_arrow`:13172, `_draw_minimap`:13179, `_draw_full_map`:13226, `_minimap_tick`:13251

## 13259-13539  camera views

`_build_view_controls`:13260, `_sky_grade`:13302, `_cycle_view`:13317, `_apply_view`:13327, `_hide_labels`:13371, `_unfade`:13377, `_bake_map`:13383, `_shot_stats`:13433, `_view_shots`:13436, `_smoke_views`:13477

## 13540-13787  v0.17.0: level-up celebration

`_build_level_fx`:13551, `_draw_level_rays`:13588, `_level_fx_tick`:13598, `_level_sound`:13603, `_fx_material`:13645, `_level_up_fx`:13653, `_smoke_level_fx`:13754, `_levelup_shots`:13763

## 13788-13909  v0.18.0: walk-in stadium

`_collider_yaw`:13793, `_build_stadium_walls`:13804, `_look`:13832, `_smoke_stadium_eye`:13841, `_stadium_shots`:13879

## 13910-14071  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:13934, `_arrow_mesh`:13946, `_build_guidance`:13969, `_guide_target`:13994, `_guidance_tick`:14023, `_draw_hud_arrow`:14049

## 14072-14257  checkpoints

`_build_checkpoints`:14073, `_refresh_checkpoints`:14118, `_check_checkpoints`:14124, `_activate_checkpoint`:14134, `_checkpoint_spawn`:14155, `_spawn_at_checkpoint`:14160, `_draw_checkpoint_icon`:14176, `_smoke_guidance_checkpoints`:14182, `_guide_shots`:14232

## 14258-14536  v0.18.0: Harbor Dome social hub

`_hub_seat`:14316, `_build_hub`:14320

## 14537-14587  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14538, `_xm_mesh`:14547, `_xm_tree`:14555

## 14588-14911  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:14591, `_gt_surface`:14606, `_xm_grand_tree`:14616, `_lux_mat`:14731, `_lux_part`:14747, `_lux_box`:14750, `_lux_cyl`:14755, `_lux_ball`:14763, `_lux_new`:14771, `_lux_commit`:14776, `_lux_sofa_mesh`:14780, `_lux_chair_mesh`:14810, `_lux_table_mesh`:14830, `_lux_pouf_mesh`:14845, `_lux_batch`:14860, `_hub_christmas`:14876

## 14912-15067  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:14913

## 15068-15316  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15071, `_vx_cyl`:15078, `_vx_ball`:15086, `_vx_ring`:15094, `_hub_polish`:15102, `_hub_gate`:15125, `_hub_vip`:15187, `_hub_glass`:15300

## 15317-15531  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15318, `_build_hub_bots`:15343, `_seat_of`:15374, `_bubble`:15384, `_emote`:15440, `_hub_people_tick`:15454

## 15532-15650  seats

`_seat_taken`:15533, `_nearest_seat`:15541, `_seat_label`:15553, `_sit`:15569, `_stand_up`:15613, `_seated_tick`:15632

## 15651-15807  game panel

`_build_game_panel`:15652, `_open_game_panel`:15707, `_refresh_game_panel`:15726, `_play_robot`:15771, `_peer_at`:15785, `_opponent_name`:15792, `_pay`:15800

## 15808-15928  tic-tac-toe

`_ttt_ready`:15811, `_ttt_winner`:15817, `_ttt_bot_move`:15827, `_ttt_tap`:15853, `_ttt_code`:15873, `_ttt_check`:15879, `_ttt_tick`:15902

## 15929-15980  rock paper scissors

`_rps_ready`:15930, `_rps_pick`:15936, `_rps_resolve`:15954, `_rps_tick`:15978

## 15981-16063  online table messages

`_online_game_send`:15982, `_hub_game_msg`:15988

## 16064-16139  comedy show

`_joke_start`:16065, `_joke_tick`:16077, `_speak`:16103, `_play_rimshot`:16112

## 16140-17039  quick chat and emotes

`_build_chat`:16162, `_chat_toggle_to`:16279, `_chat_log_add`:16287, `_chat_area`:16293, `_chat_near_count`:16311, `_chat_tick`:16320, `_toggle_chat`:16369, `_chat_fit`:16384, `_chat_clean`:16390, `_chat_wrap`:16407, `_chat_send_text`:16429, `_typing`:16452, `_say`:16455, `_do_emote`:16471, `_smoke_hub`:16480, `_chat_shots`:16654, `_cafe_shots`:16679, `_shop_shots`:16727, `_car_shots`:16776, `_outfit_shots`:16807, `_hub_shots`:16855, `_sg_on_terrace`:16990, `_people_only`:16993, `_people_only_keep_cars_out`:16997, `_car_barrier`:17009, `_hub_keep_cars_out`:17023

## 17040-17205  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17049, `_feed_add`:17058, `_feed_render`:17064, `_feed_tick`:17092, `_online_event_send`:17101, `_at_pvp_table`:17108, `_game_name`:17115, `_send_lfp`:17118, `_lfp_msg`:17135, `_accept_invite`:17156

## 17206-17447  v0.18.2: nickname and HUD relayout

`_nick_rude`:17218, `_clean_nick`:17233, `_build_nick_panel`:17245, `_open_nick`:17283, `_random_nick`:17292, `_save_nick`:17298, `_close_nick`:17317, `_refresh_nick_button`:17326, `_relayout_hud`:17330, `_smoke_nick`:17367, `_nick_shots`:17399, `_smoke_sites_reachable`:17417

## 17448-17735  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17474, `_nearest_civic`:17481, `_check_civic`:17495, `_discover_civic`:17508, `_civ_ranges`:17521, `_civ_has`:17535, `_civ_near_cross`:17541, `_build_civic`:17547, `_civic_token`:17673, `_civic_shots`:17690, `_hub_focus`:17712

## 17736-17845  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:17807, `_in_rw_lot`:17810, `_box_batch_rot`:17813, `_multi_collider`:17831

## 17846-18173  circuit geometry

`_cr_point`:17847, `_rw_build_path`:17861, `_rw_dir`:17889, `_rw_bend`:17894, `_ribbon`:17900, `_rw_band`:17920, `_rw_keepout`:17938, `_build_raceway`:17947, `_build_rw_parking`:17981, `_build_rw_pits`:18026, `_build_rw_track`:18063, `_build_rw_trackside`:18104

## 18174-18271  race car rental

`_model_key`:18175, `_race_car_start`:18178, `_tint_ghost`:18216, `_race_car_end`:18229, `_race_keep_cars_out`:18254

## 18272-18286  speed effects

`_eff_max`:18273, `_eff_accel`:18284

## 18287-18337  track helpers

`_rw_seg_progress`:18288, `_rw_track_dist`:18308, `_rw_point_dist`:18319, `_rw_player_progress`:18326, `_rw_target`:18332

## 18338-18574  events

`_rec_stop`:18339, `_rw_place`:18355, `_rw_grid_pos`:18362, `_rw_start`:18367, `_rw_spawn_ai`:18399, `_rw_ai_place`:18423, `_rw_tick`:18434, `_rw_ai_tick`:18487, `_rw_lap_done`:18529, `_rw_finish`:18541, `_rw_fmt`:18572

## 18575-18627  boosters and spikes

`_rw_buy`:18576, `_rw_use_boost`:18594, `_rw_use_spike`:18602, `_rw_drop_spike_at`:18613

## 18628-18685  online races

`_race_msg`:18629, `_join_race`:18651

## 18686-19041  raceway panel, HUD, board

`_build_raceway_ui`:18687, `_rw_layout`:18747, `_rw_open`:18754, `_rw_close`:18760, `_rw_refresh_panel`:18764, `_rw_refresh_board`:18777, `_rw_hud`:18789, `_peer_car_model`:18813, `_smoke_raceway`:18823, `_race_shots`:19004

## 19042-19249  v0.22.0: Call Car

`_call_block_reason`:19048, `_call_spot`:19065, `_call_car`:19096, `_play_horn`:19120, `_smoke_follow_call`:19144, `_follow_shots`:19217

## 19250-19723  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19281, `_walk_speed`:19291, `_place_portal_button`:19297, `_portal_pressed`:19304, `_build_travel`:19312, `_toggle_run`:19417, `_refresh_run`:19421, `_hud_v23_tick`:19429, `_travel_block_reason`:19461, `_travel_open`:19481, `_open_travel`:19487, `_open_worlds`:19493, `_open_case`:19499, `_case_step`:19511, `_case_refresh`:19515, `_case_submit`:19519, `_close_case`:19528, `_sky_go`:19532, `_close_worlds`:19542, `_refresh_worlds`:19546, `_world_go`:19552, `_close_travel`:19559, `_refresh_travel`:19563, `_travel_to`:19571, `_smoke_travel`:19598, `_v23_shots`:19636

## 19724-19797  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:19731, `_qr_button`:19746, `_qr_layout`:19785, `_smoke_qr`:19791

## 19798-20234  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:19818, `_open_crate`:19834, `_build_crate_ui`:19851, `_crate_pick`:19938, `_crate_reveal`:19961, `_crate_draw_car`:19988, `_crate_confetti`:20007, `_crate_sound`:20032, `_crate_drive`:20058, `_feed_add_system`:20088, `_smoke_crate`:20091, `_crate_shots`:20139

## 20235-20726  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20276, `_quick_today`:20281, `_quick_is_done`:20284, `_quick_left`:20287, `_quick_next`:20294, `_quick_fix_target`:20307, `_quick_daily_check`:20321, `_quick_complete`:20335, `_quick_side`:20369, `_build_quick_props`:20387, `_daily_shots`:20539, `_quick_props_refresh`:20581, `_quick_fx`:20585, `_play_coin`:20601, `_smoke_quick`:20618

## 20727-20877  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:20736, `_quest_nearby`:20791, `_open_quests`:20798, `_close_quests`:20805, `_refresh_quests`:20809, `_quest_pick`:20835, `_quest_mode`:20849, `_smoke_quests`:20852

## 20878-20912  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:20882, `_my_tag_tick`:20885

## 20913-21227  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:20930, `_fc_torus`:20940, `_fc_pearl`:20948, `_fc_chrome`:20958, `_fc_glass`:20967, `_fc_glow`:20977, `_fc_ghost`:20986, `_fc_holo`:20998, `_fc_mesh`:21008, `_fc_sphere`:21028, `_fc_capsule`:21036, `_fc_cone`:21044, `_build_food_court`:21053, `_food_court_tick`:21207

## 21228-21549  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21257, `_cm_bench`:21273, `_build_commons`:21286, `_commons_tick`:21508

## 21550-21864  v0.36: the daily puzzle

`_pz_today`:21573, `_pz_new`:21576, `_pz_neighbours`:21621, `_pz_flip`:21631, `_pz_done`:21636, `_pz_tap`:21644, `_pz_win`:21660, `_pz_reset`:21681, `_puzzle_near`:21685, `_open_puzzle`:21690, `_close_puzzle`:21698, `_pz_refresh_sign`:21702, `_build_puzzle_panel`:21710, `_pz_draw`:21741, `_smoke_chat`:21782, `_smoke_feet`:21820, `_smoke_commons`:21841

## 21865-22053  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:21927, `_bio_theta`:21931, `_bio_sec_n`:21936, `_bio_sec_of`:21939, `_bio_pt`:21942, `_bio_lp`:21947, `_bio_la`:21951, `_bio_dir`:21955, `_bio_hex_r`:21958, `_bio_apo`:21963, `_bio_open_angles`:21969, `_bio_si`:21979, `_bm`:21985, `_bsph`:21990, `_blow`:21993, `_bcone`:22004, `_bbox`:22007, `_bp`:22010, `_bq`:22015, `_bio_glass_mat`:22019, `_bio_water_mat`:22032, `_bio_mat`:22044

## 22054-22426  building blocks

`_bio_inst`:22055, `_bio_add`:22061, `_bio_model`:22064, `_bio_nature_mesh`:22070, `_bio_flush`:22104, `_bio_bar`:22139, `_bio_slab`:22152, `_bio_body`:22167, `_bio_cyl_col`:22180, `_bio_hexmesh`:22193, `_bio_hexslab`:22205, `_bio_hexpt`:22211, `_bio_gridshell`:22218, `_bio_rail`:22325, `_bio_rail_arc`:22330, `_bio_disc_deck`:22342, `_bio_ring_deck`:22348, `_bio_helix`:22359, `_bio_pillar`:22379, `_bio_cafe`:22385, `_bio_fence_line`:22399, `_bio_fence_seg`:22404, `_bio_pen`:22414

## 22427-22928  building

`_build_biosphere`:22428, `_build_biosphere_legacy`:22432, `_bio_text`:22594, `_bio_plaque`:22612, `_bio_ticket_hall`:22626, `_on_foot_collision_guard`:22682, `_bio_inside`:22692, `_bio_pass_ok`:22695, `_ticket_near`:22699, `_bio_buy_pass`:22704, `_bio_gates_update`:22720, `_bio_gate_tick`:22746, `_bio_tunnel`:22758, `_bio_grounds`:22811, `_bio_dome`:22857, `_bio_deck_mats`:22925

## 22929-23084  garden planting

`_bio_free`:22930, `_bio_spot`:22947, `_bio_garden`:22955, `_bio_pine`:22996, `_bio_tree`:22999, `_bio_big_tree`:23009, `_bio_rock`:23014, `_bio_pond`:23017, `_bio_particles`:23021, `_bio_mist`:23049, `_bio_mini_dome`:23078

## 23085-23492  the four layouts

`_bio_winter`:23086, `_bio_spring`:23178, `_bio_summer`:23303, `_bio_autumn`:23387

## 23493-23763  animals

`_bio_spawn`:23494, `_bio_load_animal`:23566, `_bio_make_quad`:23587, `_bio_load_bird`:23664, `_bio_make_penguin`:23684, `_bio_make_bird`:23706, `_bio_make_flamingo`:23730, `_bio_make_butterfly`:23751

## 23764-23901  animation, spotting and rewards

`_bio_stuck_check`:23769, `_biosphere_tick`:23787, `_bio_animate`:23802, `_bio_spot_check`:23882, `_bio_spotted`:23894, `_smoke_biosphere`:23898

## 23902-24426  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:23989, `_wear_piece`:23992, `_wear_mat`:24015, `_person_index`:24031, `_dress`:24054, `_smoke_style`:24167, `_style_shots`:24318, `_npc_look`:24390

## 24427-24580  your look: apply, save, share

`_look_clean`:24431, `_look_pack`:24446, `_owns`:24452, `_apply_look`:24457, `_relic_model`:24468, `_fc_mesh_mat`:24533, `_relic_refresh`:24536, `_relic_tick`:24550, `_peer_style`:24561

## 24581-25008  stores and the wardrobe

`_style_today`:24600, `_style_items`:24603, `_style_cat`:24611, `_style_price`:24614, `_style_deal`:24628, `_style_price_base`:24641, `_relic_stock`:24648, `_build_style_panel`:24660, `_open_store`:24700, `_open_wardrobe`:24719, `_style_close`:24722, `_style_finish`:24726, `_sync_old_avatar`:24741, `_style_tabs_for`:24748, `_refresh_style`:24753, `_style_body_rows`:24904, `_style_set_tab`:24921, `_style_step`:24925, `_style_color`:24930, `_style_pick`:24935, `_style_buy`:24970, `_ach_relics_check`:24992, `_style_face_camera`:24997

## 25009-25476  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25045, `_ga_text`:25051, `_ga_box`:25068, `_build_galleria`:25084, `_ga_inner_tick`:25225, `_ga_shell`:25241, `_ga_inside`:25291, `_bio_cyl_col_on`:25294, `_ga_models`:25306, `_ga_lbox`:25321, `_ga_ltext`:25335, `_ga_store`:25342, `_bio_cafe_on`:25444, `_ga_mannequins`:25452

## 25477-25628  featured outfits and the Sky Run

`_ga_featured_look`:25490, `_build_ga_fun`:25511, `_ga_fun_tick`:25556, `_sky_finish`:25583, `_extra_near`:25602, `_extra_open`:25611, `_store_near`:25620

## 25629-25725  v0.41: THE SKY GARDEN

`_sg_now`:25683, `_sg_progress`:25686, `_sg_time`:25692, `_sg_stock`:25699, `_sg_mut_roll`:25714

## 25726-25863  building

`_sg_box`:25727, `_sg_text`:25733, `_build_sky_garden`:25747, `_sg_seed_spot`:25858, `_sg_codex_spot`:25861

## 25864-26044  plants

`_sg_plant_model`:25865, `_sg_refresh_all`:25970, `_sg_refresh`:25974, `_sky_garden_tick`:26010, `_sg_ready_count`:26029, `_sg_boot_note`:26036

## 26045-26164  interacting

`_sg_near`:26046, `_sg_button_text`:26069, `_sg_value`:26082, `_sg_interact`:26086, `_sg_buy`:26102, `_sg_plant`:26124, `_sg_harvest`:26135

## 26165-26408  the garden screen

`_build_sg_panel`:26166, `_sg_open`:26201, `_sg_close`:26210, `_sg_row`:26214, `_sg_refresh_panel`:26229, `_sg_pick_buy`:26274, `_sg_pick_plant`:26278, `_smoke_car_barriers`:26284, `_smoke_sky_garden`:26325

## 26409-26447  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26440, `_pass_day`:26443

## 26448-26479  album

`_album_pages`:26449, `_album_claim`:26464

## 26480-26531  season

`_season_index`:26481, `_season_tick`:26484, `_season_xp`:26493, `_season_tier`:26496, `_season_reward`:26499, `_season_claim`:26513

## 26532-26539  Harbor Night

`_harbor_night`:26533

## 26540-26571  check-in calendar

`_cal_tick`:26541

## 26572-26748  the panel

`_build_hp_panel`:26573, `_open_pass`:26608, `_hp_open`:26611, `_hp_close`:26618, `_hp_row`:26622, `_hp_bar`:26637, `_hp_refresh`:26641, `_smoke_pass`:26686

## 26749-26987  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:26753, `_cash_pill_tick`:26761, `_build_lb`:26799, `_open_lb`:26845, `_close_lb`:26853, `_lb_pick`:26857, `_lb_headers`:26862, `_lb_url`:26866, `_lb_me`:26869, `_lb_level`:26874, `_lb_test_run`:26884, `_lb_tick`:26891, `_lb_upload`:26899, `_lb_fetch`:26909, `_lb_got`:26917, `_lb_value`:26930, `_lb_refresh_ui`:26941

## 26988-27551  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27013, `_market_near`:27092, `_build_gear`:27102, `_gear_piece`:27110, `_pet_m`:27155, `_pet_eyes`:27169, `_build_pet`:27176, `_pet_nose`:27314, `_pet_anim`:27317, `_market_apply`:27328, `_market_tick`:27352, `_build_market_panel`:27377, `_open_market`:27403, `_close_market`:27410, `_refresh_market`:27414, `_market_pick`:27467, `_toggle_board`:27505, `_board_tick`:27515

## 27552-27796  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:27584, `_ds_label`:27603, `_build_display`:27617, `_ds_got`:27697, `_ds_sorted`:27706, `_ds_render_board`:27720, `_ds_render_news`:27746, `_display_tick`:27767

## 27797-27975  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:27814, `_toggle_streamer`:27901, `_streamer_badge_tap`:27917, `_streamer_tick`:27921

## 27976-28012  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:27982, `_car_back`:27989, `_car_park_tick`:27996

## 28013-28109  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28017, `_bus_eta`:28071, `_bus_displays_tick`:28087

## 28110-28401  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28128, `_treasure_pick`:28131, `_treasure_spot`:28140, `_treasure_district`:28144, `_treasure_clue`:28156, `_treasure_prop`:28169, `_tp_part`:28172, `_tp_sphere`:28182, `_tp_cyl`:28190, `_treasure_prop_side`:28199, `_build_treasure_props`:28211, `_build_treasure`:28255, `_treasure_dir_char`:28324, `_treasure_tick`:28333, `_treasure_claim`:28387

## 28402-28502  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28403, `_halo_mat`:28435, `_smoke_treasure`:28460

## 28503-28826  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28524, `_fm_send`:28527, `_fm_area`:28533, `_fm_glow_mesh`:28549, `_fm_block_reason`:28567, `_fm_start`:28579, `_fm_announce`:28607, `_fm_finish`:28610, `_fm_msg`:28628, `_fm_check_paid`:28679, `_fm_tick`:28697, `_smoke_findme`:28753

## 28827-28937  v0.24.2: road map (for moving people off the road)

`_floor_note`:28833, `_floor_disc`:28847, `_floor_top`:28856, `_ground_at`:28874, `_note_road`:28892, `_on_road`:28899, `_ped_curb`:28909, `_curb_spot`:28919

## 28938-29233  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:28960, `_ex_grid`:28968, `_ex_lamps`:29003, `_ex_umbrella`:29026, `_ex_yards`:29033, `_build_expansion`:29048, `_expand_shots`:29211

## 29234-29428  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29275, `_v27_near_cross`:29367, `_v27_near_any_road`:29374, `_v27_in_district`:29380, `_sea_tick`:29394, `_sea_tow`:29413

## 29429-30096  Harbor Loop sky train

`_sky_build_path`:29480, `_sky_pos`:29521, `_sky_dir`:29535, `_sky_project`:29540, `_sky_trip_time`:29559, `_sky_trip_dist`:29565, `_sky_now`:29576, `_sky_state`:29579, `_sky_time_at_station`:29594, `_sky_next_arrival`:29601, `_build_skytrain`:29614, `_sky_make_car`:29766, `_sky_skin`:29803, `_sky_place_trains`:29823, `_sky_build_station`:29842, `_sky_near`:29907, `_sky_fmt`:29916, `_sky_enter`:29920, `_sky_leave_platform`:29938, `_sky_board`:29948, `_sky_alight`:29962, `_sky_action`:29976, `_sky_tick`:29993, `_sky_camera`:30033, `_tour_today`:30049, `_tour_stamp`:30052, `_sky_hud`:30075

## 30097-30470  Day and night

`_toggle_weather`:30180, `_refresh_weather_button`:30186, `_game_hour`:30192, `_day_key`:30204, `_night_setup`:30219, `_night_scan_mesh`:30309, `_daynight_tick`:30334, `_daynight_apply`:30343, `_daynight_lights`:30455, `_cycle_day_mode`:30460, `_refresh_time_button`:30467

## 30471-31108  v0.27 smoke test and screenshots

`_smoke_v27`:30472, `_city_shots`:30677

## 31109-31525  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31143, `_ap_plane`:31319, `_ap_truck`:31339, `_ap_baggage_train`:31380, `_ap_loop_pos`:31393, `_ap_loop_len`:31409, `_ap_flight_at`:31415, `_ap_tick`:31439, `_airport_ped_plan`:31462, `_smoke_airport`:31482

## 31526-32039  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:31540, `_nav_spot`:31547, `_nav_idx`:31551, `_nav_pos`:31558, `_nav_blocked`:31562, `_nav_nearest_free`:31572, `_nav_bfs`:31600, `_nav_build`:31644, `_stroller`:31715, `_stroll_place`:31731, `_stroll_next`:31752, `_nav_clear_line`:31786, `_stroll_aim`:31797, `_strollers_tick`:31829, `_smoke_strollers`:31924

## 32040-32200  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32075, `_dir_fmt`:32078, `_signpost_spot`:32081, `_build_signposts`:32098

## 32201-32297  the Directions panel and chip

`_build_dir_panel`:32202, `_open_dir`:32244, `_dir_close`:32253, `_dir_pick`:32257, `_dir_stop`:32262, `_dir_stop_and_close`:32267, `_dir_tick`:32271

## 32298-32839  v0.44: Grand Central

`_gc_mesh`:32327, `_gc_mat`:32360, `_gc_glass`:32369, `_gb`:32379, `_gb_solid`:32385, `_gb_flush`:32389, `_gc_tree`:32419, `_gc_text`:32424, `_gc_planter`:32439, `_gc_kiosk`:32445, `_goods_color`:32475, `_goods_mat`:32478, `_kiosk_goods`:32482, `_build_grand_central`:32560, `_build_gc_towers`:32728, `_gc_tick`:32823

## 32840-33131  v0.44: filling the empty land

`_loft`:32857, `_fill_clear`:32899, `_build_fill`:32909, `_hg_in_lake`:32957, `_hg_path`:32961, `_floor_note_rot`:32969, `_build_gardens`:32977, `_build_fan_plaza`:33087

## 33132-33166  v0.45: hover car underglow

`_car_underglow`:33135

## 33167-33331  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33168

## 33332-33363  v0.47: street stalls downtown

`_build_street_stalls`:33336, `_cull_people_in`:33356

## 33364-33462  v0.48: places that open as you level up

`_place_lock_of`:33377, `_place_root`:33383, `_place_unlocked`:33386, `_build_place_signs`:33394, `_places_refresh`:33439, `_places_tick`:33456

## 33463-33507  v0.50: city careers

`_career_rank_name`:33488, `_career_mult`:33491, `_career_block_reason`:33496, `_career_start`:33499, `_career_end`:33504

## 33508-33558  v0.52: careers as clear job loops

`_cid`:33535, `_career_target`:33549, `_career_tick`:33556

## 33559-33566  taxi

`_taxi_meter`:33560

## 33567-33570  paramedic

(no functions)

## 33571-33575  police

`_career_chase_over`:33573

## 33576-33581  firefighter

`_fire_aimed`:33577

## 33582-33591  the step bar

`_career_bar_text`:33585, `_career_hud`:33589

## 33592-33618  cut scenes

`_cs_skip`:33610

## 33619-33623  siren

(no functions)

## 33624-33635  the Careers panel

`_build_career_panel`:33625, `_open_careers`:33628, `_career_close`:33632

## 33636-34059  v0.50: homes

`_home_door_spots`:33676, `_build_homes`:33691, `_home_labels`:33720, `_home_door_near`:33729, `_home_origin`:33738, `_home_slot_near`:33741, `_home_exit_near`:33752, `_home_btn`:33759, `_home_interact`:33772, `_home_buy`:33791, `_home_default_layout`:33805, `_home_enter`:33813, `_home_leave`:33833, `_hm`:33841, `_home_build_room`:33860, `_home_refresh_room`:33969, `_furni_build`:33983

## 34060-34395  decorating

`_build_home_panels`:34061, `_open_homes`:34106, `_home_row_go`:34116, `_home_panel_close`:34136, `_deco_open`:34140, `_deco_pick`:34163, `_smoke_careers_homes`:34186

## 34396-34530  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34400, `_home_slots`:34408, `_home_ring`:34435, `_furni_cat`:34441, `_home_fix_layout`:34447, `_home_build_layout`:34475

## 34531-34964  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:34594, `_ch_homes`:34600, `_ch_step_text`:34607, `_ch_step_done`:34618, `_ch_target`:34632, `_ch_finish_chapter`:34641, `_chapters_tick`:34663, `_hud_top_stack`:34703, `_build_chapters_ui`:34733, `_chapters_restart_ask`:34775, `_chapters_restart`:34778, `_chapters_text`:34788, `_open_chapters`:34808, `_chapters_close`:34815, `_smoke_chapters`:34819, `_step_sound`:34940

## 34965-35003  v0.51.1: join and leave messages

`_announce_join`:34972, `_announce_already_here`:34991, `_announce_leave`:34999

## 35004-35268  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35020, `_shot_tick`:35026, `_draw_shot_icon`:35058, `_shot_enter`:35067, `_shot_exit`:35081, `_shot_release_controls`:35093, `_shot_stick_zone`:35100, `_shot_input`:35103, `_smoke_photo`:35175

## 35269-35567  v0.51.3: stream joiners

`_viewer_count`:35289, `_stream_join_check`:35295, `_stream_join_start`:35302, `_sj_streamer`:35319, `_stream_join_tick`:35328, `_stream_join_land`:35352, `_sj_welcome`:35368, `_smoke_stream_join`:35402, `_career_shot`:35485

## 35568-35684  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:35572, `_st_restore`:35610, `_smoke_streamer_clean`:35631, `_world_bio_passport`:35682

