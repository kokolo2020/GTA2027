# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-645  Core (unlabelled)

`_symbol_font`:296, `_ready`:308, `_surf_texture`:588, `_surface_material`:610

## 646-718  v0.34.6: futuristic towers for the old city

`_future_tower`:650

## 719-797  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:726, `_skin_common`:761, `_future_wall`:769, `_future_roof`:783, `_future_pave`:791

## 798-858  v0.34.4: futuristic road surface

`_road_textures`:805, `_future_road`:839

## 859-2067  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:878, `_real_tex`:919, `_real_setup`:927, `_real_kind`:948, `_realify`:954, `_real_glass`:991, `_make_window_textures`:1011, `_material`:1044, `_box`:1069, `_sign`:1091, `_build_world`:1103, `_future_kiosk`:1214, `_build_collectibles`:1240, `_auto_collect_tick`:1273, `_find_count`:1294, `_nearest_find`:1301, `_destination`:1315, `_toggle_activity`:1351, `_collect_find`:1380, `_owned_count`:1395, `_ridge_open`:1402, `_ridge_count`:1406, `_nearest_ridge`:1413, `_apply_car`:1427, `_tune_level`:1457, `_tune_cost`:1460, `_car_stats`:1466, `_buy_tune`:1473, `_open_tune`:1494, `_back_to_garage`:1500, `_refresh_tune`:1504, `_bay_open`:1515, `_area_open`:1518, `_bay_count`:1521, `_nearest_bay`:1528, `_build_bay`:1542, `_check_bay`:1595, `_discover_bay`:1608, `_north_count`:1621, `_north_open`:1628, `_nearest_north`:1631, `_check_north`:1645, `_discover_north`:1658, `_prop`:1671, `_collider`:1685, `_first_mesh`:1695, `_scatter`:1704, `_prop_stretch`:1738, `_north_token`:1747, `_nm_roads`:1774, `_prop_big`:1789, `_nm_near_cross`:1805, `_build_north`:1812, `_build_nm_blocks`:1929, `_build_north_landscape`:2014, `_nm_free`:2041, `_build_landscape`:2051

## 2068-2559  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2069, `_online_toggle`:2083, `_online_autostart`:2109, `_online_connect`:2128, `_online_stop`:2135, `_online_next_ref`:2146, `_online_send`:2150, `_online_join_frame`:2154, `_online_pos_frame`:2157, `_online_tick`:2166, `_online_handle`:2200, `_online_clean_name`:2260, `_online_peer_update`:2269, `_online_make_peer`:2339, `_peer_look`:2380, `_online_tint`:2437, `_paint_mat`:2453, `_online_update_peers`:2465, `_online_clear_peers`:2545, `_online_refresh_button`:2550

## 2560-2732  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2640, `_marina_count`:2643, `_nearest_marina`:2650, `_check_marina`:2664, `_discover_marina`:2677, `_shop_available`:2690, `_nearest_shop`:2693, `_premium_cars`:2701, `_glass`:2708, `_shop_building`:2714, `_shop_pad`:2724

## 2733-3251  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2734, `_bus_last`:2737, `_build_bus`:2740, `_bus_boxes`:2767, `_bus_skin`:2777, `_bus_side`:2790, `_bus_reset`:2793, `_bus_text`:2802, `_bus_tick`:2807, `_bus_near`:2847, `_bus_board`:2858, `_bus_alight`:2873, `_build_marina`:2887, `_set_hat`:2996, `_build_hat`:2999, `_cyl`:3064, `_hat_part`:3073, `_apply_avatar`:3082, `_shop_count`:3094, `_shop_open`:3104, `_shop_step`:3122, `_shop_close`:3128, `_owned_text`:3141, `_refresh_shop`:3144, `_shop_action`:3197, `_journal_flip`:3248

## 3252-3306  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3263, `_xp`:3266, `_level_for`:3273, `_level`:3281, `_level_text`:3284, `_check_level`:3294

## 3307-3409  v0.11.0: online police vs thief

`_orole_ready`:3308, `_orole_start`:3311, `_orole_end`:3338, `_orole_tick`:3347

## 3410-4358  v0.10.0: chase mode (offline)

`_chase_open`:3411, `_chase_clear`:3416, `_chase_make_unit`:3430, `_chase_spawn_point`:3460, `_chase_start`:3469, `_chase_end`:3505, `_chase_steer`:3524, `_chase_roadblock`:3560, `_chase_heli_build`:3605, `_chase_extras`:3631, `_chase_tick`:3658, `_start_trial`:3722, `_cancel_trial`:3749, `_check_trial`:3754, `_finish_trial`:3771, `_trial_count`:3787, `_open_trials`:3794, `_refresh_trials`:3798, `_update_gate`:3810, `_slab`:3828, `_build_ridge`:3846, `_check_ridge`:3914, `_discover`:3927, `_mission_progress`:3941, `_check_missions`:4003, `_open_garage`:4014, `_open_journal`:4019, `_close_sub`:4024, `_bar`:4027, `_refresh_garage`:4031, `_garage_step`:4056, `_garage_action`:4060, `_refresh_journal`:4080, `_visited_shops`:4113, `_build_panels`:4120, `_build_player`:4280, `_build_car`:4318, `_try_model`:4347

