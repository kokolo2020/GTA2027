# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-683  Core (unlabelled)

`_symbol_font`:305, `_ready`:317, `_surf_texture`:626, `_surface_material`:648

## 684-756  v0.34.6: futuristic towers for the old city

`_future_tower`:688

## 757-835  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:764, `_skin_common`:799, `_future_wall`:807, `_future_roof`:821, `_future_pave`:829

## 836-896  v0.34.4: futuristic road surface

`_road_textures`:843, `_future_road`:877

## 897-2105  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:916, `_real_tex`:957, `_real_setup`:965, `_real_kind`:986, `_realify`:992, `_real_glass`:1029, `_make_window_textures`:1049, `_material`:1082, `_box`:1107, `_sign`:1129, `_build_world`:1141, `_future_kiosk`:1252, `_build_collectibles`:1278, `_auto_collect_tick`:1311, `_find_count`:1332, `_nearest_find`:1339, `_destination`:1353, `_toggle_activity`:1389, `_collect_find`:1418, `_owned_count`:1433, `_ridge_open`:1440, `_ridge_count`:1444, `_nearest_ridge`:1451, `_apply_car`:1465, `_tune_level`:1495, `_tune_cost`:1498, `_car_stats`:1504, `_buy_tune`:1511, `_open_tune`:1532, `_back_to_garage`:1538, `_refresh_tune`:1542, `_bay_open`:1553, `_area_open`:1556, `_bay_count`:1559, `_nearest_bay`:1566, `_build_bay`:1580, `_check_bay`:1633, `_discover_bay`:1646, `_north_count`:1659, `_north_open`:1666, `_nearest_north`:1669, `_check_north`:1683, `_discover_north`:1696, `_prop`:1709, `_collider`:1723, `_first_mesh`:1733, `_scatter`:1742, `_prop_stretch`:1776, `_north_token`:1785, `_nm_roads`:1812, `_prop_big`:1827, `_nm_near_cross`:1843, `_build_north`:1850, `_build_nm_blocks`:1967, `_build_north_landscape`:2052, `_nm_free`:2079, `_build_landscape`:2089

## 2106-2604  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2107, `_online_toggle`:2121, `_online_autostart`:2147, `_online_connect`:2166, `_online_stop`:2173, `_online_next_ref`:2184, `_online_send`:2188, `_online_join_frame`:2192, `_online_pos_frame`:2195, `_online_tick`:2204, `_online_handle`:2245, `_online_clean_name`:2305, `_online_peer_update`:2314, `_online_make_peer`:2384, `_peer_look`:2425, `_online_tint`:2482, `_paint_mat`:2498, `_online_update_peers`:2510, `_online_clear_peers`:2590, `_online_refresh_button`:2595

## 2605-2777  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2685, `_marina_count`:2688, `_nearest_marina`:2695, `_check_marina`:2709, `_discover_marina`:2722, `_shop_available`:2735, `_nearest_shop`:2738, `_premium_cars`:2746, `_glass`:2753, `_shop_building`:2759, `_shop_pad`:2769

## 2778-3297  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2779, `_bus_last`:2782, `_build_bus`:2785, `_bus_boxes`:2812, `_bus_skin`:2822, `_bus_side`:2835, `_bus_reset`:2838, `_bus_text`:2847, `_bus_tick`:2852, `_bus_near`:2892, `_bus_board`:2903, `_bus_alight`:2918, `_build_marina`:2932, `_set_hat`:3042, `_build_hat`:3045, `_cyl`:3110, `_hat_part`:3119, `_apply_avatar`:3128, `_shop_count`:3140, `_shop_open`:3150, `_shop_step`:3168, `_shop_close`:3174, `_owned_text`:3187, `_refresh_shop`:3190, `_shop_action`:3243, `_journal_flip`:3294

## 3298-3352  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3309, `_xp`:3312, `_level_for`:3319, `_level`:3327, `_level_text`:3330, `_check_level`:3340

## 3353-3455  v0.11.0: online police vs thief

`_orole_ready`:3354, `_orole_start`:3357, `_orole_end`:3384, `_orole_tick`:3393

## 3456-4404  v0.10.0: chase mode (offline)

`_chase_open`:3457, `_chase_clear`:3462, `_chase_make_unit`:3476, `_chase_spawn_point`:3506, `_chase_start`:3515, `_chase_end`:3551, `_chase_steer`:3570, `_chase_roadblock`:3606, `_chase_heli_build`:3651, `_chase_extras`:3677, `_chase_tick`:3704, `_start_trial`:3768, `_cancel_trial`:3795, `_check_trial`:3800, `_finish_trial`:3817, `_trial_count`:3833, `_open_trials`:3840, `_refresh_trials`:3844, `_update_gate`:3856, `_slab`:3874, `_build_ridge`:3892, `_check_ridge`:3960, `_discover`:3973, `_mission_progress`:3987, `_check_missions`:4049, `_open_garage`:4060, `_open_journal`:4065, `_close_sub`:4070, `_bar`:4073, `_refresh_garage`:4077, `_garage_step`:4102, `_garage_action`:4106, `_refresh_journal`:4126, `_visited_shops`:4159, `_build_panels`:4166, `_build_player`:4326, `_build_car`:4364, `_try_model`:4393

