# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-699  Core (unlabelled)

`_symbol_font`:311, `_ready`:323, `_surf_texture`:642, `_surface_material`:664

## 700-772  v0.34.6: futuristic towers for the old city

`_future_tower`:704

## 773-851  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:780, `_skin_common`:815, `_future_wall`:823, `_future_roof`:837, `_future_pave`:845

## 852-912  v0.34.4: futuristic road surface

`_road_textures`:859, `_future_road`:893

## 913-2121  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:932, `_real_tex`:973, `_real_setup`:981, `_real_kind`:1002, `_realify`:1008, `_real_glass`:1045, `_make_window_textures`:1065, `_material`:1098, `_box`:1123, `_sign`:1145, `_build_world`:1157, `_future_kiosk`:1268, `_build_collectibles`:1294, `_auto_collect_tick`:1327, `_find_count`:1348, `_nearest_find`:1355, `_destination`:1369, `_toggle_activity`:1405, `_collect_find`:1434, `_owned_count`:1449, `_ridge_open`:1456, `_ridge_count`:1460, `_nearest_ridge`:1467, `_apply_car`:1481, `_tune_level`:1511, `_tune_cost`:1514, `_car_stats`:1520, `_buy_tune`:1527, `_open_tune`:1548, `_back_to_garage`:1554, `_refresh_tune`:1558, `_bay_open`:1569, `_area_open`:1572, `_bay_count`:1575, `_nearest_bay`:1582, `_build_bay`:1596, `_check_bay`:1649, `_discover_bay`:1662, `_north_count`:1675, `_north_open`:1682, `_nearest_north`:1685, `_check_north`:1699, `_discover_north`:1712, `_prop`:1725, `_collider`:1739, `_first_mesh`:1749, `_scatter`:1758, `_prop_stretch`:1792, `_north_token`:1801, `_nm_roads`:1828, `_prop_big`:1843, `_nm_near_cross`:1859, `_build_north`:1866, `_build_nm_blocks`:1983, `_build_north_landscape`:2068, `_nm_free`:2095, `_build_landscape`:2105

## 2122-2624  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2123, `_online_toggle`:2137, `_online_autostart`:2163, `_online_connect`:2182, `_online_stop`:2189, `_online_next_ref`:2200, `_online_send`:2204, `_online_join_frame`:2208, `_online_pos_frame`:2211, `_online_tick`:2220, `_online_handle`:2261, `_online_clean_name`:2325, `_online_peer_update`:2334, `_online_make_peer`:2404, `_peer_look`:2445, `_online_tint`:2502, `_paint_mat`:2518, `_online_update_peers`:2530, `_online_clear_peers`:2610, `_online_refresh_button`:2615

## 2625-2797  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2705, `_marina_count`:2708, `_nearest_marina`:2715, `_check_marina`:2729, `_discover_marina`:2742, `_shop_available`:2755, `_nearest_shop`:2758, `_premium_cars`:2766, `_glass`:2773, `_shop_building`:2779, `_shop_pad`:2789

## 2798-3317  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2799, `_bus_last`:2802, `_build_bus`:2805, `_bus_boxes`:2832, `_bus_skin`:2842, `_bus_side`:2855, `_bus_reset`:2858, `_bus_text`:2867, `_bus_tick`:2872, `_bus_near`:2912, `_bus_board`:2923, `_bus_alight`:2938, `_build_marina`:2952, `_set_hat`:3062, `_build_hat`:3065, `_cyl`:3130, `_hat_part`:3139, `_apply_avatar`:3148, `_shop_count`:3160, `_shop_open`:3170, `_shop_step`:3188, `_shop_close`:3194, `_owned_text`:3207, `_refresh_shop`:3210, `_shop_action`:3263, `_journal_flip`:3314

## 3318-3372  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3329, `_xp`:3332, `_level_for`:3339, `_level`:3347, `_level_text`:3350, `_check_level`:3360

## 3373-3475  v0.11.0: online police vs thief

`_orole_ready`:3374, `_orole_start`:3377, `_orole_end`:3404, `_orole_tick`:3413

## 3476-4424  v0.10.0: chase mode (offline)

`_chase_open`:3477, `_chase_clear`:3482, `_chase_make_unit`:3496, `_chase_spawn_point`:3526, `_chase_start`:3535, `_chase_end`:3571, `_chase_steer`:3590, `_chase_roadblock`:3626, `_chase_heli_build`:3671, `_chase_extras`:3697, `_chase_tick`:3724, `_start_trial`:3788, `_cancel_trial`:3815, `_check_trial`:3820, `_finish_trial`:3837, `_trial_count`:3853, `_open_trials`:3860, `_refresh_trials`:3864, `_update_gate`:3876, `_slab`:3894, `_build_ridge`:3912, `_check_ridge`:3980, `_discover`:3993, `_mission_progress`:4007, `_check_missions`:4069, `_open_garage`:4080, `_open_journal`:4085, `_close_sub`:4090, `_bar`:4093, `_refresh_garage`:4097, `_garage_step`:4122, `_garage_action`:4126, `_refresh_journal`:4146, `_visited_shops`:4179, `_build_panels`:4186, `_build_player`:4346, `_build_car`:4384, `_try_model`:4413