## 4359-5043  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4360, `_kshader`:4434, `_ksync`:4440, `_kskin`:4455, `_make_kperson`:4461, `_hat_y`:4525, `_sit_drop`:4528, `_kplay`:4531, `_kpeople_tick`:4541, `_pose_person`:4570, `_pose_limbs`:4587, `_person_lift`:4649, `_snap_crowd_feet`:4662, `_people_life_tick`:4678, `_life_one`:4715, `_cull_person`:4725, `_recolor_car_model`:4733, `_apply_car_model`:4747, `_landmark`:4767, `_label`:4777, `_button`:4784, `_panel`:4796, `_build_hud`:4806

## 5044-5162  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5050, `_menu_tab`:5056, `_watch_tick`:5079, `_watch_count`:5121, `_online_pill_tap`:5128, `_online_pill_tick`:5134, `online_config_ok`:5160

## 5163-5200  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5166, `_offroad`:5172, `_ground_near`:5185, `_collectibles_on_road`:5192

## 5201-5340  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5213, `_build_quest_offer`:5217, `_quest_offer_tick`:5247, `_quest_auto_pick`:5297, `_quest_accept`:5312, `_quest_decline`:5326, `_quest_stop`:5332

## 5341-5708  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5365, `_holo_material`:5374, `_build_future`:5382, `_build_neon`:5396, `_model_profile`:5465, `_model_body_box`:5488, `_build_holograms`:5502, `_holo_tick`:5552, `_build_sky_traffic`:5569, `_sky_hover_car`:5587, `_sky_drone`:5634, `_sky_traffic_tick`:5678, `_future_lights`:5697

## 5709-6208  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5768, `_crew_col`:5776, `_peer_crewmate`:5779, `_set_ring_color`:5782, `_level_color`:5809, `_tier_color`:5822, `_my_ach_tier`:5825, `_style_ring`:5832, `_social_peer_extras`:5880, `_social_tag`:5894, `_my_tag_extra`:5906, `_soc_send`:5919, `_social_msg`:5934, `_social_accept`:5973, `_social_go`:5994, `_soc_friend`:6013, `_soc_invite`:6020, `_soc_goto`:6025, `_soc_high_five`:6033, `_soc_gift`:6053, `_soc_crew_invite`:6070, `_gift_day_check`:6077, `_crew_create`:6083, `_crew_cycle_color`:6093, `_crew_leave`:6098, `_crew_mate_near`:6106, `_crew_board`:6114, `_build_social`:6133, `_social_online`:6195, `_open_social`:6199, `_close_social`:6205

## 6209-6459  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6212, `_track_pos`:6221, `_social_row_button`:6232, `_refresh_social`:6239, `_on_dance_floor`:6301, `_toggle_dance`:6304, `_build_dance_floor`:6312, `_social_tick`:6338, `_photo`:6410

## 6460-6955  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6482, `_game_state`:6490, `_build_arcade`:6502, `_c4_empty`:6553, `_c4_drop_row`:6559, `_c4_winner`:6565, `_c4_bot_move`:6586, `_c4_code`:6615, `_c4_ready`:6621, `_c4_tap`:6624, `_c4_check`:6645, `_c4_tick`:6669, `_rx_ready`:6696, `_rx_start`:6699, `_rx_tap`:6713, `_rx_send_time`:6738, `_rx_resolve`:6745, `_rx_tick`:6771, `_mem_start`:6786, `_mem_tap`:6802, `_mem_finish`:6817, `_mem_tick`:6833, `_mem_board_text`:6840, `_build_arcade_panel`:6851, `_refresh_arcade_panel`:6894

## 6956-7249  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7019, `_quiz_slot`:7022, `_quiz_question`:7032, `_quiz_bot_score`:7061, `_in_quiz`:7070, `_build_quiz`:7073, `_quiz_answer`:7143, `_quiz_msg`:7156, `_quiz_board`:7164, `_quiz_tick`:7174, `_quiz_refresh`:7216

## 7250-8893  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7421, `_sites_found`:7424, `_sites_total`:7427, `_bits`:7430, `_ach_value`:7437, `_ach_tick`:7492, `_ach_check`:7517, `_ach_by_id`:7553, `_ach_msg`:7559, `_build_ach`:7572, `_ach_show`:7603, `_open_ach`:7623, `_close_ach`:7629, `_refresh_ach`:7633, `_ach_num`:7664, `_minimap_tap`:7667, `_menu_go`:7674, `_menu_stay`:7679, `_menu_call_car`:7683, `_toggle_clean_hud`:7689, `_refresh_menu_buttons`:7695, `_clean_hud_tick`:7705, `_draw_joystick`:7746, `_input`:7751, `_touch_text_focus`:7852, `_stick_zone`:7872, `_notification`:7876, `_physics_process`:7893, `_follow_camera`:8049, `_follow_walk_camera`:8091, `_interact`:8114, `_refresh_hud`:8276, `_open_panel`:8405, `_layout_panels`:8435, `_toggle_menu`:8462, `_rescue`:8508, `_cash_note`:8542, `_show_cash_log`:8560, `_show_toast`:8577, `_save_progress`:8581, `_load_progress`:8679