## 4405-5091  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4406, `_kshader`:4480, `_ksync`:4486, `_kskin`:4501, `_make_kperson`:4507, `_hat_y`:4571, `_sit_drop`:4574, `_kplay`:4577, `_kpeople_tick`:4587, `_pose_person`:4616, `_pose_limbs`:4633, `_person_lift`:4695, `_snap_crowd_feet`:4708, `_people_life_tick`:4724, `_life_one`:4761, `_cull_person`:4771, `_recolor_car_model`:4779, `_apply_car_model`:4793, `_landmark`:4813, `_label`:4823, `_button`:4830, `_panel`:4842, `_build_hud`:4852

## 5092-5210  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5098, `_menu_tab`:5104, `_watch_tick`:5127, `_watch_count`:5169, `_online_pill_tap`:5176, `_online_pill_tick`:5182, `online_config_ok`:5208

## 5211-5248  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5214, `_offroad`:5220, `_ground_near`:5233, `_collectibles_on_road`:5240

## 5249-5388  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5261, `_build_quest_offer`:5265, `_quest_offer_tick`:5295, `_quest_auto_pick`:5345, `_quest_accept`:5360, `_quest_decline`:5374, `_quest_stop`:5380

## 5389-5756  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5413, `_holo_material`:5422, `_build_future`:5430, `_build_neon`:5444, `_model_profile`:5513, `_model_body_box`:5536, `_build_holograms`:5550, `_holo_tick`:5600, `_build_sky_traffic`:5617, `_sky_hover_car`:5635, `_sky_drone`:5682, `_sky_traffic_tick`:5726, `_future_lights`:5745

## 5757-6256  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5816, `_crew_col`:5824, `_peer_crewmate`:5827, `_set_ring_color`:5830, `_level_color`:5857, `_tier_color`:5870, `_my_ach_tier`:5873, `_style_ring`:5880, `_social_peer_extras`:5928, `_social_tag`:5942, `_my_tag_extra`:5954, `_soc_send`:5967, `_social_msg`:5982, `_social_accept`:6021, `_social_go`:6042, `_soc_friend`:6061, `_soc_invite`:6068, `_soc_goto`:6073, `_soc_high_five`:6081, `_soc_gift`:6101, `_soc_crew_invite`:6118, `_gift_day_check`:6125, `_crew_create`:6131, `_crew_cycle_color`:6141, `_crew_leave`:6146, `_crew_mate_near`:6154, `_crew_board`:6162, `_build_social`:6181, `_social_online`:6243, `_open_social`:6247, `_close_social`:6253

## 6257-6507  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6260, `_track_pos`:6269, `_social_row_button`:6280, `_refresh_social`:6287, `_on_dance_floor`:6349, `_toggle_dance`:6352, `_build_dance_floor`:6360, `_social_tick`:6386, `_photo`:6458

## 6508-7003  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6530, `_game_state`:6538, `_build_arcade`:6550, `_c4_empty`:6601, `_c4_drop_row`:6607, `_c4_winner`:6613, `_c4_bot_move`:6634, `_c4_code`:6663, `_c4_ready`:6669, `_c4_tap`:6672, `_c4_check`:6693, `_c4_tick`:6717, `_rx_ready`:6744, `_rx_start`:6747, `_rx_tap`:6761, `_rx_send_time`:6786, `_rx_resolve`:6793, `_rx_tick`:6819, `_mem_start`:6834, `_mem_tap`:6850, `_mem_finish`:6865, `_mem_tick`:6881, `_mem_board_text`:6888, `_build_arcade_panel`:6899, `_refresh_arcade_panel`:6942

## 7004-7297  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7067, `_quiz_slot`:7070, `_quiz_question`:7080, `_quiz_bot_score`:7109, `_in_quiz`:7118, `_build_quiz`:7121, `_quiz_answer`:7191, `_quiz_msg`:7204, `_quiz_board`:7212, `_quiz_tick`:7222, `_quiz_refresh`:7264

## 7298-9005  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7469, `_sites_found`:7472, `_sites_total`:7475, `_bits`:7478, `_ach_value`:7485, `_ach_tick`:7540, `_ach_check`:7565, `_ach_by_id`:7601, `_ach_msg`:7607, `_build_ach`:7620, `_ach_show`:7651, `_open_ach`:7671, `_close_ach`:7677, `_refresh_ach`:7681, `_ach_num`:7712, `_minimap_tap`:7715, `_menu_go`:7722, `_menu_stay`:7727, `_menu_call_car`:7731, `_toggle_clean_hud`:7737, `_go_raid`:7743, `_go_my_world`:7747, `_go_work`:7751, `_toggle_fx`:7755, `_show_profile`:7767, `_refresh_menu_buttons`:7777, `_clean_hud_tick`:7791, `_draw_joystick`:7832, `_input`:7837, `_touch_text_focus`:7940, `_stick_zone`:7962, `_notification`:7966, `_physics_process`:7983, `_follow_camera`:8139, `_follow_walk_camera`:8181, `_interact`:8204, `_refresh_hud`:8366, `_open_panel`:8495, `_layout_panels`:8525, `_toggle_menu`:8552, `_rescue`:8598, `_cash_note`:8632, `_show_cash_log`:8650, `_show_toast`:8667, `_save_progress`:8671, `_load_progress`:8780