## 4425-5111  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4426, `_kshader`:4500, `_ksync`:4506, `_kskin`:4521, `_make_kperson`:4527, `_hat_y`:4591, `_sit_drop`:4594, `_kplay`:4597, `_kpeople_tick`:4607, `_pose_person`:4636, `_pose_limbs`:4653, `_person_lift`:4715, `_snap_crowd_feet`:4728, `_people_life_tick`:4744, `_life_one`:4781, `_cull_person`:4791, `_recolor_car_model`:4799, `_apply_car_model`:4813, `_landmark`:4833, `_label`:4843, `_button`:4850, `_panel`:4862, `_build_hud`:4872

## 5112-5230  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5118, `_menu_tab`:5124, `_watch_tick`:5147, `_watch_count`:5189, `_online_pill_tap`:5196, `_online_pill_tick`:5202, `online_config_ok`:5228

## 5231-5268  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5234, `_offroad`:5240, `_ground_near`:5253, `_collectibles_on_road`:5260

## 5269-5408  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5281, `_build_quest_offer`:5285, `_quest_offer_tick`:5315, `_quest_auto_pick`:5365, `_quest_accept`:5380, `_quest_decline`:5394, `_quest_stop`:5400

## 5409-5776  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5433, `_holo_material`:5442, `_build_future`:5450, `_build_neon`:5464, `_model_profile`:5533, `_model_body_box`:5556, `_build_holograms`:5570, `_holo_tick`:5620, `_build_sky_traffic`:5637, `_sky_hover_car`:5655, `_sky_drone`:5702, `_sky_traffic_tick`:5746, `_future_lights`:5765

## 5777-6276  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5836, `_crew_col`:5844, `_peer_crewmate`:5847, `_set_ring_color`:5850, `_level_color`:5877, `_tier_color`:5890, `_my_ach_tier`:5893, `_style_ring`:5900, `_social_peer_extras`:5948, `_social_tag`:5962, `_my_tag_extra`:5974, `_soc_send`:5987, `_social_msg`:6002, `_social_accept`:6041, `_social_go`:6062, `_soc_friend`:6081, `_soc_invite`:6088, `_soc_goto`:6093, `_soc_high_five`:6101, `_soc_gift`:6121, `_soc_crew_invite`:6138, `_gift_day_check`:6145, `_crew_create`:6151, `_crew_cycle_color`:6161, `_crew_leave`:6166, `_crew_mate_near`:6174, `_crew_board`:6182, `_build_social`:6201, `_social_online`:6263, `_open_social`:6267, `_close_social`:6273

## 6277-6527  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6280, `_track_pos`:6289, `_social_row_button`:6300, `_refresh_social`:6307, `_on_dance_floor`:6369, `_toggle_dance`:6372, `_build_dance_floor`:6380, `_social_tick`:6406, `_photo`:6478

## 6528-7023  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6550, `_game_state`:6558, `_build_arcade`:6570, `_c4_empty`:6621, `_c4_drop_row`:6627, `_c4_winner`:6633, `_c4_bot_move`:6654, `_c4_code`:6683, `_c4_ready`:6689, `_c4_tap`:6692, `_c4_check`:6713, `_c4_tick`:6737, `_rx_ready`:6764, `_rx_start`:6767, `_rx_tap`:6781, `_rx_send_time`:6806, `_rx_resolve`:6813, `_rx_tick`:6839, `_mem_start`:6854, `_mem_tap`:6870, `_mem_finish`:6885, `_mem_tick`:6901, `_mem_board_text`:6908, `_build_arcade_panel`:6919, `_refresh_arcade_panel`:6962

## 7024-7317  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7087, `_quiz_slot`:7090, `_quiz_question`:7100, `_quiz_bot_score`:7129, `_in_quiz`:7138, `_build_quiz`:7141, `_quiz_answer`:7211, `_quiz_msg`:7224, `_quiz_board`:7232, `_quiz_tick`:7242, `_quiz_refresh`:7284

## 7318-9043  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7489, `_sites_found`:7492, `_sites_total`:7495, `_bits`:7498, `_ach_value`:7505, `_ach_tick`:7560, `_ach_check`:7585, `_ach_by_id`:7621, `_ach_msg`:7627, `_build_ach`:7640, `_ach_show`:7671, `_open_ach`:7691, `_close_ach`:7697, `_refresh_ach`:7701, `_ach_num`:7732, `_minimap_tap`:7735, `_menu_go`:7742, `_menu_stay`:7747, `_menu_call_car`:7751, `_toggle_clean_hud`:7757, `_go_raid`:7763, `_go_my_world`:7767, `_go_work`:7771, `_toggle_fx`:7775, `_show_profile`:7787, `_refresh_menu_buttons`:7797, `_clean_hud_tick`:7811, `_draw_joystick`:7852, `_input`:7857, `_touch_text_focus`:7960, `_stick_zone`:7984, `_notification`:7988, `_physics_process`:8005, `_follow_camera`:8162, `_follow_walk_camera`:8207, `_interact`:8230, `_refresh_hud`:8392, `_open_panel`:8521, `_layout_panels`:8551, `_toggle_menu`:8578, `_rescue`:8624, `_cash_note`:8658, `_show_cash_log`:8676, `_show_toast`:8693, `_save_progress`:8697, `_load_progress`:8812

