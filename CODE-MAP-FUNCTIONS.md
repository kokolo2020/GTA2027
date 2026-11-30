# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-662  Core (unlabelled)

`_symbol_font`:299, `_ready`:311, `_surf_texture`:605, `_surface_material`:627

## 663-735  v0.34.6: futuristic towers for the old city

`_future_tower`:667

## 736-814  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:743, `_skin_common`:778, `_future_wall`:786, `_future_roof`:800, `_future_pave`:808

## 815-875  v0.34.4: futuristic road surface

`_road_textures`:822, `_future_road`:856

## 876-2084  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:895, `_real_tex`:936, `_real_setup`:944, `_real_kind`:965, `_realify`:971, `_real_glass`:1008, `_make_window_textures`:1028, `_material`:1061, `_box`:1086, `_sign`:1108, `_build_world`:1120, `_future_kiosk`:1231, `_build_collectibles`:1257, `_auto_collect_tick`:1290, `_find_count`:1311, `_nearest_find`:1318, `_destination`:1332, `_toggle_activity`:1368, `_collect_find`:1397, `_owned_count`:1412, `_ridge_open`:1419, `_ridge_count`:1423, `_nearest_ridge`:1430, `_apply_car`:1444, `_tune_level`:1474, `_tune_cost`:1477, `_car_stats`:1483, `_buy_tune`:1490, `_open_tune`:1511, `_back_to_garage`:1517, `_refresh_tune`:1521, `_bay_open`:1532, `_area_open`:1535, `_bay_count`:1538, `_nearest_bay`:1545, `_build_bay`:1559, `_check_bay`:1612, `_discover_bay`:1625, `_north_count`:1638, `_north_open`:1645, `_nearest_north`:1648, `_check_north`:1662, `_discover_north`:1675, `_prop`:1688, `_collider`:1702, `_first_mesh`:1712, `_scatter`:1721, `_prop_stretch`:1755, `_north_token`:1764, `_nm_roads`:1791, `_prop_big`:1806, `_nm_near_cross`:1822, `_build_north`:1829, `_build_nm_blocks`:1946, `_build_north_landscape`:2031, `_nm_free`:2058, `_build_landscape`:2068

## 2085-2583  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2086, `_online_toggle`:2100, `_online_autostart`:2126, `_online_connect`:2145, `_online_stop`:2152, `_online_next_ref`:2163, `_online_send`:2167, `_online_join_frame`:2171, `_online_pos_frame`:2174, `_online_tick`:2183, `_online_handle`:2224, `_online_clean_name`:2284, `_online_peer_update`:2293, `_online_make_peer`:2363, `_peer_look`:2404, `_online_tint`:2461, `_paint_mat`:2477, `_online_update_peers`:2489, `_online_clear_peers`:2569, `_online_refresh_button`:2574

## 2584-2756  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2664, `_marina_count`:2667, `_nearest_marina`:2674, `_check_marina`:2688, `_discover_marina`:2701, `_shop_available`:2714, `_nearest_shop`:2717, `_premium_cars`:2725, `_glass`:2732, `_shop_building`:2738, `_shop_pad`:2748

## 2757-3276  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2758, `_bus_last`:2761, `_build_bus`:2764, `_bus_boxes`:2791, `_bus_skin`:2801, `_bus_side`:2814, `_bus_reset`:2817, `_bus_text`:2826, `_bus_tick`:2831, `_bus_near`:2871, `_bus_board`:2882, `_bus_alight`:2897, `_build_marina`:2911, `_set_hat`:3021, `_build_hat`:3024, `_cyl`:3089, `_hat_part`:3098, `_apply_avatar`:3107, `_shop_count`:3119, `_shop_open`:3129, `_shop_step`:3147, `_shop_close`:3153, `_owned_text`:3166, `_refresh_shop`:3169, `_shop_action`:3222, `_journal_flip`:3273

## 3277-3331  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3288, `_xp`:3291, `_level_for`:3298, `_level`:3306, `_level_text`:3309, `_check_level`:3319

## 3332-3434  v0.11.0: online police vs thief

`_orole_ready`:3333, `_orole_start`:3336, `_orole_end`:3363, `_orole_tick`:3372

## 3435-4383  v0.10.0: chase mode (offline)

`_chase_open`:3436, `_chase_clear`:3441, `_chase_make_unit`:3455, `_chase_spawn_point`:3485, `_chase_start`:3494, `_chase_end`:3530, `_chase_steer`:3549, `_chase_roadblock`:3585, `_chase_heli_build`:3630, `_chase_extras`:3656, `_chase_tick`:3683, `_start_trial`:3747, `_cancel_trial`:3774, `_check_trial`:3779, `_finish_trial`:3796, `_trial_count`:3812, `_open_trials`:3819, `_refresh_trials`:3823, `_update_gate`:3835, `_slab`:3853, `_build_ridge`:3871, `_check_ridge`:3939, `_discover`:3952, `_mission_progress`:3966, `_check_missions`:4028, `_open_garage`:4039, `_open_journal`:4044, `_close_sub`:4049, `_bar`:4052, `_refresh_garage`:4056, `_garage_step`:4081, `_garage_action`:4085, `_refresh_journal`:4105, `_visited_shops`:4138, `_build_panels`:4145, `_build_player`:4305, `_build_car`:4343, `_try_model`:4372