## 9006-12200  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9007, `_radio_voice`:9010, `_radio_make`:9043, `_radio_set`:9114, `_radio_play`:9136, `_radio_next`:9141, `_radio_talk_line`:9145, `_radio_caption`:9166, `_radio_refresh`:9174, `_process`:9187, `_build_peds`:9238, `_update_peds`:9349, `_update_ped`:9368, `_smoke_test`:9422, `_smoke_chase`:10075, `_smoke_orole`:10108, `_smoke_levels`:10137, `_smoke_bus`:10178, `_smoke_chase_extras`:10263, `_smoke_marina`:10291, `_blocked_at`:10393, `_blocker`:10408, `_on_screen`:10421, `_wait_radio`:10426, `_smoke_radio_peds`:10433, `_smoke_typed_chat`:10503, `_smoke_chat_touch`:10522, `_smoke_cafe`:10543, `_smoke_boutique`:10569, `_smoke_models`:10597, `_smoke_garage_ridge`:10621, `_save_shot`:10997, `_sky_shots`:11007, `_pet_shots`:11036, `_tracker_shots`:11071, `_infected_shots`:11105, `_dayrun_shots`:11156, `_barista_shots`:11235, `_jobs_shots`:11270, `_myworld_shots`:11352, `_raid_shots`:11430, `_exotic_shots`:11534, `_legend_shots`:11559, `star_ok_check`:11617, `_boss_shots`:11621, `_paris_shots`:11718, `_people_shots`:11948, `_shots`:11989, `_shot_car`:12183, `_capture_preview`:12193

## 12201-12849  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12268, `_downtown_count`:12271, `_nearest_downtown`:12278, `_check_downtown`:12292, `_discover_downtown`:12305, `_box_batch`:12319, `_model_batch`:12339, `_cut_ranges`:12393, `_dt_ranges`:12405, `_dt_has`:12412, `_dt_near_cross`:12418, `_place`:12424, `_signal_pole`:12435, `_cyl_batch`:12454, `_city_signals`:12478, `_ensure_light_mats`:12529, `_city_lamps`:12539, `_build_downtown`:12583, `_dt_block`:12783, `_downtown_token`:12789, `_build_park`:12806, `_build_plaza`:12835

## 12850-12953  old city and Bay details

`_build_city_detail`:12851

## 12954-13363  traffic

`_build_traffic`:12955, `_path_sample`:13050, `_light_look`:13064, `_light_green`:13072, `_traffic_place`:13076, `_traffic_blocked_by`:13088, `_traffic_tick`:13100, `_smoke_downtown`:13206, `_skyline_shot`:13318, `_skyline_shots`:13326

## 13364-13732  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13410, `_web_scale`:13473, `_web_fps_tick`:13483, `_world_to_uv`:13508, `_map_angle`:13511, `_build_minimap`:13519, `_open_map`:13592, `_close_map`:13603, `_mini_point`:13610, `_site_markers`:13614, `_draw_arrow`:13646, `_draw_minimap`:13653, `_draw_full_map`:13700, `_minimap_tick`:13725

## 13733-14013  camera views

`_build_view_controls`:13734, `_sky_grade`:13776, `_cycle_view`:13791, `_apply_view`:13801, `_hide_labels`:13845, `_unfade`:13851, `_bake_map`:13857, `_shot_stats`:13907, `_view_shots`:13910, `_smoke_views`:13951

## 14014-14261  v0.17.0: level-up celebration

`_build_level_fx`:14025, `_draw_level_rays`:14062, `_level_fx_tick`:14072, `_level_sound`:14077, `_fx_material`:14119, `_level_up_fx`:14127, `_smoke_level_fx`:14228, `_levelup_shots`:14237

## 14262-14383  v0.18.0: walk-in stadium

`_collider_yaw`:14267, `_build_stadium_walls`:14278, `_look`:14306, `_smoke_stadium_eye`:14315, `_stadium_shots`:14353

## 14384-14554  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14408, `_arrow_mesh`:14420, `_build_guidance`:14443, `_guide_target`:14468, `_guidance_tick`:14506, `_draw_hud_arrow`:14532

## 14555-14740  checkpoints

`_build_checkpoints`:14556, `_refresh_checkpoints`:14601, `_check_checkpoints`:14607, `_activate_checkpoint`:14617, `_checkpoint_spawn`:14638, `_spawn_at_checkpoint`:14643, `_draw_checkpoint_icon`:14659, `_smoke_guidance_checkpoints`:14665, `_guide_shots`:14715

## 14741-15019  v0.18.0: Harbor Dome social hub

`_hub_seat`:14799, `_build_hub`:14803

## 15020-15070  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15021, `_xm_mesh`:15030, `_xm_tree`:15038

## 15071-15394  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15074, `_gt_surface`:15089, `_xm_grand_tree`:15099, `_lux_mat`:15214, `_lux_part`:15230, `_lux_box`:15233, `_lux_cyl`:15238, `_lux_ball`:15246, `_lux_new`:15254, `_lux_commit`:15259, `_lux_sofa_mesh`:15263, `_lux_chair_mesh`:15293, `_lux_table_mesh`:15313, `_lux_pouf_mesh`:15328, `_lux_batch`:15343, `_hub_christmas`:15359

## 15395-15550  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15396