## 9044-12238  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9045, `_radio_voice`:9048, `_radio_make`:9081, `_radio_set`:9152, `_radio_play`:9174, `_radio_next`:9179, `_radio_talk_line`:9183, `_radio_caption`:9204, `_radio_refresh`:9212, `_process`:9225, `_build_peds`:9276, `_update_peds`:9387, `_update_ped`:9406, `_smoke_test`:9460, `_smoke_chase`:10113, `_smoke_orole`:10146, `_smoke_levels`:10175, `_smoke_bus`:10216, `_smoke_chase_extras`:10301, `_smoke_marina`:10329, `_blocked_at`:10431, `_blocker`:10446, `_on_screen`:10459, `_wait_radio`:10464, `_smoke_radio_peds`:10471, `_smoke_typed_chat`:10541, `_smoke_chat_touch`:10560, `_smoke_cafe`:10581, `_smoke_boutique`:10607, `_smoke_models`:10635, `_smoke_garage_ridge`:10659, `_save_shot`:11035, `_sky_shots`:11045, `_pet_shots`:11074, `_tracker_shots`:11109, `_infected_shots`:11143, `_dayrun_shots`:11194, `_barista_shots`:11273, `_jobs_shots`:11308, `_myworld_shots`:11390, `_raid_shots`:11468, `_exotic_shots`:11572, `_legend_shots`:11597, `star_ok_check`:11655, `_boss_shots`:11659, `_paris_shots`:11756, `_people_shots`:11986, `_shots`:12027, `_shot_car`:12221, `_capture_preview`:12231

## 12239-12887  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12306, `_downtown_count`:12309, `_nearest_downtown`:12316, `_check_downtown`:12330, `_discover_downtown`:12343, `_box_batch`:12357, `_model_batch`:12377, `_cut_ranges`:12431, `_dt_ranges`:12443, `_dt_has`:12450, `_dt_near_cross`:12456, `_place`:12462, `_signal_pole`:12473, `_cyl_batch`:12492, `_city_signals`:12516, `_ensure_light_mats`:12567, `_city_lamps`:12577, `_build_downtown`:12621, `_dt_block`:12821, `_downtown_token`:12827, `_build_park`:12844, `_build_plaza`:12873

## 12888-12991  old city and Bay details

`_build_city_detail`:12889

## 12992-13401  traffic

`_build_traffic`:12993, `_path_sample`:13088, `_light_look`:13102, `_light_green`:13110, `_traffic_place`:13114, `_traffic_blocked_by`:13126, `_traffic_tick`:13138, `_smoke_downtown`:13244, `_skyline_shot`:13356, `_skyline_shots`:13364

## 13402-13770  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13448, `_web_scale`:13511, `_web_fps_tick`:13521, `_world_to_uv`:13546, `_map_angle`:13549, `_build_minimap`:13557, `_open_map`:13630, `_close_map`:13641, `_mini_point`:13648, `_site_markers`:13652, `_draw_arrow`:13684, `_draw_minimap`:13691, `_draw_full_map`:13738, `_minimap_tick`:13763

## 13771-14051  camera views

`_build_view_controls`:13772, `_sky_grade`:13814, `_cycle_view`:13829, `_apply_view`:13839, `_hide_labels`:13883, `_unfade`:13889, `_bake_map`:13895, `_shot_stats`:13945, `_view_shots`:13948, `_smoke_views`:13989

## 14052-14299  v0.17.0: level-up celebration

`_build_level_fx`:14063, `_draw_level_rays`:14100, `_level_fx_tick`:14110, `_level_sound`:14115, `_fx_material`:14157, `_level_up_fx`:14165, `_smoke_level_fx`:14266, `_levelup_shots`:14275

## 14300-14421  v0.18.0: walk-in stadium

`_collider_yaw`:14305, `_build_stadium_walls`:14316, `_look`:14344, `_smoke_stadium_eye`:14353, `_stadium_shots`:14391

## 14422-14596  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14446, `_arrow_mesh`:14458, `_build_guidance`:14481, `_guide_target`:14506, `_guidance_tick`:14548, `_draw_hud_arrow`:14574

## 14597-14782  checkpoints

`_build_checkpoints`:14598, `_refresh_checkpoints`:14643, `_check_checkpoints`:14649, `_activate_checkpoint`:14659, `_checkpoint_spawn`:14680, `_spawn_at_checkpoint`:14685, `_draw_checkpoint_icon`:14701, `_smoke_guidance_checkpoints`:14707, `_guide_shots`:14757

## 14783-15061  v0.18.0: Harbor Dome social hub

`_hub_seat`:14841, `_build_hub`:14845

## 15062-15112  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15063, `_xm_mesh`:15072, `_xm_tree`:15080

## 15113-15436  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15116, `_gt_surface`:15131, `_xm_grand_tree`:15141, `_lux_mat`:15256, `_lux_part`:15272, `_lux_box`:15275, `_lux_cyl`:15280, `_lux_ball`:15288, `_lux_new`:15296, `_lux_commit`:15301, `_lux_sofa_mesh`:15305, `_lux_chair_mesh`:15335, `_lux_table_mesh`:15355, `_lux_pouf_mesh`:15370, `_lux_batch`:15385, `_hub_christmas`:15401

## 15437-15592  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15438

## 15593-15841  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15596, `_vx_cyl`:15603, `_vx_ball`:15611, `_vx_ring`:15619, `_hub_polish`:15627, `_hub_gate`:15650, `_hub_vip`:15712, `_hub_glass`:15825