## 8894-11654  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:8895, `_radio_voice`:8898, `_radio_make`:8931, `_radio_set`:9002, `_radio_play`:9024, `_radio_next`:9029, `_radio_talk_line`:9033, `_radio_caption`:9054, `_radio_refresh`:9062, `_process`:9075, `_build_peds`:9126, `_update_peds`:9237, `_update_ped`:9256, `_smoke_test`:9310, `_smoke_chase`:9963, `_smoke_orole`:9996, `_smoke_levels`:10025, `_smoke_bus`:10066, `_smoke_chase_extras`:10151, `_smoke_marina`:10179, `_blocked_at`:10281, `_blocker`:10296, `_on_screen`:10309, `_wait_radio`:10314, `_smoke_radio_peds`:10321, `_smoke_typed_chat`:10391, `_smoke_chat_touch`:10410, `_smoke_cafe`:10431, `_smoke_boutique`:10457, `_smoke_models`:10485, `_smoke_garage_ridge`:10509, `_save_shot`:10885, `_sky_shots`:10895, `_pet_shots`:10924, `_tracker_shots`:10959, `_infected_shots`:10993, `_legend_shots`:11044, `_boss_shots`:11075, `_paris_shots`:11172, `_people_shots`:11402, `_shots`:11443, `_shot_car`:11637, `_capture_preview`:11647

## 11655-12303  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:11722, `_downtown_count`:11725, `_nearest_downtown`:11732, `_check_downtown`:11746, `_discover_downtown`:11759, `_box_batch`:11773, `_model_batch`:11793, `_cut_ranges`:11847, `_dt_ranges`:11859, `_dt_has`:11866, `_dt_near_cross`:11872, `_place`:11878, `_signal_pole`:11889, `_cyl_batch`:11908, `_city_signals`:11932, `_ensure_light_mats`:11983, `_city_lamps`:11993, `_build_downtown`:12037, `_dt_block`:12237, `_downtown_token`:12243, `_build_park`:12260, `_build_plaza`:12289

## 12304-12407  old city and Bay details

`_build_city_detail`:12305

## 12408-12817  traffic

`_build_traffic`:12409, `_path_sample`:12504, `_light_look`:12518, `_light_green`:12526, `_traffic_place`:12530, `_traffic_blocked_by`:12542, `_traffic_tick`:12554, `_smoke_downtown`:12660, `_skyline_shot`:12772, `_skyline_shots`:12780

## 12818-13185  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:12864, `_web_scale`:12927, `_web_fps_tick`:12937, `_world_to_uv`:12961, `_map_angle`:12964, `_build_minimap`:12972, `_open_map`:13045, `_close_map`:13056, `_mini_point`:13063, `_site_markers`:13067, `_draw_arrow`:13099, `_draw_minimap`:13106, `_draw_full_map`:13153, `_minimap_tick`:13178

## 13186-13466  camera views

`_build_view_controls`:13187, `_sky_grade`:13229, `_cycle_view`:13244, `_apply_view`:13254, `_hide_labels`:13298, `_unfade`:13304, `_bake_map`:13310, `_shot_stats`:13360, `_view_shots`:13363, `_smoke_views`:13404

## 13467-13714  v0.17.0: level-up celebration

`_build_level_fx`:13478, `_draw_level_rays`:13515, `_level_fx_tick`:13525, `_level_sound`:13530, `_fx_material`:13572, `_level_up_fx`:13580, `_smoke_level_fx`:13681, `_levelup_shots`:13690

## 13715-13836  v0.18.0: walk-in stadium

`_collider_yaw`:13720, `_build_stadium_walls`:13731, `_look`:13759, `_smoke_stadium_eye`:13768, `_stadium_shots`:13806

## 13837-13998  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:13861, `_arrow_mesh`:13873, `_build_guidance`:13896, `_guide_target`:13921, `_guidance_tick`:13950, `_draw_hud_arrow`:13976

## 13999-14184  checkpoints

`_build_checkpoints`:14000, `_refresh_checkpoints`:14045, `_check_checkpoints`:14051, `_activate_checkpoint`:14061, `_checkpoint_spawn`:14082, `_spawn_at_checkpoint`:14087, `_draw_checkpoint_icon`:14103, `_smoke_guidance_checkpoints`:14109, `_guide_shots`:14159

## 14185-14463  v0.18.0: Harbor Dome social hub

`_hub_seat`:14243, `_build_hub`:14247

## 14464-14514  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14465, `_xm_mesh`:14474, `_xm_tree`:14482

## 14515-14838  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:14518, `_gt_surface`:14533, `_xm_grand_tree`:14543, `_lux_mat`:14658, `_lux_part`:14674, `_lux_box`:14677, `_lux_cyl`:14682, `_lux_ball`:14690, `_lux_new`:14698, `_lux_commit`:14703, `_lux_sofa_mesh`:14707, `_lux_chair_mesh`:14737, `_lux_table_mesh`:14757, `_lux_pouf_mesh`:14772, `_lux_batch`:14787, `_hub_christmas`:14803

## 14839-14994  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:14840

## 14995-15243  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:14998, `_vx_cyl`:15005, `_vx_ball`:15013, `_vx_ring`:15021, `_hub_polish`:15029, `_hub_gate`:15052, `_hub_vip`:15114, `_hub_glass`:15227