## 15551-15799  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15554, `_vx_cyl`:15561, `_vx_ball`:15569, `_vx_ring`:15577, `_hub_polish`:15585, `_hub_gate`:15608, `_hub_vip`:15670, `_hub_glass`:15783

## 15800-16014  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15801, `_build_hub_bots`:15826, `_seat_of`:15857, `_bubble`:15867, `_emote`:15923, `_hub_people_tick`:15937

## 16015-16133  seats

`_seat_taken`:16016, `_nearest_seat`:16024, `_seat_label`:16036, `_sit`:16052, `_stand_up`:16096, `_seated_tick`:16115

## 16134-16290  game panel

`_build_game_panel`:16135, `_open_game_panel`:16190, `_refresh_game_panel`:16209, `_play_robot`:16254, `_peer_at`:16268, `_opponent_name`:16275, `_pay`:16283

## 16291-16411  tic-tac-toe

`_ttt_ready`:16294, `_ttt_winner`:16300, `_ttt_bot_move`:16310, `_ttt_tap`:16336, `_ttt_code`:16356, `_ttt_check`:16362, `_ttt_tick`:16385

## 16412-16463  rock paper scissors

`_rps_ready`:16413, `_rps_pick`:16419, `_rps_resolve`:16437, `_rps_tick`:16461

## 16464-16546  online table messages

`_online_game_send`:16465, `_hub_game_msg`:16471

## 16547-16622  comedy show

`_joke_start`:16548, `_joke_tick`:16560, `_speak`:16586, `_play_rimshot`:16595

## 16623-17523  quick chat and emotes

`_build_chat`:16646, `_chat_toggle_to`:16763, `_chat_log_add`:16771, `_chat_area`:16777, `_chat_near_count`:16795, `_chat_tick`:16804, `_toggle_chat`:16853, `_chat_fit`:16868, `_chat_clean`:16874, `_chat_wrap`:16891, `_chat_send_text`:16913, `_typing`:16936, `_say`:16939, `_do_emote`:16955, `_smoke_hub`:16964, `_chat_shots`:17138, `_cafe_shots`:17163, `_shop_shots`:17211, `_car_shots`:17260, `_outfit_shots`:17291, `_hub_shots`:17339, `_sg_on_terrace`:17474, `_people_only`:17477, `_people_only_keep_cars_out`:17481, `_car_barrier`:17493, `_hub_keep_cars_out`:17507

## 17524-17689  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17533, `_feed_add`:17542, `_feed_render`:17548, `_feed_tick`:17576, `_online_event_send`:17585, `_at_pvp_table`:17592, `_game_name`:17599, `_send_lfp`:17602, `_lfp_msg`:17619, `_accept_invite`:17640

## 17690-17931  v0.18.2: nickname and HUD relayout

`_nick_rude`:17702, `_clean_nick`:17717, `_build_nick_panel`:17729, `_open_nick`:17767, `_random_nick`:17776, `_save_nick`:17782, `_close_nick`:17801, `_refresh_nick_button`:17810, `_relayout_hud`:17814, `_smoke_nick`:17851, `_nick_shots`:17883, `_smoke_sites_reachable`:17901

## 17932-18219  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17958, `_nearest_civic`:17965, `_check_civic`:17979, `_discover_civic`:17992, `_civ_ranges`:18005, `_civ_has`:18019, `_civ_near_cross`:18025, `_build_civic`:18031, `_civic_token`:18157, `_civic_shots`:18174, `_hub_focus`:18196

## 18220-18329  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18291, `_in_rw_lot`:18294, `_box_batch_rot`:18297, `_multi_collider`:18315

## 18330-18657  circuit geometry

`_cr_point`:18331, `_rw_build_path`:18345, `_rw_dir`:18373, `_rw_bend`:18378, `_ribbon`:18384, `_rw_band`:18404, `_rw_keepout`:18422, `_build_raceway`:18431, `_build_rw_parking`:18465, `_build_rw_pits`:18510, `_build_rw_track`:18547, `_build_rw_trackside`:18588

## 18658-18755  race car rental

`_model_key`:18659, `_race_car_start`:18662, `_tint_ghost`:18700, `_race_car_end`:18713, `_race_keep_cars_out`:18738

## 18756-18770  speed effects

`_eff_max`:18757, `_eff_accel`:18768

## 18771-18821  track helpers

`_rw_seg_progress`:18772, `_rw_track_dist`:18792, `_rw_point_dist`:18803, `_rw_player_progress`:18810, `_rw_target`:18816

## 18822-19058  events

`_rec_stop`:18823, `_rw_place`:18839, `_rw_grid_pos`:18846, `_rw_start`:18851, `_rw_spawn_ai`:18883, `_rw_ai_place`:18907, `_rw_tick`:18918, `_rw_ai_tick`:18971, `_rw_lap_done`:19013, `_rw_finish`:19025, `_rw_fmt`:19056

## 19059-19111  boosters and spikes

`_rw_buy`:19060, `_rw_use_boost`:19078, `_rw_use_spike`:19086, `_rw_drop_spike_at`:19097

## 19112-19169  online races

`_race_msg`:19113, `_join_race`:19135

## 19170-19525  raceway panel, HUD, board