## 15842-16056  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15843, `_build_hub_bots`:15868, `_seat_of`:15899, `_bubble`:15909, `_emote`:15965, `_hub_people_tick`:15979

## 16057-16175  seats

`_seat_taken`:16058, `_nearest_seat`:16066, `_seat_label`:16078, `_sit`:16094, `_stand_up`:16138, `_seated_tick`:16157

## 16176-16332  game panel

`_build_game_panel`:16177, `_open_game_panel`:16232, `_refresh_game_panel`:16251, `_play_robot`:16296, `_peer_at`:16310, `_opponent_name`:16317, `_pay`:16325

## 16333-16453  tic-tac-toe

`_ttt_ready`:16336, `_ttt_winner`:16342, `_ttt_bot_move`:16352, `_ttt_tap`:16378, `_ttt_code`:16398, `_ttt_check`:16404, `_ttt_tick`:16427

## 16454-16505  rock paper scissors

`_rps_ready`:16455, `_rps_pick`:16461, `_rps_resolve`:16479, `_rps_tick`:16503

## 16506-16588  online table messages

`_online_game_send`:16507, `_hub_game_msg`:16513

## 16589-16664  comedy show

`_joke_start`:16590, `_joke_tick`:16602, `_speak`:16628, `_play_rimshot`:16637

## 16665-17565  quick chat and emotes

`_build_chat`:16688, `_chat_toggle_to`:16805, `_chat_log_add`:16813, `_chat_area`:16819, `_chat_near_count`:16837, `_chat_tick`:16846, `_toggle_chat`:16895, `_chat_fit`:16910, `_chat_clean`:16916, `_chat_wrap`:16933, `_chat_send_text`:16955, `_typing`:16978, `_say`:16981, `_do_emote`:16997, `_smoke_hub`:17006, `_chat_shots`:17180, `_cafe_shots`:17205, `_shop_shots`:17253, `_car_shots`:17302, `_outfit_shots`:17333, `_hub_shots`:17381, `_sg_on_terrace`:17516, `_people_only`:17519, `_people_only_keep_cars_out`:17523, `_car_barrier`:17535, `_hub_keep_cars_out`:17549

## 17566-17731  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17575, `_feed_add`:17584, `_feed_render`:17590, `_feed_tick`:17618, `_online_event_send`:17627, `_at_pvp_table`:17634, `_game_name`:17641, `_send_lfp`:17644, `_lfp_msg`:17661, `_accept_invite`:17682

## 17732-17973  v0.18.2: nickname and HUD relayout

`_nick_rude`:17744, `_clean_nick`:17759, `_build_nick_panel`:17771, `_open_nick`:17809, `_random_nick`:17818, `_save_nick`:17824, `_close_nick`:17843, `_refresh_nick_button`:17852, `_relayout_hud`:17856, `_smoke_nick`:17893, `_nick_shots`:17925, `_smoke_sites_reachable`:17943

## 17974-18261  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:18000, `_nearest_civic`:18007, `_check_civic`:18021, `_discover_civic`:18034, `_civ_ranges`:18047, `_civ_has`:18061, `_civ_near_cross`:18067, `_build_civic`:18073, `_civic_token`:18199, `_civic_shots`:18216, `_hub_focus`:18238

## 18262-18371  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18333, `_in_rw_lot`:18336, `_box_batch_rot`:18339, `_multi_collider`:18357

## 18372-18699  circuit geometry

`_cr_point`:18373, `_rw_build_path`:18387, `_rw_dir`:18415, `_rw_bend`:18420, `_ribbon`:18426, `_rw_band`:18446, `_rw_keepout`:18464, `_build_raceway`:18473, `_build_rw_parking`:18507, `_build_rw_pits`:18552, `_build_rw_track`:18589, `_build_rw_trackside`:18630

## 18700-18797  race car rental

`_model_key`:18701, `_race_car_start`:18704, `_tint_ghost`:18742, `_race_car_end`:18755, `_race_keep_cars_out`:18780

## 18798-18812  speed effects

`_eff_max`:18799, `_eff_accel`:18810

## 18813-18863  track helpers

`_rw_seg_progress`:18814, `_rw_track_dist`:18834, `_rw_point_dist`:18845, `_rw_player_progress`:18852, `_rw_target`:18858

## 18864-19100  events

`_rec_stop`:18865, `_rw_place`:18881, `_rw_grid_pos`:18888, `_rw_start`:18893, `_rw_spawn_ai`:18925, `_rw_ai_place`:18949, `_rw_tick`:18960, `_rw_ai_tick`:19013, `_rw_lap_done`:19055, `_rw_finish`:19067, `_rw_fmt`:19098

## 19101-19153  boosters and spikes

`_rw_buy`:19102, `_rw_use_boost`:19120, `_rw_use_spike`:19128, `_rw_drop_spike_at`:19139

## 19154-19211  online races

`_race_msg`:19155, `_join_race`:19177

## 19212-19567  raceway panel, HUD, board

`_build_raceway_ui`:19213, `_rw_layout`:19273, `_rw_open`:19280, `_rw_close`:19286, `_rw_refresh_panel`:19290, `_rw_refresh_board`:19303, `_rw_hud`:19315, `_peer_car_model`:19339, `_smoke_raceway`:19349, `_race_shots`:19530