## 4384-5070  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4385, `_kshader`:4459, `_ksync`:4465, `_kskin`:4480, `_make_kperson`:4486, `_hat_y`:4550, `_sit_drop`:4553, `_kplay`:4556, `_kpeople_tick`:4566, `_pose_person`:4595, `_pose_limbs`:4612, `_person_lift`:4674, `_snap_crowd_feet`:4687, `_people_life_tick`:4703, `_life_one`:4740, `_cull_person`:4750, `_recolor_car_model`:4758, `_apply_car_model`:4772, `_landmark`:4792, `_label`:4802, `_button`:4809, `_panel`:4821, `_build_hud`:4831

## 5071-5189  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5077, `_menu_tab`:5083, `_watch_tick`:5106, `_watch_count`:5148, `_online_pill_tap`:5155, `_online_pill_tick`:5161, `online_config_ok`:5187

## 5190-5227  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5193, `_offroad`:5199, `_ground_near`:5212, `_collectibles_on_road`:5219

## 5228-5367  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5240, `_build_quest_offer`:5244, `_quest_offer_tick`:5274, `_quest_auto_pick`:5324, `_quest_accept`:5339, `_quest_decline`:5353, `_quest_stop`:5359

## 5368-5735  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5392, `_holo_material`:5401, `_build_future`:5409, `_build_neon`:5423, `_model_profile`:5492, `_model_body_box`:5515, `_build_holograms`:5529, `_holo_tick`:5579, `_build_sky_traffic`:5596, `_sky_hover_car`:5614, `_sky_drone`:5661, `_sky_traffic_tick`:5705, `_future_lights`:5724

## 5736-6235  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5795, `_crew_col`:5803, `_peer_crewmate`:5806, `_set_ring_color`:5809, `_level_color`:5836, `_tier_color`:5849, `_my_ach_tier`:5852, `_style_ring`:5859, `_social_peer_extras`:5907, `_social_tag`:5921, `_my_tag_extra`:5933, `_soc_send`:5946, `_social_msg`:5961, `_social_accept`:6000, `_social_go`:6021, `_soc_friend`:6040, `_soc_invite`:6047, `_soc_goto`:6052, `_soc_high_five`:6060, `_soc_gift`:6080, `_soc_crew_invite`:6097, `_gift_day_check`:6104, `_crew_create`:6110, `_crew_cycle_color`:6120, `_crew_leave`:6125, `_crew_mate_near`:6133, `_crew_board`:6141, `_build_social`:6160, `_social_online`:6222, `_open_social`:6226, `_close_social`:6232

## 6236-6486  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6239, `_track_pos`:6248, `_social_row_button`:6259, `_refresh_social`:6266, `_on_dance_floor`:6328, `_toggle_dance`:6331, `_build_dance_floor`:6339, `_social_tick`:6365, `_photo`:6437

## 6487-6982  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6509, `_game_state`:6517, `_build_arcade`:6529, `_c4_empty`:6580, `_c4_drop_row`:6586, `_c4_winner`:6592, `_c4_bot_move`:6613, `_c4_code`:6642, `_c4_ready`:6648, `_c4_tap`:6651, `_c4_check`:6672, `_c4_tick`:6696, `_rx_ready`:6723, `_rx_start`:6726, `_rx_tap`:6740, `_rx_send_time`:6765, `_rx_resolve`:6772, `_rx_tick`:6798, `_mem_start`:6813, `_mem_tap`:6829, `_mem_finish`:6844, `_mem_tick`:6860, `_mem_board_text`:6867, `_build_arcade_panel`:6878, `_refresh_arcade_panel`:6921

## 6983-7276  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7046, `_quiz_slot`:7049, `_quiz_question`:7059, `_quiz_bot_score`:7088, `_in_quiz`:7097, `_build_quiz`:7100, `_quiz_answer`:7170, `_quiz_msg`:7183, `_quiz_board`:7191, `_quiz_tick`:7201, `_quiz_refresh`:7243

## 7277-8960  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7448, `_sites_found`:7451, `_sites_total`:7454, `_bits`:7457, `_ach_value`:7464, `_ach_tick`:7519, `_ach_check`:7544, `_ach_by_id`:7580, `_ach_msg`:7586, `_build_ach`:7599, `_ach_show`:7630, `_open_ach`:7650, `_close_ach`:7656, `_refresh_ach`:7660, `_ach_num`:7691, `_minimap_tap`:7694, `_menu_go`:7701, `_menu_stay`:7706, `_menu_call_car`:7710, `_toggle_clean_hud`:7716, `_go_raid`:7722, `_toggle_fx`:7726, `_show_profile`:7738, `_refresh_menu_buttons`:7748, `_clean_hud_tick`:7762, `_draw_joystick`:7803, `_input`:7808, `_touch_text_focus`:7909, `_stick_zone`:7929, `_notification`:7933, `_physics_process`:7950, `_follow_camera`:8106, `_follow_walk_camera`:8148, `_interact`:8171, `_refresh_hud`:8333, `_open_panel`:8462, `_layout_panels`:8492, `_toggle_menu`:8519, `_rescue`:8565, `_cash_note`:8599, `_show_cash_log`:8617, `_show_toast`:8634, `_save_progress`:8638, `_load_progress`:8741