`_build_raceway_ui`:19171, `_rw_layout`:19231, `_rw_open`:19238, `_rw_close`:19244, `_rw_refresh_panel`:19248, `_rw_refresh_board`:19261, `_rw_hud`:19273, `_peer_car_model`:19297, `_smoke_raceway`:19307, `_race_shots`:19488

## 19526-19733  v0.22.0: Call Car

`_call_block_reason`:19532, `_call_spot`:19549, `_call_car`:19580, `_play_horn`:19604, `_smoke_follow_call`:19628, `_follow_shots`:19701

## 19734-20207  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19765, `_walk_speed`:19775, `_place_portal_button`:19781, `_portal_pressed`:19788, `_build_travel`:19796, `_toggle_run`:19901, `_refresh_run`:19905, `_hud_v23_tick`:19913, `_travel_block_reason`:19945, `_travel_open`:19965, `_open_travel`:19971, `_open_worlds`:19977, `_open_case`:19983, `_case_step`:19995, `_case_refresh`:19999, `_case_submit`:20003, `_close_case`:20012, `_sky_go`:20016, `_close_worlds`:20026, `_refresh_worlds`:20030, `_world_go`:20036, `_close_travel`:20043, `_refresh_travel`:20047, `_travel_to`:20055, `_smoke_travel`:20082, `_v23_shots`:20120

## 20208-20281  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20215, `_qr_button`:20230, `_qr_layout`:20269, `_smoke_qr`:20275

## 20282-20718  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20302, `_open_crate`:20318, `_build_crate_ui`:20335, `_crate_pick`:20422, `_crate_reveal`:20445, `_crate_draw_car`:20472, `_crate_confetti`:20491, `_crate_sound`:20516, `_crate_drive`:20542, `_feed_add_system`:20572, `_smoke_crate`:20575, `_crate_shots`:20623

## 20719-21210  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20760, `_quick_today`:20765, `_quick_is_done`:20768, `_quick_left`:20771, `_quick_next`:20778, `_quick_fix_target`:20791, `_quick_daily_check`:20805, `_quick_complete`:20819, `_quick_side`:20853, `_build_quick_props`:20871, `_daily_shots`:21023, `_quick_props_refresh`:21065, `_quick_fx`:21069, `_play_coin`:21085, `_smoke_quick`:21102

## 21211-21361  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21220, `_quest_nearby`:21275, `_open_quests`:21282, `_close_quests`:21289, `_refresh_quests`:21293, `_quest_pick`:21319, `_quest_mode`:21333, `_smoke_quests`:21336

## 21362-21396  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21366, `_my_tag_tick`:21369

## 21397-21711  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21414, `_fc_torus`:21424, `_fc_pearl`:21432, `_fc_chrome`:21442, `_fc_glass`:21451, `_fc_glow`:21461, `_fc_ghost`:21470, `_fc_holo`:21482, `_fc_mesh`:21492, `_fc_sphere`:21512, `_fc_capsule`:21520, `_fc_cone`:21528, `_build_food_court`:21537, `_food_court_tick`:21691

## 21712-22033  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21741, `_cm_bench`:21757, `_build_commons`:21770, `_commons_tick`:21992

## 22034-22348  v0.36: the daily puzzle

`_pz_today`:22057, `_pz_new`:22060, `_pz_neighbours`:22105, `_pz_flip`:22115, `_pz_done`:22120, `_pz_tap`:22128, `_pz_win`:22144, `_pz_reset`:22165, `_puzzle_near`:22169, `_open_puzzle`:22174, `_close_puzzle`:22182, `_pz_refresh_sign`:22186, `_build_puzzle_panel`:22194, `_pz_draw`:22225, `_smoke_chat`:22266, `_smoke_feet`:22304, `_smoke_commons`:22325

## 22349-22537  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22411, `_bio_theta`:22415, `_bio_sec_n`:22420, `_bio_sec_of`:22423, `_bio_pt`:22426, `_bio_lp`:22431, `_bio_la`:22435, `_bio_dir`:22439, `_bio_hex_r`:22442, `_bio_apo`:22447, `_bio_open_angles`:22453, `_bio_si`:22463, `_bm`:22469, `_bsph`:22474, `_blow`:22477, `_bcone`:22488, `_bbox`:22491, `_bp`:22494, `_bq`:22499, `_bio_glass_mat`:22503, `_bio_water_mat`:22516, `_bio_mat`:22528

## 22538-22910  building blocks

`_bio_inst`:22539, `_bio_add`:22545, `_bio_model`:22548, `_bio_nature_mesh`:22554, `_bio_flush`:22588, `_bio_bar`:22623, `_bio_slab`:22636, `_bio_body`:22651, `_bio_cyl_col`:22664, `_bio_hexmesh`:22677, `_bio_hexslab`:22689, `_bio_hexpt`:22695, `_bio_gridshell`:22702, `_bio_rail`:22809, `_bio_rail_arc`:22814, `_bio_disc_deck`:22826, `_bio_ring_deck`:22832, `_bio_helix`:22843, `_bio_pillar`:22863, `_bio_cafe`:22869, `_bio_fence_line`:22883, `_bio_fence_seg`:22888, `_bio_pen`:22898

## 22911-23412  building