## 19568-19775  v0.22.0: Call Car

`_call_block_reason`:19574, `_call_spot`:19591, `_call_car`:19622, `_play_horn`:19646, `_smoke_follow_call`:19670, `_follow_shots`:19743

## 19776-20249  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19807, `_walk_speed`:19817, `_place_portal_button`:19823, `_portal_pressed`:19830, `_build_travel`:19838, `_toggle_run`:19943, `_refresh_run`:19947, `_hud_v23_tick`:19955, `_travel_block_reason`:19987, `_travel_open`:20007, `_open_travel`:20013, `_open_worlds`:20019, `_open_case`:20025, `_case_step`:20037, `_case_refresh`:20041, `_case_submit`:20045, `_close_case`:20054, `_sky_go`:20058, `_close_worlds`:20068, `_refresh_worlds`:20072, `_world_go`:20078, `_close_travel`:20085, `_refresh_travel`:20089, `_travel_to`:20097, `_smoke_travel`:20124, `_v23_shots`:20162

## 20250-20323  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20257, `_qr_button`:20272, `_qr_layout`:20311, `_smoke_qr`:20317

## 20324-20760  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20344, `_open_crate`:20360, `_build_crate_ui`:20377, `_crate_pick`:20464, `_crate_reveal`:20487, `_crate_draw_car`:20514, `_crate_confetti`:20533, `_crate_sound`:20558, `_crate_drive`:20584, `_feed_add_system`:20614, `_smoke_crate`:20617, `_crate_shots`:20665

## 20761-21565  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20802, `_quick_today`:20807, `_quick_is_done`:20810, `_quick_left`:20813, `_quick_next`:20820, `_quick_fix_target`:20833, `_quick_daily_check`:20847, `_quick_complete`:20861, `_quick_side`:20895, `_build_quick_props`:20913, `_range_shots`:21065, `_cafein_shots`:21201, `_comeback_shots`:21299, `_daily_shots`:21378, `_quick_props_refresh`:21420, `_quick_fx`:21424, `_play_coin`:21440, `_smoke_quick`:21457

## 21566-21716  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21575, `_quest_nearby`:21630, `_open_quests`:21637, `_close_quests`:21644, `_refresh_quests`:21648, `_quest_pick`:21674, `_quest_mode`:21688, `_smoke_quests`:21691

## 21717-21751  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21721, `_my_tag_tick`:21724

## 21752-22066  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21769, `_fc_torus`:21779, `_fc_pearl`:21787, `_fc_chrome`:21797, `_fc_glass`:21806, `_fc_glow`:21816, `_fc_ghost`:21825, `_fc_holo`:21837, `_fc_mesh`:21847, `_fc_sphere`:21867, `_fc_capsule`:21875, `_fc_cone`:21883, `_build_food_court`:21892, `_food_court_tick`:22046

## 22067-22388  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:22096, `_cm_bench`:22112, `_build_commons`:22125, `_commons_tick`:22347

## 22389-22703  v0.36: the daily puzzle

`_pz_today`:22412, `_pz_new`:22415, `_pz_neighbours`:22460, `_pz_flip`:22470, `_pz_done`:22475, `_pz_tap`:22483, `_pz_win`:22499, `_pz_reset`:22520, `_puzzle_near`:22524, `_open_puzzle`:22529, `_close_puzzle`:22537, `_pz_refresh_sign`:22541, `_build_puzzle_panel`:22549, `_pz_draw`:22580, `_smoke_chat`:22621, `_smoke_feet`:22659, `_smoke_commons`:22680

## 22704-22892  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22766, `_bio_theta`:22770, `_bio_sec_n`:22775, `_bio_sec_of`:22778, `_bio_pt`:22781, `_bio_lp`:22786, `_bio_la`:22790, `_bio_dir`:22794, `_bio_hex_r`:22797, `_bio_apo`:22802, `_bio_open_angles`:22808, `_bio_si`:22818, `_bm`:22824, `_bsph`:22829, `_blow`:22832, `_bcone`:22843, `_bbox`:22846, `_bp`:22849, `_bq`:22854, `_bio_glass_mat`:22858, `_bio_water_mat`:22871, `_bio_mat`:22883

## 22893-23265  building blocks

`_bio_inst`:22894, `_bio_add`:22900, `_bio_model`:22903, `_bio_nature_mesh`:22909, `_bio_flush`:22943, `_bio_bar`:22978, `_bio_slab`:22991, `_bio_body`:23006, `_bio_cyl_col`:23019, `_bio_hexmesh`:23032, `_bio_hexslab`:23044, `_bio_hexpt`:23050, `_bio_gridshell`:23057, `_bio_rail`:23164, `_bio_rail_arc`:23169, `_bio_disc_deck`:23181, `_bio_ring_deck`:23187, `_bio_helix`:23198, `_bio_pillar`:23218, `_bio_cafe`:23224, `_bio_fence_line`:23238, `_bio_fence_seg`:23243, `_bio_pen`:23253

## 23266-23767  building