## 8961-11869  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:8962, `_radio_voice`:8965, `_radio_make`:8998, `_radio_set`:9069, `_radio_play`:9091, `_radio_next`:9096, `_radio_talk_line`:9100, `_radio_caption`:9121, `_radio_refresh`:9129, `_process`:9142, `_build_peds`:9193, `_update_peds`:9304, `_update_ped`:9323, `_smoke_test`:9377, `_smoke_chase`:10030, `_smoke_orole`:10063, `_smoke_levels`:10092, `_smoke_bus`:10133, `_smoke_chase_extras`:10218, `_smoke_marina`:10246, `_blocked_at`:10348, `_blocker`:10363, `_on_screen`:10376, `_wait_radio`:10381, `_smoke_radio_peds`:10388, `_smoke_typed_chat`:10458, `_smoke_chat_touch`:10477, `_smoke_cafe`:10498, `_smoke_boutique`:10524, `_smoke_models`:10552, `_smoke_garage_ridge`:10576, `_save_shot`:10952, `_sky_shots`:10962, `_pet_shots`:10991, `_tracker_shots`:11026, `_infected_shots`:11060, `_raid_shots`:11111, `_exotic_shots`:11203, `_legend_shots`:11228, `star_ok_check`:11286, `_boss_shots`:11290, `_paris_shots`:11387, `_people_shots`:11617, `_shots`:11658, `_shot_car`:11852, `_capture_preview`:11862

## 11870-12518  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:11937, `_downtown_count`:11940, `_nearest_downtown`:11947, `_check_downtown`:11961, `_discover_downtown`:11974, `_box_batch`:11988, `_model_batch`:12008, `_cut_ranges`:12062, `_dt_ranges`:12074, `_dt_has`:12081, `_dt_near_cross`:12087, `_place`:12093, `_signal_pole`:12104, `_cyl_batch`:12123, `_city_signals`:12147, `_ensure_light_mats`:12198, `_city_lamps`:12208, `_build_downtown`:12252, `_dt_block`:12452, `_downtown_token`:12458, `_build_park`:12475, `_build_plaza`:12504

## 12519-12622  old city and Bay details

`_build_city_detail`:12520

## 12623-13032  traffic

`_build_traffic`:12624, `_path_sample`:12719, `_light_look`:12733, `_light_green`:12741, `_traffic_place`:12745, `_traffic_blocked_by`:12757, `_traffic_tick`:12769, `_smoke_downtown`:12875, `_skyline_shot`:12987, `_skyline_shots`:12995

## 13033-13401  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13079, `_web_scale`:13142, `_web_fps_tick`:13152, `_world_to_uv`:13177, `_map_angle`:13180, `_build_minimap`:13188, `_open_map`:13261, `_close_map`:13272, `_mini_point`:13279, `_site_markers`:13283, `_draw_arrow`:13315, `_draw_minimap`:13322, `_draw_full_map`:13369, `_minimap_tick`:13394

## 13402-13682  camera views

`_build_view_controls`:13403, `_sky_grade`:13445, `_cycle_view`:13460, `_apply_view`:13470, `_hide_labels`:13514, `_unfade`:13520, `_bake_map`:13526, `_shot_stats`:13576, `_view_shots`:13579, `_smoke_views`:13620

## 13683-13930  v0.17.0: level-up celebration

`_build_level_fx`:13694, `_draw_level_rays`:13731, `_level_fx_tick`:13741, `_level_sound`:13746, `_fx_material`:13788, `_level_up_fx`:13796, `_smoke_level_fx`:13897, `_levelup_shots`:13906

## 13931-14052  v0.18.0: walk-in stadium

`_collider_yaw`:13936, `_build_stadium_walls`:13947, `_look`:13975, `_smoke_stadium_eye`:13984, `_stadium_shots`:14022

## 14053-14214  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14077, `_arrow_mesh`:14089, `_build_guidance`:14112, `_guide_target`:14137, `_guidance_tick`:14166, `_draw_hud_arrow`:14192

## 14215-14400  checkpoints

`_build_checkpoints`:14216, `_refresh_checkpoints`:14261, `_check_checkpoints`:14267, `_activate_checkpoint`:14277, `_checkpoint_spawn`:14298, `_spawn_at_checkpoint`:14303, `_draw_checkpoint_icon`:14319, `_smoke_guidance_checkpoints`:14325, `_guide_shots`:14375

## 14401-14679  v0.18.0: Harbor Dome social hub

`_hub_seat`:14459, `_build_hub`:14463

## 14680-14730  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14681, `_xm_mesh`:14690, `_xm_tree`:14698

## 14731-15054  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:14734, `_gt_surface`:14749, `_xm_grand_tree`:14759, `_lux_mat`:14874, `_lux_part`:14890, `_lux_box`:14893, `_lux_cyl`:14898, `_lux_ball`:14906, `_lux_new`:14914, `_lux_commit`:14919, `_lux_sofa_mesh`:14923, `_lux_chair_mesh`:14953, `_lux_table_mesh`:14973, `_lux_pouf_mesh`:14988, `_lux_batch`:15003, `_hub_christmas`:15019

## 15055-15210  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15056