## 15244-15458  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15245, `_build_hub_bots`:15270, `_seat_of`:15301, `_bubble`:15311, `_emote`:15367, `_hub_people_tick`:15381

## 15459-15577  seats

`_seat_taken`:15460, `_nearest_seat`:15468, `_seat_label`:15480, `_sit`:15496, `_stand_up`:15540, `_seated_tick`:15559

## 15578-15734  game panel

`_build_game_panel`:15579, `_open_game_panel`:15634, `_refresh_game_panel`:15653, `_play_robot`:15698, `_peer_at`:15712, `_opponent_name`:15719, `_pay`:15727

## 15735-15855  tic-tac-toe

`_ttt_ready`:15738, `_ttt_winner`:15744, `_ttt_bot_move`:15754, `_ttt_tap`:15780, `_ttt_code`:15800, `_ttt_check`:15806, `_ttt_tick`:15829

## 15856-15907  rock paper scissors

`_rps_ready`:15857, `_rps_pick`:15863, `_rps_resolve`:15881, `_rps_tick`:15905

## 15908-15990  online table messages

`_online_game_send`:15909, `_hub_game_msg`:15915

## 15991-16066  comedy show

`_joke_start`:15992, `_joke_tick`:16004, `_speak`:16030, `_play_rimshot`:16039

## 16067-16966  quick chat and emotes

`_build_chat`:16089, `_chat_toggle_to`:16206, `_chat_log_add`:16214, `_chat_area`:16220, `_chat_near_count`:16238, `_chat_tick`:16247, `_toggle_chat`:16296, `_chat_fit`:16311, `_chat_clean`:16317, `_chat_wrap`:16334, `_chat_send_text`:16356, `_typing`:16379, `_say`:16382, `_do_emote`:16398, `_smoke_hub`:16407, `_chat_shots`:16581, `_cafe_shots`:16606, `_shop_shots`:16654, `_car_shots`:16703, `_outfit_shots`:16734, `_hub_shots`:16782, `_sg_on_terrace`:16917, `_people_only`:16920, `_people_only_keep_cars_out`:16924, `_car_barrier`:16936, `_hub_keep_cars_out`:16950

## 16967-17132  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:16976, `_feed_add`:16985, `_feed_render`:16991, `_feed_tick`:17019, `_online_event_send`:17028, `_at_pvp_table`:17035, `_game_name`:17042, `_send_lfp`:17045, `_lfp_msg`:17062, `_accept_invite`:17083

## 17133-17374  v0.18.2: nickname and HUD relayout

`_nick_rude`:17145, `_clean_nick`:17160, `_build_nick_panel`:17172, `_open_nick`:17210, `_random_nick`:17219, `_save_nick`:17225, `_close_nick`:17244, `_refresh_nick_button`:17253, `_relayout_hud`:17257, `_smoke_nick`:17294, `_nick_shots`:17326, `_smoke_sites_reachable`:17344

## 17375-17662  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17401, `_nearest_civic`:17408, `_check_civic`:17422, `_discover_civic`:17435, `_civ_ranges`:17448, `_civ_has`:17462, `_civ_near_cross`:17468, `_build_civic`:17474, `_civic_token`:17600, `_civic_shots`:17617, `_hub_focus`:17639

## 17663-17772  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:17734, `_in_rw_lot`:17737, `_box_batch_rot`:17740, `_multi_collider`:17758

## 17773-18100  circuit geometry

`_cr_point`:17774, `_rw_build_path`:17788, `_rw_dir`:17816, `_rw_bend`:17821, `_ribbon`:17827, `_rw_band`:17847, `_rw_keepout`:17865, `_build_raceway`:17874, `_build_rw_parking`:17908, `_build_rw_pits`:17953, `_build_rw_track`:17990, `_build_rw_trackside`:18031

## 18101-18198  race car rental

`_model_key`:18102, `_race_car_start`:18105, `_tint_ghost`:18143, `_race_car_end`:18156, `_race_keep_cars_out`:18181

## 18199-18213  speed effects

`_eff_max`:18200, `_eff_accel`:18211

## 18214-18264  track helpers

`_rw_seg_progress`:18215, `_rw_track_dist`:18235, `_rw_point_dist`:18246, `_rw_player_progress`:18253, `_rw_target`:18259

## 18265-18501  events

`_rec_stop`:18266, `_rw_place`:18282, `_rw_grid_pos`:18289, `_rw_start`:18294, `_rw_spawn_ai`:18326, `_rw_ai_place`:18350, `_rw_tick`:18361, `_rw_ai_tick`:18414, `_rw_lap_done`:18456, `_rw_finish`:18468, `_rw_fmt`:18499

## 18502-18554  boosters and spikes

`_rw_buy`:18503, `_rw_use_boost`:18521, `_rw_use_spike`:18529, `_rw_drop_spike_at`:18540

## 18555-18612  online races

`_race_msg`:18556, `_join_race`:18578

## 18613-18968  raceway panel, HUD, board

`_build_raceway_ui`:18614, `_rw_layout`:18674, `_rw_open`:18681, `_rw_close`:18687, `_rw_refresh_panel`:18691, `_rw_refresh_board`:18704, `_rw_hud`:18716, `_peer_car_model`:18740, `_smoke_raceway`:18750, `_race_shots`:18931