`_build_biosphere`:23267, `_build_biosphere_legacy`:23271, `_bio_text`:23433, `_bio_plaque`:23451, `_bio_ticket_hall`:23465, `_on_foot_collision_guard`:23521, `_bio_inside`:23531, `_bio_pass_ok`:23534, `_ticket_near`:23538, `_bio_buy_pass`:23543, `_bio_gates_update`:23559, `_bio_gate_tick`:23585, `_bio_tunnel`:23597, `_bio_grounds`:23650, `_bio_dome`:23696, `_bio_deck_mats`:23764

## 23768-23923  garden planting

`_bio_free`:23769, `_bio_spot`:23786, `_bio_garden`:23794, `_bio_pine`:23835, `_bio_tree`:23838, `_bio_big_tree`:23848, `_bio_rock`:23853, `_bio_pond`:23856, `_bio_particles`:23860, `_bio_mist`:23888, `_bio_mini_dome`:23917

## 23924-24331  the four layouts

`_bio_winter`:23925, `_bio_spring`:24017, `_bio_summer`:24142, `_bio_autumn`:24226

## 24332-24602  animals

`_bio_spawn`:24333, `_bio_load_animal`:24405, `_bio_make_quad`:24426, `_bio_load_bird`:24503, `_bio_make_penguin`:24523, `_bio_make_bird`:24545, `_bio_make_flamingo`:24569, `_bio_make_butterfly`:24590

## 24603-24752  animation, spotting and rewards

`_bio_stuck_check`:24608, `_biosphere_tick`:24626, `_bio_animate`:24653, `_bio_spot_check`:24733, `_bio_spotted`:24745, `_smoke_biosphere`:24749

## 24753-25277  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24840, `_wear_piece`:24843, `_wear_mat`:24866, `_person_index`:24882, `_dress`:24905, `_smoke_style`:25018, `_style_shots`:25169, `_npc_look`:25241

## 25278-25431  your look: apply, save, share

`_look_clean`:25282, `_look_pack`:25297, `_owns`:25303, `_apply_look`:25308, `_relic_model`:25319, `_fc_mesh_mat`:25384, `_relic_refresh`:25387, `_relic_tick`:25401, `_peer_style`:25412

## 25432-25859  stores and the wardrobe

`_style_today`:25451, `_style_items`:25454, `_style_cat`:25462, `_style_price`:25465, `_style_deal`:25479, `_style_price_base`:25492, `_relic_stock`:25499, `_build_style_panel`:25511, `_open_store`:25551, `_open_wardrobe`:25570, `_style_close`:25573, `_style_finish`:25577, `_sync_old_avatar`:25592, `_style_tabs_for`:25599, `_refresh_style`:25604, `_style_body_rows`:25755, `_style_set_tab`:25772, `_style_step`:25776, `_style_color`:25781, `_style_pick`:25786, `_style_buy`:25821, `_ach_relics_check`:25843, `_style_face_camera`:25848

## 25860-26327  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25896, `_ga_text`:25902, `_ga_box`:25919, `_build_galleria`:25935, `_ga_inner_tick`:26076, `_ga_shell`:26092, `_ga_inside`:26142, `_bio_cyl_col_on`:26145, `_ga_models`:26157, `_ga_lbox`:26172, `_ga_ltext`:26186, `_ga_store`:26193, `_bio_cafe_on`:26295, `_ga_mannequins`:26303

## 26328-26479  featured outfits and the Sky Run

`_ga_featured_look`:26341, `_build_ga_fun`:26362, `_ga_fun_tick`:26407, `_sky_finish`:26434, `_extra_near`:26453, `_extra_open`:26462, `_store_near`:26471

## 26480-26576  v0.41: THE SKY GARDEN

`_sg_now`:26534, `_sg_progress`:26537, `_sg_time`:26543, `_sg_stock`:26550, `_sg_mut_roll`:26565

## 26577-26714  building

`_sg_box`:26578, `_sg_text`:26584, `_build_sky_garden`:26598, `_sg_seed_spot`:26709, `_sg_codex_spot`:26712

## 26715-26895  plants

`_sg_plant_model`:26716, `_sg_refresh_all`:26821, `_sg_refresh`:26825, `_sky_garden_tick`:26861, `_sg_ready_count`:26880, `_sg_boot_note`:26887

## 26896-27015  interacting

`_sg_near`:26897, `_sg_button_text`:26920, `_sg_value`:26933, `_sg_interact`:26937, `_sg_buy`:26953, `_sg_plant`:26975, `_sg_harvest`:26986

## 27016-27259  the garden screen

`_build_sg_panel`:27017, `_sg_open`:27052, `_sg_close`:27061, `_sg_row`:27065, `_sg_refresh_panel`:27080, `_sg_pick_buy`:27125, `_sg_pick_plant`:27129, `_smoke_car_barriers`:27135, `_smoke_sky_garden`:27176

## 27260-27298  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:27291, `_pass_day`:27294

## 27299-27330  album

`_album_pages`:27300, `_album_claim`:27315

## 27331-27382  season

`_season_index`:27332, `_season_tick`:27335, `_season_xp`:27344, `_season_tier`:27347, `_season_reward`:27350, `_season_claim`:27364

## 27383-27390  Harbor Night

`_harbor_night`:27384

## 27391-27422  check-in calendar

`_cal_tick`:27392

## 27423-27599  the panel

`_build_hp_panel`:27424, `_open_pass`:27459, `_hp_open`:27462, `_hp_close`:27469, `_hp_row`:27473, `_hp_bar`:27488, `_hp_refresh`:27492, `_smoke_pass`:27537