## 15211-15459  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15214, `_vx_cyl`:15221, `_vx_ball`:15229, `_vx_ring`:15237, `_hub_polish`:15245, `_hub_gate`:15268, `_hub_vip`:15330, `_hub_glass`:15443

## 15460-15674  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15461, `_build_hub_bots`:15486, `_seat_of`:15517, `_bubble`:15527, `_emote`:15583, `_hub_people_tick`:15597

## 15675-15793  seats

`_seat_taken`:15676, `_nearest_seat`:15684, `_seat_label`:15696, `_sit`:15712, `_stand_up`:15756, `_seated_tick`:15775

## 15794-15950  game panel

`_build_game_panel`:15795, `_open_game_panel`:15850, `_refresh_game_panel`:15869, `_play_robot`:15914, `_peer_at`:15928, `_opponent_name`:15935, `_pay`:15943

## 15951-16071  tic-tac-toe

`_ttt_ready`:15954, `_ttt_winner`:15960, `_ttt_bot_move`:15970, `_ttt_tap`:15996, `_ttt_code`:16016, `_ttt_check`:16022, `_ttt_tick`:16045

## 16072-16123  rock paper scissors

`_rps_ready`:16073, `_rps_pick`:16079, `_rps_resolve`:16097, `_rps_tick`:16121

## 16124-16206  online table messages

`_online_game_send`:16125, `_hub_game_msg`:16131

## 16207-16282  comedy show

`_joke_start`:16208, `_joke_tick`:16220, `_speak`:16246, `_play_rimshot`:16255

## 16283-17182  quick chat and emotes

`_build_chat`:16305, `_chat_toggle_to`:16422, `_chat_log_add`:16430, `_chat_area`:16436, `_chat_near_count`:16454, `_chat_tick`:16463, `_toggle_chat`:16512, `_chat_fit`:16527, `_chat_clean`:16533, `_chat_wrap`:16550, `_chat_send_text`:16572, `_typing`:16595, `_say`:16598, `_do_emote`:16614, `_smoke_hub`:16623, `_chat_shots`:16797, `_cafe_shots`:16822, `_shop_shots`:16870, `_car_shots`:16919, `_outfit_shots`:16950, `_hub_shots`:16998, `_sg_on_terrace`:17133, `_people_only`:17136, `_people_only_keep_cars_out`:17140, `_car_barrier`:17152, `_hub_keep_cars_out`:17166

## 17183-17348  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17192, `_feed_add`:17201, `_feed_render`:17207, `_feed_tick`:17235, `_online_event_send`:17244, `_at_pvp_table`:17251, `_game_name`:17258, `_send_lfp`:17261, `_lfp_msg`:17278, `_accept_invite`:17299

## 17349-17590  v0.18.2: nickname and HUD relayout

`_nick_rude`:17361, `_clean_nick`:17376, `_build_nick_panel`:17388, `_open_nick`:17426, `_random_nick`:17435, `_save_nick`:17441, `_close_nick`:17460, `_refresh_nick_button`:17469, `_relayout_hud`:17473, `_smoke_nick`:17510, `_nick_shots`:17542, `_smoke_sites_reachable`:17560

## 17591-17878  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17617, `_nearest_civic`:17624, `_check_civic`:17638, `_discover_civic`:17651, `_civ_ranges`:17664, `_civ_has`:17678, `_civ_near_cross`:17684, `_build_civic`:17690, `_civic_token`:17816, `_civic_shots`:17833, `_hub_focus`:17855

## 17879-17988  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:17950, `_in_rw_lot`:17953, `_box_batch_rot`:17956, `_multi_collider`:17974

## 17989-18316  circuit geometry

`_cr_point`:17990, `_rw_build_path`:18004, `_rw_dir`:18032, `_rw_bend`:18037, `_ribbon`:18043, `_rw_band`:18063, `_rw_keepout`:18081, `_build_raceway`:18090, `_build_rw_parking`:18124, `_build_rw_pits`:18169, `_build_rw_track`:18206, `_build_rw_trackside`:18247

## 18317-18414  race car rental

`_model_key`:18318, `_race_car_start`:18321, `_tint_ghost`:18359, `_race_car_end`:18372, `_race_keep_cars_out`:18397

## 18415-18429  speed effects

`_eff_max`:18416, `_eff_accel`:18427

## 18430-18480  track helpers

`_rw_seg_progress`:18431, `_rw_track_dist`:18451, `_rw_point_dist`:18462, `_rw_player_progress`:18469, `_rw_target`:18475

## 18481-18717  events

`_rec_stop`:18482, `_rw_place`:18498, `_rw_grid_pos`:18505, `_rw_start`:18510, `_rw_spawn_ai`:18542, `_rw_ai_place`:18566, `_rw_tick`:18577, `_rw_ai_tick`:18630, `_rw_lap_done`:18672, `_rw_finish`:18684, `_rw_fmt`:18715

## 18718-18770  boosters and spikes

`_rw_buy`:18719, `_rw_use_boost`:18737, `_rw_use_spike`:18745, `_rw_drop_spike_at`:18756

## 18771-18828  online races

`_race_msg`:18772, `_join_race`:18794

## 18829-19184  raceway panel, HUD, board

`_build_raceway_ui`:18830, `_rw_layout`:18890, `_rw_open`:18897, `_rw_close`:18903, `_rw_refresh_panel`:18907, `_rw_refresh_board`:18920, `_rw_hud`:18932, `_peer_car_model`:18956, `_smoke_raceway`:18966, `_race_shots`:19147