`_build_biosphere`:22912, `_build_biosphere_legacy`:22916, `_bio_text`:23078, `_bio_plaque`:23096, `_bio_ticket_hall`:23110, `_on_foot_collision_guard`:23166, `_bio_inside`:23176, `_bio_pass_ok`:23179, `_ticket_near`:23183, `_bio_buy_pass`:23188, `_bio_gates_update`:23204, `_bio_gate_tick`:23230, `_bio_tunnel`:23242, `_bio_grounds`:23295, `_bio_dome`:23341, `_bio_deck_mats`:23409

## 23413-23568  garden planting

`_bio_free`:23414, `_bio_spot`:23431, `_bio_garden`:23439, `_bio_pine`:23480, `_bio_tree`:23483, `_bio_big_tree`:23493, `_bio_rock`:23498, `_bio_pond`:23501, `_bio_particles`:23505, `_bio_mist`:23533, `_bio_mini_dome`:23562

## 23569-23976  the four layouts

`_bio_winter`:23570, `_bio_spring`:23662, `_bio_summer`:23787, `_bio_autumn`:23871

## 23977-24247  animals

`_bio_spawn`:23978, `_bio_load_animal`:24050, `_bio_make_quad`:24071, `_bio_load_bird`:24148, `_bio_make_penguin`:24168, `_bio_make_bird`:24190, `_bio_make_flamingo`:24214, `_bio_make_butterfly`:24235

## 24248-24393  animation, spotting and rewards

`_bio_stuck_check`:24253, `_biosphere_tick`:24271, `_bio_animate`:24294, `_bio_spot_check`:24374, `_bio_spotted`:24386, `_smoke_biosphere`:24390

## 24394-24918  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24481, `_wear_piece`:24484, `_wear_mat`:24507, `_person_index`:24523, `_dress`:24546, `_smoke_style`:24659, `_style_shots`:24810, `_npc_look`:24882

## 24919-25072  your look: apply, save, share

`_look_clean`:24923, `_look_pack`:24938, `_owns`:24944, `_apply_look`:24949, `_relic_model`:24960, `_fc_mesh_mat`:25025, `_relic_refresh`:25028, `_relic_tick`:25042, `_peer_style`:25053

## 25073-25500  stores and the wardrobe

`_style_today`:25092, `_style_items`:25095, `_style_cat`:25103, `_style_price`:25106, `_style_deal`:25120, `_style_price_base`:25133, `_relic_stock`:25140, `_build_style_panel`:25152, `_open_store`:25192, `_open_wardrobe`:25211, `_style_close`:25214, `_style_finish`:25218, `_sync_old_avatar`:25233, `_style_tabs_for`:25240, `_refresh_style`:25245, `_style_body_rows`:25396, `_style_set_tab`:25413, `_style_step`:25417, `_style_color`:25422, `_style_pick`:25427, `_style_buy`:25462, `_ach_relics_check`:25484, `_style_face_camera`:25489

## 25501-25968  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25537, `_ga_text`:25543, `_ga_box`:25560, `_build_galleria`:25576, `_ga_inner_tick`:25717, `_ga_shell`:25733, `_ga_inside`:25783, `_bio_cyl_col_on`:25786, `_ga_models`:25798, `_ga_lbox`:25813, `_ga_ltext`:25827, `_ga_store`:25834, `_bio_cafe_on`:25936, `_ga_mannequins`:25944

## 25969-26120  featured outfits and the Sky Run

`_ga_featured_look`:25982, `_build_ga_fun`:26003, `_ga_fun_tick`:26048, `_sky_finish`:26075, `_extra_near`:26094, `_extra_open`:26103, `_store_near`:26112

## 26121-26217  v0.41: THE SKY GARDEN

`_sg_now`:26175, `_sg_progress`:26178, `_sg_time`:26184, `_sg_stock`:26191, `_sg_mut_roll`:26206

## 26218-26355  building

`_sg_box`:26219, `_sg_text`:26225, `_build_sky_garden`:26239, `_sg_seed_spot`:26350, `_sg_codex_spot`:26353

## 26356-26536  plants

`_sg_plant_model`:26357, `_sg_refresh_all`:26462, `_sg_refresh`:26466, `_sky_garden_tick`:26502, `_sg_ready_count`:26521, `_sg_boot_note`:26528

## 26537-26656  interacting

`_sg_near`:26538, `_sg_button_text`:26561, `_sg_value`:26574, `_sg_interact`:26578, `_sg_buy`:26594, `_sg_plant`:26616, `_sg_harvest`:26627

## 26657-26900  the garden screen

`_build_sg_panel`:26658, `_sg_open`:26693, `_sg_close`:26702, `_sg_row`:26706, `_sg_refresh_panel`:26721, `_sg_pick_buy`:26766, `_sg_pick_plant`:26770, `_smoke_car_barriers`:26776, `_smoke_sky_garden`:26817

## 26901-26939  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26932, `_pass_day`:26935

## 26940-26971  album

`_album_pages`:26941, `_album_claim`:26956

## 26972-27023  season

`_season_index`:26973, `_season_tick`:26976, `_season_xp`:26985, `_season_tier`:26988, `_season_reward`:26991, `_season_claim`:27005

## 27024-27031  Harbor Night

`_harbor_night`:27025

## 27032-27063  check-in calendar

`_cal_tick`:27033

## 27064-27240  the panel