## 27600-27838  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27604, `_cash_pill_tick`:27612, `_build_lb`:27650, `_open_lb`:27696, `_close_lb`:27704, `_lb_pick`:27708, `_lb_headers`:27713, `_lb_url`:27717, `_lb_me`:27720, `_lb_level`:27725, `_lb_test_run`:27735, `_lb_tick`:27742, `_lb_upload`:27750, `_lb_fetch`:27760, `_lb_got`:27768, `_lb_value`:27781, `_lb_refresh_ui`:27792

## 27839-28437  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27864, `_market_near`:27943, `_build_gear`:27953, `_gear_piece`:27961, `_pet_m`:28006, `_pet_eyes`:28020, `_build_pet`:28027, `_pet_gild`:28168, `_pet_nose`:28192, `_pet_anim`:28195, `_market_apply`:28206, `_market_tick`:28230, `_build_market_panel`:28255, `_open_market`:28281, `_close_market`:28288, `_refresh_market`:28292, `_market_pick`:28350, `_toggle_board`:28391, `_board_tick`:28401

## 28438-28682  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28470, `_ds_label`:28489, `_build_display`:28503, `_ds_got`:28583, `_ds_sorted`:28592, `_ds_render_board`:28606, `_ds_render_news`:28632, `_display_tick`:28653

## 28683-28861  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28700, `_toggle_streamer`:28787, `_streamer_badge_tap`:28803, `_streamer_tick`:28807

## 28862-28898  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28868, `_car_back`:28875, `_car_park_tick`:28882

## 28899-28995  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28903, `_bus_eta`:28957, `_bus_displays_tick`:28973

## 28996-29287  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:29014, `_treasure_pick`:29017, `_treasure_spot`:29026, `_treasure_district`:29030, `_treasure_clue`:29042, `_treasure_prop`:29055, `_tp_part`:29058, `_tp_sphere`:29068, `_tp_cyl`:29076, `_treasure_prop_side`:29085, `_build_treasure_props`:29097, `_build_treasure`:29141, `_treasure_dir_char`:29210, `_treasure_tick`:29219, `_treasure_claim`:29273

## 29288-29388  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:29289, `_halo_mat`:29321, `_smoke_treasure`:29346

## 29389-29712  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29410, `_fm_send`:29413, `_fm_area`:29419, `_fm_glow_mesh`:29435, `_fm_block_reason`:29453, `_fm_start`:29465, `_fm_announce`:29493, `_fm_finish`:29496, `_fm_msg`:29514, `_fm_check_paid`:29565, `_fm_tick`:29583, `_smoke_findme`:29639

## 29713-29823  v0.24.2: road map (for moving people off the road)

`_floor_note`:29719, `_floor_disc`:29733, `_floor_top`:29742, `_ground_at`:29760, `_note_road`:29778, `_on_road`:29785, `_ped_curb`:29795, `_curb_spot`:29805

## 29824-30119  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29846, `_ex_grid`:29854, `_ex_lamps`:29889, `_ex_umbrella`:29912, `_ex_yards`:29919, `_build_expansion`:29934, `_expand_shots`:30097

## 30120-30314  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:30161, `_v27_near_cross`:30253, `_v27_near_any_road`:30260, `_v27_in_district`:30266, `_sea_tick`:30280, `_sea_tow`:30299

## 30315-30982  Harbor Loop sky train

`_sky_build_path`:30366, `_sky_pos`:30407, `_sky_dir`:30421, `_sky_project`:30426, `_sky_trip_time`:30445, `_sky_trip_dist`:30451, `_sky_now`:30462, `_sky_state`:30465, `_sky_time_at_station`:30480, `_sky_next_arrival`:30487, `_build_skytrain`:30500, `_sky_make_car`:30652, `_sky_skin`:30689, `_sky_place_trains`:30709, `_sky_build_station`:30728, `_sky_near`:30793, `_sky_fmt`:30802, `_sky_enter`:30806, `_sky_leave_platform`:30824, `_sky_board`:30834, `_sky_alight`:30848, `_sky_action`:30862, `_sky_tick`:30879, `_sky_camera`:30919, `_tour_today`:30935, `_tour_stamp`:30938, `_sky_hud`:30961

## 30983-31366  Day and night

`_toggle_weather`:31066, `_refresh_weather_button`:31072, `_game_hour`:31078, `_day_key`:31090, `_night_setup`:31105, `_night_scan_mesh`:31195, `_daynight_tick`:31220, `_daynight_apply`:31230, `_daynight_lights`:31351, `_cycle_day_mode`:31356, `_refresh_time_button`:31363

## 31367-32004  v0.27 smoke test and screenshots

`_smoke_v27`:31368, `_city_shots`:31573

## 32005-32421  v0.27: Harbor International Airport (north of the city)

`_build_airport`:32039, `_ap_plane`:32215, `_ap_truck`:32235, `_ap_baggage_train`:32276, `_ap_loop_pos`:32289, `_ap_loop_len`:32305, `_ap_flight_at`:32311, `_ap_tick`:32335, `_airport_ped_plan`:32358, `_smoke_airport`:32378