## 19185-19392  v0.22.0: Call Car

`_call_block_reason`:19191, `_call_spot`:19208, `_call_car`:19239, `_play_horn`:19263, `_smoke_follow_call`:19287, `_follow_shots`:19360

## 19393-19866  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19424, `_walk_speed`:19434, `_place_portal_button`:19440, `_portal_pressed`:19447, `_build_travel`:19455, `_toggle_run`:19560, `_refresh_run`:19564, `_hud_v23_tick`:19572, `_travel_block_reason`:19604, `_travel_open`:19624, `_open_travel`:19630, `_open_worlds`:19636, `_open_case`:19642, `_case_step`:19654, `_case_refresh`:19658, `_case_submit`:19662, `_close_case`:19671, `_sky_go`:19675, `_close_worlds`:19685, `_refresh_worlds`:19689, `_world_go`:19695, `_close_travel`:19702, `_refresh_travel`:19706, `_travel_to`:19714, `_smoke_travel`:19741, `_v23_shots`:19779

## 19867-19940  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:19874, `_qr_button`:19889, `_qr_layout`:19928, `_smoke_qr`:19934

## 19941-20377  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:19961, `_open_crate`:19977, `_build_crate_ui`:19994, `_crate_pick`:20081, `_crate_reveal`:20104, `_crate_draw_car`:20131, `_crate_confetti`:20150, `_crate_sound`:20175, `_crate_drive`:20201, `_feed_add_system`:20231, `_smoke_crate`:20234, `_crate_shots`:20282

## 20378-20869  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20419, `_quick_today`:20424, `_quick_is_done`:20427, `_quick_left`:20430, `_quick_next`:20437, `_quick_fix_target`:20450, `_quick_daily_check`:20464, `_quick_complete`:20478, `_quick_side`:20512, `_build_quick_props`:20530, `_daily_shots`:20682, `_quick_props_refresh`:20724, `_quick_fx`:20728, `_play_coin`:20744, `_smoke_quick`:20761

## 20870-21020  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:20879, `_quest_nearby`:20934, `_open_quests`:20941, `_close_quests`:20948, `_refresh_quests`:20952, `_quest_pick`:20978, `_quest_mode`:20992, `_smoke_quests`:20995

## 21021-21055  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21025, `_my_tag_tick`:21028

## 21056-21370  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21073, `_fc_torus`:21083, `_fc_pearl`:21091, `_fc_chrome`:21101, `_fc_glass`:21110, `_fc_glow`:21120, `_fc_ghost`:21129, `_fc_holo`:21141, `_fc_mesh`:21151, `_fc_sphere`:21171, `_fc_capsule`:21179, `_fc_cone`:21187, `_build_food_court`:21196, `_food_court_tick`:21350

## 21371-21692  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21400, `_cm_bench`:21416, `_build_commons`:21429, `_commons_tick`:21651

## 21693-22007  v0.36: the daily puzzle

`_pz_today`:21716, `_pz_new`:21719, `_pz_neighbours`:21764, `_pz_flip`:21774, `_pz_done`:21779, `_pz_tap`:21787, `_pz_win`:21803, `_pz_reset`:21824, `_puzzle_near`:21828, `_open_puzzle`:21833, `_close_puzzle`:21841, `_pz_refresh_sign`:21845, `_build_puzzle_panel`:21853, `_pz_draw`:21884, `_smoke_chat`:21925, `_smoke_feet`:21963, `_smoke_commons`:21984

## 22008-22196  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22070, `_bio_theta`:22074, `_bio_sec_n`:22079, `_bio_sec_of`:22082, `_bio_pt`:22085, `_bio_lp`:22090, `_bio_la`:22094, `_bio_dir`:22098, `_bio_hex_r`:22101, `_bio_apo`:22106, `_bio_open_angles`:22112, `_bio_si`:22122, `_bm`:22128, `_bsph`:22133, `_blow`:22136, `_bcone`:22147, `_bbox`:22150, `_bp`:22153, `_bq`:22158, `_bio_glass_mat`:22162, `_bio_water_mat`:22175, `_bio_mat`:22187

## 22197-22569  building blocks

`_bio_inst`:22198, `_bio_add`:22204, `_bio_model`:22207, `_bio_nature_mesh`:22213, `_bio_flush`:22247, `_bio_bar`:22282, `_bio_slab`:22295, `_bio_body`:22310, `_bio_cyl_col`:22323, `_bio_hexmesh`:22336, `_bio_hexslab`:22348, `_bio_hexpt`:22354, `_bio_gridshell`:22361, `_bio_rail`:22468, `_bio_rail_arc`:22473, `_bio_disc_deck`:22485, `_bio_ring_deck`:22491, `_bio_helix`:22502, `_bio_pillar`:22522, `_bio_cafe`:22528, `_bio_fence_line`:22542, `_bio_fence_seg`:22547, `_bio_pen`:22557

## 22570-23071  building