## 18969-19176  v0.22.0: Call Car

`_call_block_reason`:18975, `_call_spot`:18992, `_call_car`:19023, `_play_horn`:19047, `_smoke_follow_call`:19071, `_follow_shots`:19144

## 19177-19644  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19202, `_walk_speed`:19212, `_place_portal_button`:19218, `_portal_pressed`:19225, `_build_travel`:19233, `_toggle_run`:19338, `_refresh_run`:19342, `_hud_v23_tick`:19350, `_travel_block_reason`:19382, `_travel_open`:19402, `_open_travel`:19408, `_open_worlds`:19414, `_open_case`:19420, `_case_step`:19432, `_case_refresh`:19436, `_case_submit`:19440, `_close_case`:19449, `_sky_go`:19453, `_close_worlds`:19463, `_refresh_worlds`:19467, `_world_go`:19473, `_close_travel`:19480, `_refresh_travel`:19484, `_travel_to`:19492, `_smoke_travel`:19519, `_v23_shots`:19557

## 19645-19718  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:19652, `_qr_button`:19667, `_qr_layout`:19706, `_smoke_qr`:19712

## 19719-20155  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:19739, `_open_crate`:19755, `_build_crate_ui`:19772, `_crate_pick`:19859, `_crate_reveal`:19882, `_crate_draw_car`:19909, `_crate_confetti`:19928, `_crate_sound`:19953, `_crate_drive`:19979, `_feed_add_system`:20009, `_smoke_crate`:20012, `_crate_shots`:20060

## 20156-20647  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20197, `_quick_today`:20202, `_quick_is_done`:20205, `_quick_left`:20208, `_quick_next`:20215, `_quick_fix_target`:20228, `_quick_daily_check`:20242, `_quick_complete`:20256, `_quick_side`:20290, `_build_quick_props`:20308, `_daily_shots`:20460, `_quick_props_refresh`:20502, `_quick_fx`:20506, `_play_coin`:20522, `_smoke_quick`:20539

## 20648-20798  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:20657, `_quest_nearby`:20712, `_open_quests`:20719, `_close_quests`:20726, `_refresh_quests`:20730, `_quest_pick`:20756, `_quest_mode`:20770, `_smoke_quests`:20773

## 20799-20833  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:20803, `_my_tag_tick`:20806

## 20834-21148  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:20851, `_fc_torus`:20861, `_fc_pearl`:20869, `_fc_chrome`:20879, `_fc_glass`:20888, `_fc_glow`:20898, `_fc_ghost`:20907, `_fc_holo`:20919, `_fc_mesh`:20929, `_fc_sphere`:20949, `_fc_capsule`:20957, `_fc_cone`:20965, `_build_food_court`:20974, `_food_court_tick`:21128

## 21149-21470  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21178, `_cm_bench`:21194, `_build_commons`:21207, `_commons_tick`:21429

## 21471-21785  v0.36: the daily puzzle

`_pz_today`:21494, `_pz_new`:21497, `_pz_neighbours`:21542, `_pz_flip`:21552, `_pz_done`:21557, `_pz_tap`:21565, `_pz_win`:21581, `_pz_reset`:21602, `_puzzle_near`:21606, `_open_puzzle`:21611, `_close_puzzle`:21619, `_pz_refresh_sign`:21623, `_build_puzzle_panel`:21631, `_pz_draw`:21662, `_smoke_chat`:21703, `_smoke_feet`:21741, `_smoke_commons`:21762

## 21786-21974  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:21848, `_bio_theta`:21852, `_bio_sec_n`:21857, `_bio_sec_of`:21860, `_bio_pt`:21863, `_bio_lp`:21868, `_bio_la`:21872, `_bio_dir`:21876, `_bio_hex_r`:21879, `_bio_apo`:21884, `_bio_open_angles`:21890, `_bio_si`:21900, `_bm`:21906, `_bsph`:21911, `_blow`:21914, `_bcone`:21925, `_bbox`:21928, `_bp`:21931, `_bq`:21936, `_bio_glass_mat`:21940, `_bio_water_mat`:21953, `_bio_mat`:21965

## 21975-22347  building blocks

`_bio_inst`:21976, `_bio_add`:21982, `_bio_model`:21985, `_bio_nature_mesh`:21991, `_bio_flush`:22025, `_bio_bar`:22060, `_bio_slab`:22073, `_bio_body`:22088, `_bio_cyl_col`:22101, `_bio_hexmesh`:22114, `_bio_hexslab`:22126, `_bio_hexpt`:22132, `_bio_gridshell`:22139, `_bio_rail`:22246, `_bio_rail_arc`:22251, `_bio_disc_deck`:22263, `_bio_ring_deck`:22269, `_bio_helix`:22280, `_bio_pillar`:22300, `_bio_cafe`:22306, `_bio_fence_line`:22320, `_bio_fence_seg`:22325, `_bio_pen`:22335

## 22348-22849  building

`_build_biosphere`:22349, `_build_biosphere_legacy`:22353, `_bio_text`:22515, `_bio_plaque`:22533, `_bio_ticket_hall`:22547, `_on_foot_collision_guard`:22603, `_bio_inside`:22613, `_bio_pass_ok`:22616, `_ticket_near`:22620, `_bio_buy_pass`:22625, `_bio_gates_update`:22641, `_bio_gate_tick`:22667, `_bio_tunnel`:22679, `_bio_grounds`:22732, `_bio_dome`:22778, `_bio_deck_mats`:22846