## 32422-32935  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32436, `_nav_spot`:32443, `_nav_idx`:32447, `_nav_pos`:32454, `_nav_blocked`:32458, `_nav_nearest_free`:32468, `_nav_bfs`:32496, `_nav_build`:32540, `_stroller`:32611, `_stroll_place`:32627, `_stroll_next`:32648, `_nav_clear_line`:32682, `_stroll_aim`:32693, `_strollers_tick`:32725, `_smoke_strollers`:32820

## 32936-33096  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32971, `_dir_fmt`:32974, `_signpost_spot`:32977, `_build_signposts`:32994

## 33097-33193  the Directions panel and chip

`_build_dir_panel`:33098, `_open_dir`:33140, `_dir_close`:33149, `_dir_pick`:33153, `_dir_stop`:33158, `_dir_stop_and_close`:33163, `_dir_tick`:33167

## 33194-33735  v0.44: Grand Central

`_gc_mesh`:33223, `_gc_mat`:33256, `_gc_glass`:33265, `_gb`:33275, `_gb_solid`:33281, `_gb_flush`:33285, `_gc_tree`:33315, `_gc_text`:33320, `_gc_planter`:33335, `_gc_kiosk`:33341, `_goods_color`:33371, `_goods_mat`:33374, `_kiosk_goods`:33378, `_build_grand_central`:33456, `_build_gc_towers`:33624, `_gc_tick`:33719

## 33736-34027  v0.44: filling the empty land

`_loft`:33753, `_fill_clear`:33795, `_build_fill`:33805, `_hg_in_lake`:33853, `_hg_path`:33857, `_floor_note_rot`:33865, `_build_gardens`:33873, `_build_fan_plaza`:33983

## 34028-34062  v0.45: hover car underglow

`_car_underglow`:34031

## 34063-34227  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:34064

## 34228-34259  v0.47: street stalls downtown

`_build_street_stalls`:34232, `_cull_people_in`:34252

## 34260-34358  v0.48: places that open as you level up

`_place_lock_of`:34273, `_place_root`:34279, `_place_unlocked`:34282, `_build_place_signs`:34290, `_places_refresh`:34335, `_places_tick`:34352

## 34359-34403  v0.50: city careers

`_career_rank_name`:34384, `_career_mult`:34387, `_career_block_reason`:34392, `_career_start`:34395, `_career_end`:34400

## 34404-34454  v0.52: careers as clear job loops

`_cid`:34431, `_career_target`:34445, `_career_tick`:34452

## 34455-34462  taxi

`_taxi_meter`:34456

## 34463-34466  paramedic

(no functions)

## 34467-34471  police

`_career_chase_over`:34469

## 34472-34477  firefighter

`_fire_aimed`:34473

## 34478-34487  the step bar

`_career_bar_text`:34481, `_career_hud`:34485

## 34488-34514  cut scenes

`_cs_skip`:34506

## 34515-34519  siren

(no functions)

## 34520-34531  the Careers panel

`_build_career_panel`:34521, `_open_careers`:34524, `_career_close`:34528

## 34532-34955  v0.50: homes

`_home_door_spots`:34572, `_build_homes`:34587, `_home_labels`:34616, `_home_door_near`:34625, `_home_origin`:34634, `_home_slot_near`:34637, `_home_exit_near`:34648, `_home_btn`:34655, `_home_interact`:34668, `_home_buy`:34687, `_home_default_layout`:34701, `_home_enter`:34709, `_home_leave`:34729, `_hm`:34737, `_home_build_room`:34756, `_home_refresh_room`:34865, `_furni_build`:34879

## 34956-35291  decorating

`_build_home_panels`:34957, `_open_homes`:35002, `_home_row_go`:35012, `_home_panel_close`:35032, `_deco_open`:35036, `_deco_pick`:35059, `_smoke_careers_homes`:35082

## 35292-35426  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:35296, `_home_slots`:35304, `_home_ring`:35331, `_furni_cat`:35337, `_home_fix_layout`:35343, `_home_build_layout`:35371

## 35427-35860  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35490, `_ch_homes`:35496, `_ch_step_text`:35503, `_ch_step_done`:35514, `_ch_target`:35528, `_ch_finish_chapter`:35537, `_chapters_tick`:35559, `_hud_top_stack`:35599, `_build_chapters_ui`:35629, `_chapters_restart_ask`:35671, `_chapters_restart`:35674, `_chapters_text`:35684, `_open_chapters`:35704, `_chapters_close`:35711, `_smoke_chapters`:35715, `_step_sound`:35836

## 35861-35899  v0.51.1: join and leave messages

`_announce_join`:35868, `_announce_already_here`:35887, `_announce_leave`:35895

## 35900-36164  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35916, `_shot_tick`:35922, `_draw_shot_icon`:35954, `_shot_enter`:35963, `_shot_exit`:35977, `_shot_release_controls`:35989, `_shot_stick_zone`:35996, `_shot_input`:35999, `_smoke_photo`:36071

## 36165-36463  v0.51.3: stream joiners

`_viewer_count`:36185, `_stream_join_check`:36191, `_stream_join_start`:36198, `_sj_streamer`:36215, `_stream_join_tick`:36224, `_stream_join_land`:36248, `_sj_welcome`:36264, `_smoke_stream_join`:36298, `_career_shot`:36381

## 36464-36580  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36468, `_st_restore`:36506, `_smoke_streamer_clean`:36527, `_world_bio_passport`:36578