`_build_hp_panel`:27065, `_open_pass`:27100, `_hp_open`:27103, `_hp_close`:27110, `_hp_row`:27114, `_hp_bar`:27129, `_hp_refresh`:27133, `_smoke_pass`:27178

## 27241-27479  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27245, `_cash_pill_tick`:27253, `_build_lb`:27291, `_open_lb`:27337, `_close_lb`:27345, `_lb_pick`:27349, `_lb_headers`:27354, `_lb_url`:27358, `_lb_me`:27361, `_lb_level`:27366, `_lb_test_run`:27376, `_lb_tick`:27383, `_lb_upload`:27391, `_lb_fetch`:27401, `_lb_got`:27409, `_lb_value`:27422, `_lb_refresh_ui`:27433

## 27480-28043  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27505, `_market_near`:27584, `_build_gear`:27594, `_gear_piece`:27602, `_pet_m`:27647, `_pet_eyes`:27661, `_build_pet`:27668, `_pet_nose`:27806, `_pet_anim`:27809, `_market_apply`:27820, `_market_tick`:27844, `_build_market_panel`:27869, `_open_market`:27895, `_close_market`:27902, `_refresh_market`:27906, `_market_pick`:27959, `_toggle_board`:27997, `_board_tick`:28007

## 28044-28288  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28076, `_ds_label`:28095, `_build_display`:28109, `_ds_got`:28189, `_ds_sorted`:28198, `_ds_render_board`:28212, `_ds_render_news`:28238, `_display_tick`:28259

## 28289-28467  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28306, `_toggle_streamer`:28393, `_streamer_badge_tap`:28409, `_streamer_tick`:28413

## 28468-28504  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28474, `_car_back`:28481, `_car_park_tick`:28488

## 28505-28601  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28509, `_bus_eta`:28563, `_bus_displays_tick`:28579

## 28602-28893  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28620, `_treasure_pick`:28623, `_treasure_spot`:28632, `_treasure_district`:28636, `_treasure_clue`:28648, `_treasure_prop`:28661, `_tp_part`:28664, `_tp_sphere`:28674, `_tp_cyl`:28682, `_treasure_prop_side`:28691, `_build_treasure_props`:28703, `_build_treasure`:28747, `_treasure_dir_char`:28816, `_treasure_tick`:28825, `_treasure_claim`:28879

## 28894-28994  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28895, `_halo_mat`:28927, `_smoke_treasure`:28952

## 28995-29318  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29016, `_fm_send`:29019, `_fm_area`:29025, `_fm_glow_mesh`:29041, `_fm_block_reason`:29059, `_fm_start`:29071, `_fm_announce`:29099, `_fm_finish`:29102, `_fm_msg`:29120, `_fm_check_paid`:29171, `_fm_tick`:29189, `_smoke_findme`:29245

## 29319-29429  v0.24.2: road map (for moving people off the road)

`_floor_note`:29325, `_floor_disc`:29339, `_floor_top`:29348, `_ground_at`:29366, `_note_road`:29384, `_on_road`:29391, `_ped_curb`:29401, `_curb_spot`:29411

## 29430-29725  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29452, `_ex_grid`:29460, `_ex_lamps`:29495, `_ex_umbrella`:29518, `_ex_yards`:29525, `_build_expansion`:29540, `_expand_shots`:29703

## 29726-29920  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29767, `_v27_near_cross`:29859, `_v27_near_any_road`:29866, `_v27_in_district`:29872, `_sea_tick`:29886, `_sea_tow`:29905

## 29921-30588  Harbor Loop sky train

`_sky_build_path`:29972, `_sky_pos`:30013, `_sky_dir`:30027, `_sky_project`:30032, `_sky_trip_time`:30051, `_sky_trip_dist`:30057, `_sky_now`:30068, `_sky_state`:30071, `_sky_time_at_station`:30086, `_sky_next_arrival`:30093, `_build_skytrain`:30106, `_sky_make_car`:30258, `_sky_skin`:30295, `_sky_place_trains`:30315, `_sky_build_station`:30334, `_sky_near`:30399, `_sky_fmt`:30408, `_sky_enter`:30412, `_sky_leave_platform`:30430, `_sky_board`:30440, `_sky_alight`:30454, `_sky_action`:30468, `_sky_tick`:30485, `_sky_camera`:30525, `_tour_today`:30541, `_tour_stamp`:30544, `_sky_hud`:30567

## 30589-30972  Day and night

`_toggle_weather`:30672, `_refresh_weather_button`:30678, `_game_hour`:30684, `_day_key`:30696, `_night_setup`:30711, `_night_scan_mesh`:30801, `_daynight_tick`:30826, `_daynight_apply`:30836, `_daynight_lights`:30957, `_cycle_day_mode`:30962, `_refresh_time_button`:30969

## 30973-31610  v0.27 smoke test and screenshots

`_smoke_v27`:30974, `_city_shots`:31179

## 31611-32027  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31645, `_ap_plane`:31821, `_ap_truck`:31841, `_ap_baggage_train`:31882, `_ap_loop_pos`:31895, `_ap_loop_len`:31911, `_ap_flight_at`:31917, `_ap_tick`:31941, `_airport_ped_plan`:31964, `_smoke_airport`:31984