## 22850-23005  garden planting

`_bio_free`:22851, `_bio_spot`:22868, `_bio_garden`:22876, `_bio_pine`:22917, `_bio_tree`:22920, `_bio_big_tree`:22930, `_bio_rock`:22935, `_bio_pond`:22938, `_bio_particles`:22942, `_bio_mist`:22970, `_bio_mini_dome`:22999

## 23006-23413  the four layouts

`_bio_winter`:23007, `_bio_spring`:23099, `_bio_summer`:23224, `_bio_autumn`:23308

## 23414-23684  animals

`_bio_spawn`:23415, `_bio_load_animal`:23487, `_bio_make_quad`:23508, `_bio_load_bird`:23585, `_bio_make_penguin`:23605, `_bio_make_bird`:23627, `_bio_make_flamingo`:23651, `_bio_make_butterfly`:23672

## 23685-23822  animation, spotting and rewards

`_bio_stuck_check`:23690, `_biosphere_tick`:23708, `_bio_animate`:23723, `_bio_spot_check`:23803, `_bio_spotted`:23815, `_smoke_biosphere`:23819

## 23823-24340  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:23910, `_wear_piece`:23913, `_wear_mat`:23936, `_person_index`:23952, `_dress`:23975, `_smoke_style`:24081, `_style_shots`:24232, `_npc_look`:24304

## 24341-24494  your look: apply, save, share

`_look_clean`:24345, `_look_pack`:24360, `_owns`:24366, `_apply_look`:24371, `_relic_model`:24382, `_fc_mesh_mat`:24447, `_relic_refresh`:24450, `_relic_tick`:24464, `_peer_style`:24475

## 24495-24922  stores and the wardrobe

`_style_today`:24514, `_style_items`:24517, `_style_cat`:24525, `_style_price`:24528, `_style_deal`:24542, `_style_price_base`:24555, `_relic_stock`:24562, `_build_style_panel`:24574, `_open_store`:24614, `_open_wardrobe`:24633, `_style_close`:24636, `_style_finish`:24640, `_sync_old_avatar`:24655, `_style_tabs_for`:24662, `_refresh_style`:24667, `_style_body_rows`:24818, `_style_set_tab`:24835, `_style_step`:24839, `_style_color`:24844, `_style_pick`:24849, `_style_buy`:24884, `_ach_relics_check`:24906, `_style_face_camera`:24911

## 24923-25390  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:24959, `_ga_text`:24965, `_ga_box`:24982, `_build_galleria`:24998, `_ga_inner_tick`:25139, `_ga_shell`:25155, `_ga_inside`:25205, `_bio_cyl_col_on`:25208, `_ga_models`:25220, `_ga_lbox`:25235, `_ga_ltext`:25249, `_ga_store`:25256, `_bio_cafe_on`:25358, `_ga_mannequins`:25366

## 25391-25542  featured outfits and the Sky Run

`_ga_featured_look`:25404, `_build_ga_fun`:25425, `_ga_fun_tick`:25470, `_sky_finish`:25497, `_extra_near`:25516, `_extra_open`:25525, `_store_near`:25534

## 25543-25639  v0.41: THE SKY GARDEN

`_sg_now`:25597, `_sg_progress`:25600, `_sg_time`:25606, `_sg_stock`:25613, `_sg_mut_roll`:25628

## 25640-25777  building

`_sg_box`:25641, `_sg_text`:25647, `_build_sky_garden`:25661, `_sg_seed_spot`:25772, `_sg_codex_spot`:25775

## 25778-25958  plants

`_sg_plant_model`:25779, `_sg_refresh_all`:25884, `_sg_refresh`:25888, `_sky_garden_tick`:25924, `_sg_ready_count`:25943, `_sg_boot_note`:25950

## 25959-26078  interacting

`_sg_near`:25960, `_sg_button_text`:25983, `_sg_value`:25996, `_sg_interact`:26000, `_sg_buy`:26016, `_sg_plant`:26038, `_sg_harvest`:26049

## 26079-26322  the garden screen

`_build_sg_panel`:26080, `_sg_open`:26115, `_sg_close`:26124, `_sg_row`:26128, `_sg_refresh_panel`:26143, `_sg_pick_buy`:26188, `_sg_pick_plant`:26192, `_smoke_car_barriers`:26198, `_smoke_sky_garden`:26239

## 26323-26361  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26354, `_pass_day`:26357

## 26362-26393  album

`_album_pages`:26363, `_album_claim`:26378

## 26394-26445  season

`_season_index`:26395, `_season_tick`:26398, `_season_xp`:26407, `_season_tier`:26410, `_season_reward`:26413, `_season_claim`:26427

## 26446-26453  Harbor Night

`_harbor_night`:26447

## 26454-26485  check-in calendar

`_cal_tick`:26455

## 26486-26662  the panel

`_build_hp_panel`:26487, `_open_pass`:26522, `_hp_open`:26525, `_hp_close`:26532, `_hp_row`:26536, `_hp_bar`:26551, `_hp_refresh`:26555, `_smoke_pass`:26600