`_build_biosphere`:22571, `_build_biosphere_legacy`:22575, `_bio_text`:22737, `_bio_plaque`:22755, `_bio_ticket_hall`:22769, `_on_foot_collision_guard`:22825, `_bio_inside`:22835, `_bio_pass_ok`:22838, `_ticket_near`:22842, `_bio_buy_pass`:22847, `_bio_gates_update`:22863, `_bio_gate_tick`:22889, `_bio_tunnel`:22901, `_bio_grounds`:22954, `_bio_dome`:23000, `_bio_deck_mats`:23068

## 23072-23227  garden planting

`_bio_free`:23073, `_bio_spot`:23090, `_bio_garden`:23098, `_bio_pine`:23139, `_bio_tree`:23142, `_bio_big_tree`:23152, `_bio_rock`:23157, `_bio_pond`:23160, `_bio_particles`:23164, `_bio_mist`:23192, `_bio_mini_dome`:23221

## 23228-23635  the four layouts

`_bio_winter`:23229, `_bio_spring`:23321, `_bio_summer`:23446, `_bio_autumn`:23530

## 23636-23906  animals

`_bio_spawn`:23637, `_bio_load_animal`:23709, `_bio_make_quad`:23730, `_bio_load_bird`:23807, `_bio_make_penguin`:23827, `_bio_make_bird`:23849, `_bio_make_flamingo`:23873, `_bio_make_butterfly`:23894

## 23907-24046  animation, spotting and rewards

`_bio_stuck_check`:23912, `_biosphere_tick`:23930, `_bio_animate`:23947, `_bio_spot_check`:24027, `_bio_spotted`:24039, `_smoke_biosphere`:24043

## 24047-24571  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24134, `_wear_piece`:24137, `_wear_mat`:24160, `_person_index`:24176, `_dress`:24199, `_smoke_style`:24312, `_style_shots`:24463, `_npc_look`:24535

## 24572-24725  your look: apply, save, share

`_look_clean`:24576, `_look_pack`:24591, `_owns`:24597, `_apply_look`:24602, `_relic_model`:24613, `_fc_mesh_mat`:24678, `_relic_refresh`:24681, `_relic_tick`:24695, `_peer_style`:24706

## 24726-25153  stores and the wardrobe

`_style_today`:24745, `_style_items`:24748, `_style_cat`:24756, `_style_price`:24759, `_style_deal`:24773, `_style_price_base`:24786, `_relic_stock`:24793, `_build_style_panel`:24805, `_open_store`:24845, `_open_wardrobe`:24864, `_style_close`:24867, `_style_finish`:24871, `_sync_old_avatar`:24886, `_style_tabs_for`:24893, `_refresh_style`:24898, `_style_body_rows`:25049, `_style_set_tab`:25066, `_style_step`:25070, `_style_color`:25075, `_style_pick`:25080, `_style_buy`:25115, `_ach_relics_check`:25137, `_style_face_camera`:25142

## 25154-25621  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25190, `_ga_text`:25196, `_ga_box`:25213, `_build_galleria`:25229, `_ga_inner_tick`:25370, `_ga_shell`:25386, `_ga_inside`:25436, `_bio_cyl_col_on`:25439, `_ga_models`:25451, `_ga_lbox`:25466, `_ga_ltext`:25480, `_ga_store`:25487, `_bio_cafe_on`:25589, `_ga_mannequins`:25597

## 25622-25773  featured outfits and the Sky Run

`_ga_featured_look`:25635, `_build_ga_fun`:25656, `_ga_fun_tick`:25701, `_sky_finish`:25728, `_extra_near`:25747, `_extra_open`:25756, `_store_near`:25765

## 25774-25870  v0.41: THE SKY GARDEN

`_sg_now`:25828, `_sg_progress`:25831, `_sg_time`:25837, `_sg_stock`:25844, `_sg_mut_roll`:25859

## 25871-26008  building

`_sg_box`:25872, `_sg_text`:25878, `_build_sky_garden`:25892, `_sg_seed_spot`:26003, `_sg_codex_spot`:26006

## 26009-26189  plants

`_sg_plant_model`:26010, `_sg_refresh_all`:26115, `_sg_refresh`:26119, `_sky_garden_tick`:26155, `_sg_ready_count`:26174, `_sg_boot_note`:26181

## 26190-26309  interacting

`_sg_near`:26191, `_sg_button_text`:26214, `_sg_value`:26227, `_sg_interact`:26231, `_sg_buy`:26247, `_sg_plant`:26269, `_sg_harvest`:26280

## 26310-26553  the garden screen

`_build_sg_panel`:26311, `_sg_open`:26346, `_sg_close`:26355, `_sg_row`:26359, `_sg_refresh_panel`:26374, `_sg_pick_buy`:26419, `_sg_pick_plant`:26423, `_smoke_car_barriers`:26429, `_smoke_sky_garden`:26470

## 26554-26592  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26585, `_pass_day`:26588

## 26593-26624  album

`_album_pages`:26594, `_album_claim`:26609

## 26625-26676  season

`_season_index`:26626, `_season_tick`:26629, `_season_xp`:26638, `_season_tier`:26641, `_season_reward`:26644, `_season_claim`:26658

## 26677-26684  Harbor Night

`_harbor_night`:26678

## 26685-26716  check-in calendar

`_cal_tick`:26686

## 26717-26893  the panel

`_build_hp_panel`:26718, `_open_pass`:26753, `_hp_open`:26756, `_hp_close`:26763, `_hp_row`:26767, `_hp_bar`:26782, `_hp_refresh`:26786, `_smoke_pass`:26831