## 32028-32541  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32042, `_nav_spot`:32049, `_nav_idx`:32053, `_nav_pos`:32060, `_nav_blocked`:32064, `_nav_nearest_free`:32074, `_nav_bfs`:32102, `_nav_build`:32146, `_stroller`:32217, `_stroll_place`:32233, `_stroll_next`:32254, `_nav_clear_line`:32288, `_stroll_aim`:32299, `_strollers_tick`:32331, `_smoke_strollers`:32426

## 32542-32702  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32577, `_dir_fmt`:32580, `_signpost_spot`:32583, `_build_signposts`:32600

## 32703-32799  the Directions panel and chip

`_build_dir_panel`:32704, `_open_dir`:32746, `_dir_close`:32755, `_dir_pick`:32759, `_dir_stop`:32764, `_dir_stop_and_close`:32769, `_dir_tick`:32773

## 32800-33341  v0.44: Grand Central

`_gc_mesh`:32829, `_gc_mat`:32862, `_gc_glass`:32871, `_gb`:32881, `_gb_solid`:32887, `_gb_flush`:32891, `_gc_tree`:32921, `_gc_text`:32926, `_gc_planter`:32941, `_gc_kiosk`:32947, `_goods_color`:32977, `_goods_mat`:32980, `_kiosk_goods`:32984, `_build_grand_central`:33062, `_build_gc_towers`:33230, `_gc_tick`:33325

## 33342-33633  v0.44: filling the empty land

`_loft`:33359, `_fill_clear`:33401, `_build_fill`:33411, `_hg_in_lake`:33459, `_hg_path`:33463, `_floor_note_rot`:33471, `_build_gardens`:33479, `_build_fan_plaza`:33589

## 33634-33668  v0.45: hover car underglow

`_car_underglow`:33637

## 33669-33833  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33670

## 33834-33865  v0.47: street stalls downtown

`_build_street_stalls`:33838, `_cull_people_in`:33858

## 33866-33964  v0.48: places that open as you level up

`_place_lock_of`:33879, `_place_root`:33885, `_place_unlocked`:33888, `_build_place_signs`:33896, `_places_refresh`:33941, `_places_tick`:33958

## 33965-34009  v0.50: city careers

`_career_rank_name`:33990, `_career_mult`:33993, `_career_block_reason`:33998, `_career_start`:34001, `_career_end`:34006

## 34010-34060  v0.52: careers as clear job loops

`_cid`:34037, `_career_target`:34051, `_career_tick`:34058

## 34061-34068  taxi

`_taxi_meter`:34062

## 34069-34072  paramedic

(no functions)

## 34073-34077  police

`_career_chase_over`:34075

## 34078-34083  firefighter

`_fire_aimed`:34079

## 34084-34093  the step bar

`_career_bar_text`:34087, `_career_hud`:34091

## 34094-34120  cut scenes

`_cs_skip`:34112

## 34121-34125  siren

(no functions)

## 34126-34137  the Careers panel

`_build_career_panel`:34127, `_open_careers`:34130, `_career_close`:34134

## 34138-34561  v0.50: homes

`_home_door_spots`:34178, `_build_homes`:34193, `_home_labels`:34222, `_home_door_near`:34231, `_home_origin`:34240, `_home_slot_near`:34243, `_home_exit_near`:34254, `_home_btn`:34261, `_home_interact`:34274, `_home_buy`:34293, `_home_default_layout`:34307, `_home_enter`:34315, `_home_leave`:34335, `_hm`:34343, `_home_build_room`:34362, `_home_refresh_room`:34471, `_furni_build`:34485

## 34562-34897  decorating

`_build_home_panels`:34563, `_open_homes`:34608, `_home_row_go`:34618, `_home_panel_close`:34638, `_deco_open`:34642, `_deco_pick`:34665, `_smoke_careers_homes`:34688

## 34898-35032  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34902, `_home_slots`:34910, `_home_ring`:34937, `_furni_cat`:34943, `_home_fix_layout`:34949, `_home_build_layout`:34977

## 35033-35466  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35096, `_ch_homes`:35102, `_ch_step_text`:35109, `_ch_step_done`:35120, `_ch_target`:35134, `_ch_finish_chapter`:35143, `_chapters_tick`:35165, `_hud_top_stack`:35205, `_build_chapters_ui`:35235, `_chapters_restart_ask`:35277, `_chapters_restart`:35280, `_chapters_text`:35290, `_open_chapters`:35310, `_chapters_close`:35317, `_smoke_chapters`:35321, `_step_sound`:35442

## 35467-35505  v0.51.1: join and leave messages

`_announce_join`:35474, `_announce_already_here`:35493, `_announce_leave`:35501

## 35506-35770  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35522, `_shot_tick`:35528, `_draw_shot_icon`:35560, `_shot_enter`:35569, `_shot_exit`:35583, `_shot_release_controls`:35595, `_shot_stick_zone`:35602, `_shot_input`:35605, `_smoke_photo`:35677

## 35771-36069  v0.51.3: stream joiners

`_viewer_count`:35791, `_stream_join_check`:35797, `_stream_join_start`:35804, `_sj_streamer`:35821, `_stream_join_tick`:35830, `_stream_join_land`:35854, `_sj_welcome`:35870, `_smoke_stream_join`:35904, `_career_shot`:35987

## 36070-36186  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36074, `_st_restore`:36112, `_smoke_streamer_clean`:36133, `_world_bio_passport`:36184