## 26663-26901  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:26667, `_cash_pill_tick`:26675, `_build_lb`:26713, `_open_lb`:26759, `_close_lb`:26767, `_lb_pick`:26771, `_lb_headers`:26776, `_lb_url`:26780, `_lb_me`:26783, `_lb_level`:26788, `_lb_test_run`:26798, `_lb_tick`:26805, `_lb_upload`:26813, `_lb_fetch`:26823, `_lb_got`:26831, `_lb_value`:26844, `_lb_refresh_ui`:26855

## 26902-27465  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:26927, `_market_near`:27006, `_build_gear`:27016, `_gear_piece`:27024, `_pet_m`:27069, `_pet_eyes`:27083, `_build_pet`:27090, `_pet_nose`:27228, `_pet_anim`:27231, `_market_apply`:27242, `_market_tick`:27266, `_build_market_panel`:27291, `_open_market`:27317, `_close_market`:27324, `_refresh_market`:27328, `_market_pick`:27381, `_toggle_board`:27419, `_board_tick`:27429

## 27466-27710  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:27498, `_ds_label`:27517, `_build_display`:27531, `_ds_got`:27611, `_ds_sorted`:27620, `_ds_render_board`:27634, `_ds_render_news`:27660, `_display_tick`:27681

## 27711-27889  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:27728, `_toggle_streamer`:27815, `_streamer_badge_tap`:27831, `_streamer_tick`:27835

## 27890-27926  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:27896, `_car_back`:27903, `_car_park_tick`:27910

## 27927-28023  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:27931, `_bus_eta`:27985, `_bus_displays_tick`:28001

## 28024-28315  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28042, `_treasure_pick`:28045, `_treasure_spot`:28054, `_treasure_district`:28058, `_treasure_clue`:28070, `_treasure_prop`:28083, `_tp_part`:28086, `_tp_sphere`:28096, `_tp_cyl`:28104, `_treasure_prop_side`:28113, `_build_treasure_props`:28125, `_build_treasure`:28169, `_treasure_dir_char`:28238, `_treasure_tick`:28247, `_treasure_claim`:28301

## 28316-28416  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28317, `_halo_mat`:28349, `_smoke_treasure`:28374

## 28417-28740  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28438, `_fm_send`:28441, `_fm_area`:28447, `_fm_glow_mesh`:28463, `_fm_block_reason`:28481, `_fm_start`:28493, `_fm_announce`:28521, `_fm_finish`:28524, `_fm_msg`:28542, `_fm_check_paid`:28593, `_fm_tick`:28611, `_smoke_findme`:28667

## 28741-28851  v0.24.2: road map (for moving people off the road)

`_floor_note`:28747, `_floor_disc`:28761, `_floor_top`:28770, `_ground_at`:28788, `_note_road`:28806, `_on_road`:28813, `_ped_curb`:28823, `_curb_spot`:28833

## 28852-29147  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:28874, `_ex_grid`:28882, `_ex_lamps`:28917, `_ex_umbrella`:28940, `_ex_yards`:28947, `_build_expansion`:28962, `_expand_shots`:29125

## 29148-29342  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29189, `_v27_near_cross`:29281, `_v27_near_any_road`:29288, `_v27_in_district`:29294, `_sea_tick`:29308, `_sea_tow`:29327

## 29343-30010  Harbor Loop sky train

`_sky_build_path`:29394, `_sky_pos`:29435, `_sky_dir`:29449, `_sky_project`:29454, `_sky_trip_time`:29473, `_sky_trip_dist`:29479, `_sky_now`:29490, `_sky_state`:29493, `_sky_time_at_station`:29508, `_sky_next_arrival`:29515, `_build_skytrain`:29528, `_sky_make_car`:29680, `_sky_skin`:29717, `_sky_place_trains`:29737, `_sky_build_station`:29756, `_sky_near`:29821, `_sky_fmt`:29830, `_sky_enter`:29834, `_sky_leave_platform`:29852, `_sky_board`:29862, `_sky_alight`:29876, `_sky_action`:29890, `_sky_tick`:29907, `_sky_camera`:29947, `_tour_today`:29963, `_tour_stamp`:29966, `_sky_hud`:29989

## 30011-30384  Day and night

`_toggle_weather`:30094, `_refresh_weather_button`:30100, `_game_hour`:30106, `_day_key`:30118, `_night_setup`:30133, `_night_scan_mesh`:30223, `_daynight_tick`:30248, `_daynight_apply`:30257, `_daynight_lights`:30369, `_cycle_day_mode`:30374, `_refresh_time_button`:30381

## 30385-31022  v0.27 smoke test and screenshots

`_smoke_v27`:30386, `_city_shots`:30591

## 31023-31439  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31057, `_ap_plane`:31233, `_ap_truck`:31253, `_ap_baggage_train`:31294, `_ap_loop_pos`:31307, `_ap_loop_len`:31323, `_ap_flight_at`:31329, `_ap_tick`:31353, `_airport_ped_plan`:31376, `_smoke_airport`:31396