## 26894-27132  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:26898, `_cash_pill_tick`:26906, `_build_lb`:26944, `_open_lb`:26990, `_close_lb`:26998, `_lb_pick`:27002, `_lb_headers`:27007, `_lb_url`:27011, `_lb_me`:27014, `_lb_level`:27019, `_lb_test_run`:27029, `_lb_tick`:27036, `_lb_upload`:27044, `_lb_fetch`:27054, `_lb_got`:27062, `_lb_value`:27075, `_lb_refresh_ui`:27086

## 27133-27696  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27158, `_market_near`:27237, `_build_gear`:27247, `_gear_piece`:27255, `_pet_m`:27300, `_pet_eyes`:27314, `_build_pet`:27321, `_pet_nose`:27459, `_pet_anim`:27462, `_market_apply`:27473, `_market_tick`:27497, `_build_market_panel`:27522, `_open_market`:27548, `_close_market`:27555, `_refresh_market`:27559, `_market_pick`:27612, `_toggle_board`:27650, `_board_tick`:27660

## 27697-27941  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:27729, `_ds_label`:27748, `_build_display`:27762, `_ds_got`:27842, `_ds_sorted`:27851, `_ds_render_board`:27865, `_ds_render_news`:27891, `_display_tick`:27912

## 27942-28120  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:27959, `_toggle_streamer`:28046, `_streamer_badge_tap`:28062, `_streamer_tick`:28066

## 28121-28157  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28127, `_car_back`:28134, `_car_park_tick`:28141

## 28158-28254  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28162, `_bus_eta`:28216, `_bus_displays_tick`:28232

## 28255-28546  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28273, `_treasure_pick`:28276, `_treasure_spot`:28285, `_treasure_district`:28289, `_treasure_clue`:28301, `_treasure_prop`:28314, `_tp_part`:28317, `_tp_sphere`:28327, `_tp_cyl`:28335, `_treasure_prop_side`:28344, `_build_treasure_props`:28356, `_build_treasure`:28400, `_treasure_dir_char`:28469, `_treasure_tick`:28478, `_treasure_claim`:28532

## 28547-28647  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28548, `_halo_mat`:28580, `_smoke_treasure`:28605

## 28648-28971  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28669, `_fm_send`:28672, `_fm_area`:28678, `_fm_glow_mesh`:28694, `_fm_block_reason`:28712, `_fm_start`:28724, `_fm_announce`:28752, `_fm_finish`:28755, `_fm_msg`:28773, `_fm_check_paid`:28824, `_fm_tick`:28842, `_smoke_findme`:28898

## 28972-29082  v0.24.2: road map (for moving people off the road)

`_floor_note`:28978, `_floor_disc`:28992, `_floor_top`:29001, `_ground_at`:29019, `_note_road`:29037, `_on_road`:29044, `_ped_curb`:29054, `_curb_spot`:29064

## 29083-29378  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29105, `_ex_grid`:29113, `_ex_lamps`:29148, `_ex_umbrella`:29171, `_ex_yards`:29178, `_build_expansion`:29193, `_expand_shots`:29356

## 29379-29573  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29420, `_v27_near_cross`:29512, `_v27_near_any_road`:29519, `_v27_in_district`:29525, `_sea_tick`:29539, `_sea_tow`:29558

## 29574-30241  Harbor Loop sky train

`_sky_build_path`:29625, `_sky_pos`:29666, `_sky_dir`:29680, `_sky_project`:29685, `_sky_trip_time`:29704, `_sky_trip_dist`:29710, `_sky_now`:29721, `_sky_state`:29724, `_sky_time_at_station`:29739, `_sky_next_arrival`:29746, `_build_skytrain`:29759, `_sky_make_car`:29911, `_sky_skin`:29948, `_sky_place_trains`:29968, `_sky_build_station`:29987, `_sky_near`:30052, `_sky_fmt`:30061, `_sky_enter`:30065, `_sky_leave_platform`:30083, `_sky_board`:30093, `_sky_alight`:30107, `_sky_action`:30121, `_sky_tick`:30138, `_sky_camera`:30178, `_tour_today`:30194, `_tour_stamp`:30197, `_sky_hud`:30220

## 30242-30625  Day and night

`_toggle_weather`:30325, `_refresh_weather_button`:30331, `_game_hour`:30337, `_day_key`:30349, `_night_setup`:30364, `_night_scan_mesh`:30454, `_daynight_tick`:30479, `_daynight_apply`:30489, `_daynight_lights`:30610, `_cycle_day_mode`:30615, `_refresh_time_button`:30622

## 30626-31263  v0.27 smoke test and screenshots

`_smoke_v27`:30627, `_city_shots`:30832

## 31264-31680  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31298, `_ap_plane`:31474, `_ap_truck`:31494, `_ap_baggage_train`:31535, `_ap_loop_pos`:31548, `_ap_loop_len`:31564, `_ap_flight_at`:31570, `_ap_tick`:31594, `_airport_ped_plan`:31617, `_smoke_airport`:31637