## 31440-31953  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:31454, `_nav_spot`:31461, `_nav_idx`:31465, `_nav_pos`:31472, `_nav_blocked`:31476, `_nav_nearest_free`:31486, `_nav_bfs`:31514, `_nav_build`:31558, `_stroller`:31629, `_stroll_place`:31645, `_stroll_next`:31666, `_nav_clear_line`:31700, `_stroll_aim`:31711, `_strollers_tick`:31743, `_smoke_strollers`:31838

## 31954-32114  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:31989, `_dir_fmt`:31992, `_signpost_spot`:31995, `_build_signposts`:32012

## 32115-32211  the Directions panel and chip

`_build_dir_panel`:32116, `_open_dir`:32158, `_dir_close`:32167, `_dir_pick`:32171, `_dir_stop`:32176, `_dir_stop_and_close`:32181, `_dir_tick`:32185

## 32212-32753  v0.44: Grand Central

`_gc_mesh`:32241, `_gc_mat`:32274, `_gc_glass`:32283, `_gb`:32293, `_gb_solid`:32299, `_gb_flush`:32303, `_gc_tree`:32333, `_gc_text`:32338, `_gc_planter`:32353, `_gc_kiosk`:32359, `_goods_color`:32389, `_goods_mat`:32392, `_kiosk_goods`:32396, `_build_grand_central`:32474, `_build_gc_towers`:32642, `_gc_tick`:32737

## 32754-33045  v0.44: filling the empty land

`_loft`:32771, `_fill_clear`:32813, `_build_fill`:32823, `_hg_in_lake`:32871, `_hg_path`:32875, `_floor_note_rot`:32883, `_build_gardens`:32891, `_build_fan_plaza`:33001

## 33046-33080  v0.45: hover car underglow

`_car_underglow`:33049

## 33081-33245  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33082

## 33246-33277  v0.47: street stalls downtown

`_build_street_stalls`:33250, `_cull_people_in`:33270

## 33278-33376  v0.48: places that open as you level up

`_place_lock_of`:33291, `_place_root`:33297, `_place_unlocked`:33300, `_build_place_signs`:33308, `_places_refresh`:33353, `_places_tick`:33370

## 33377-33421  v0.50: city careers

`_career_rank_name`:33402, `_career_mult`:33405, `_career_block_reason`:33410, `_career_start`:33413, `_career_end`:33418

## 33422-33472  v0.52: careers as clear job loops

`_cid`:33449, `_career_target`:33463, `_career_tick`:33470

## 33473-33480  taxi

`_taxi_meter`:33474

## 33481-33484  paramedic

(no functions)

## 33485-33489  police

`_career_chase_over`:33487

## 33490-33495  firefighter

`_fire_aimed`:33491

## 33496-33505  the step bar

`_career_bar_text`:33499, `_career_hud`:33503

## 33506-33532  cut scenes

`_cs_skip`:33524

## 33533-33537  siren

(no functions)

## 33538-33549  the Careers panel

`_build_career_panel`:33539, `_open_careers`:33542, `_career_close`:33546

## 33550-33973  v0.50: homes

`_home_door_spots`:33590, `_build_homes`:33605, `_home_labels`:33634, `_home_door_near`:33643, `_home_origin`:33652, `_home_slot_near`:33655, `_home_exit_near`:33666, `_home_btn`:33673, `_home_interact`:33686, `_home_buy`:33705, `_home_default_layout`:33719, `_home_enter`:33727, `_home_leave`:33747, `_hm`:33755, `_home_build_room`:33774, `_home_refresh_room`:33883, `_furni_build`:33897

## 33974-34309  decorating

`_build_home_panels`:33975, `_open_homes`:34020, `_home_row_go`:34030, `_home_panel_close`:34050, `_deco_open`:34054, `_deco_pick`:34077, `_smoke_careers_homes`:34100

## 34310-34444  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34314, `_home_slots`:34322, `_home_ring`:34349, `_furni_cat`:34355, `_home_fix_layout`:34361, `_home_build_layout`:34389

## 34445-34878  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:34508, `_ch_homes`:34514, `_ch_step_text`:34521, `_ch_step_done`:34532, `_ch_target`:34546, `_ch_finish_chapter`:34555, `_chapters_tick`:34577, `_hud_top_stack`:34617, `_build_chapters_ui`:34647, `_chapters_restart_ask`:34689, `_chapters_restart`:34692, `_chapters_text`:34702, `_open_chapters`:34722, `_chapters_close`:34729, `_smoke_chapters`:34733, `_step_sound`:34854

## 34879-34917  v0.51.1: join and leave messages

`_announce_join`:34886, `_announce_already_here`:34905, `_announce_leave`:34913

## 34918-35182  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:34934, `_shot_tick`:34940, `_draw_shot_icon`:34972, `_shot_enter`:34981, `_shot_exit`:34995, `_shot_release_controls`:35007, `_shot_stick_zone`:35014, `_shot_input`:35017, `_smoke_photo`:35089

## 35183-35481  v0.51.3: stream joiners

`_viewer_count`:35203, `_stream_join_check`:35209, `_stream_join_start`:35216, `_sj_streamer`:35233, `_stream_join_tick`:35242, `_stream_join_land`:35266, `_sj_welcome`:35282, `_smoke_stream_join`:35316, `_career_shot`:35399

## 35482-35598  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:35486, `_st_restore`:35524, `_smoke_streamer_clean`:35545, `_world_bio_passport`:35596