## 31681-32194  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:31695, `_nav_spot`:31702, `_nav_idx`:31706, `_nav_pos`:31713, `_nav_blocked`:31717, `_nav_nearest_free`:31727, `_nav_bfs`:31755, `_nav_build`:31799, `_stroller`:31870, `_stroll_place`:31886, `_stroll_next`:31907, `_nav_clear_line`:31941, `_stroll_aim`:31952, `_strollers_tick`:31984, `_smoke_strollers`:32079

## 32195-32355  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32230, `_dir_fmt`:32233, `_signpost_spot`:32236, `_build_signposts`:32253

## 32356-32452  the Directions panel and chip

`_build_dir_panel`:32357, `_open_dir`:32399, `_dir_close`:32408, `_dir_pick`:32412, `_dir_stop`:32417, `_dir_stop_and_close`:32422, `_dir_tick`:32426

## 32453-32994  v0.44: Grand Central

`_gc_mesh`:32482, `_gc_mat`:32515, `_gc_glass`:32524, `_gb`:32534, `_gb_solid`:32540, `_gb_flush`:32544, `_gc_tree`:32574, `_gc_text`:32579, `_gc_planter`:32594, `_gc_kiosk`:32600, `_goods_color`:32630, `_goods_mat`:32633, `_kiosk_goods`:32637, `_build_grand_central`:32715, `_build_gc_towers`:32883, `_gc_tick`:32978

## 32995-33286  v0.44: filling the empty land

`_loft`:33012, `_fill_clear`:33054, `_build_fill`:33064, `_hg_in_lake`:33112, `_hg_path`:33116, `_floor_note_rot`:33124, `_build_gardens`:33132, `_build_fan_plaza`:33242

## 33287-33321  v0.45: hover car underglow

`_car_underglow`:33290

## 33322-33486  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33323

## 33487-33518  v0.47: street stalls downtown

`_build_street_stalls`:33491, `_cull_people_in`:33511

## 33519-33617  v0.48: places that open as you level up

`_place_lock_of`:33532, `_place_root`:33538, `_place_unlocked`:33541, `_build_place_signs`:33549, `_places_refresh`:33594, `_places_tick`:33611

## 33618-33662  v0.50: city careers

`_career_rank_name`:33643, `_career_mult`:33646, `_career_block_reason`:33651, `_career_start`:33654, `_career_end`:33659

## 33663-33713  v0.52: careers as clear job loops

`_cid`:33690, `_career_target`:33704, `_career_tick`:33711

## 33714-33721  taxi

`_taxi_meter`:33715

## 33722-33725  paramedic

(no functions)

## 33726-33730  police

`_career_chase_over`:33728

## 33731-33736  firefighter

`_fire_aimed`:33732

## 33737-33746  the step bar

`_career_bar_text`:33740, `_career_hud`:33744

## 33747-33773  cut scenes

`_cs_skip`:33765

## 33774-33778  siren

(no functions)

## 33779-33790  the Careers panel

`_build_career_panel`:33780, `_open_careers`:33783, `_career_close`:33787

## 33791-34214  v0.50: homes

`_home_door_spots`:33831, `_build_homes`:33846, `_home_labels`:33875, `_home_door_near`:33884, `_home_origin`:33893, `_home_slot_near`:33896, `_home_exit_near`:33907, `_home_btn`:33914, `_home_interact`:33927, `_home_buy`:33946, `_home_default_layout`:33960, `_home_enter`:33968, `_home_leave`:33988, `_hm`:33996, `_home_build_room`:34015, `_home_refresh_room`:34124, `_furni_build`:34138

## 34215-34550  decorating

`_build_home_panels`:34216, `_open_homes`:34261, `_home_row_go`:34271, `_home_panel_close`:34291, `_deco_open`:34295, `_deco_pick`:34318, `_smoke_careers_homes`:34341

## 34551-34685  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34555, `_home_slots`:34563, `_home_ring`:34590, `_furni_cat`:34596, `_home_fix_layout`:34602, `_home_build_layout`:34630

## 34686-35119  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:34749, `_ch_homes`:34755, `_ch_step_text`:34762, `_ch_step_done`:34773, `_ch_target`:34787, `_ch_finish_chapter`:34796, `_chapters_tick`:34818, `_hud_top_stack`:34858, `_build_chapters_ui`:34888, `_chapters_restart_ask`:34930, `_chapters_restart`:34933, `_chapters_text`:34943, `_open_chapters`:34963, `_chapters_close`:34970, `_smoke_chapters`:34974, `_step_sound`:35095

## 35120-35158  v0.51.1: join and leave messages

`_announce_join`:35127, `_announce_already_here`:35146, `_announce_leave`:35154

## 35159-35423  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35175, `_shot_tick`:35181, `_draw_shot_icon`:35213, `_shot_enter`:35222, `_shot_exit`:35236, `_shot_release_controls`:35248, `_shot_stick_zone`:35255, `_shot_input`:35258, `_smoke_photo`:35330

## 35424-35722  v0.51.3: stream joiners

`_viewer_count`:35444, `_stream_join_check`:35450, `_stream_join_start`:35457, `_sj_streamer`:35474, `_stream_join_tick`:35483, `_stream_join_land`:35507, `_sj_welcome`:35523, `_smoke_stream_join`:35557, `_career_shot`:35640

## 35723-35839  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:35727, `_st_restore`:35765, `_smoke_streamer_clean`:35786, `_world_bio_passport`:35837

