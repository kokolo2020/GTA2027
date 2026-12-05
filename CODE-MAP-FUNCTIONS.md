# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-694  Core (unlabelled)

`_symbol_font`:309, `_ready`:321, `_surf_texture`:637, `_surface_material`:659

## 695-767  v0.34.6: futuristic towers for the old city

`_future_tower`:699

## 768-846  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:775, `_skin_common`:810, `_future_wall`:818, `_future_roof`:832, `_future_pave`:840

## 847-907  v0.34.4: futuristic road surface

`_road_textures`:854, `_future_road`:888

## 908-2116  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:927, `_real_tex`:968, `_real_setup`:976, `_real_kind`:997, `_realify`:1003, `_real_glass`:1040, `_make_window_textures`:1060, `_material`:1093, `_box`:1118, `_sign`:1140, `_build_world`:1152, `_future_kiosk`:1263, `_build_collectibles`:1289, `_auto_collect_tick`:1322, `_find_count`:1343, `_nearest_find`:1350, `_destination`:1364, `_toggle_activity`:1400, `_collect_find`:1429, `_owned_count`:1444, `_ridge_open`:1451, `_ridge_count`:1455, `_nearest_ridge`:1462, `_apply_car`:1476, `_tune_level`:1506, `_tune_cost`:1509, `_car_stats`:1515, `_buy_tune`:1522, `_open_tune`:1543, `_back_to_garage`:1549, `_refresh_tune`:1553, `_bay_open`:1564, `_area_open`:1567, `_bay_count`:1570, `_nearest_bay`:1577, `_build_bay`:1591, `_check_bay`:1644, `_discover_bay`:1657, `_north_count`:1670, `_north_open`:1677, `_nearest_north`:1680, `_check_north`:1694, `_discover_north`:1707, `_prop`:1720, `_collider`:1734, `_first_mesh`:1744, `_scatter`:1753, `_prop_stretch`:1787, `_north_token`:1796, `_nm_roads`:1823, `_prop_big`:1838, `_nm_near_cross`:1854, `_build_north`:1861, `_build_nm_blocks`:1978, `_build_north_landscape`:2063, `_nm_free`:2090, `_build_landscape`:2100

## 2117-2619  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2118, `_online_toggle`:2132, `_online_autostart`:2158, `_online_connect`:2177, `_online_stop`:2184, `_online_next_ref`:2195, `_online_send`:2199, `_online_join_frame`:2203, `_online_pos_frame`:2206, `_online_tick`:2215, `_online_handle`:2256, `_online_clean_name`:2320, `_online_peer_update`:2329, `_online_make_peer`:2399, `_peer_look`:2440, `_online_tint`:2497, `_paint_mat`:2513, `_online_update_peers`:2525, `_online_clear_peers`:2605, `_online_refresh_button`:2610

## 2620-2792  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2700, `_marina_count`:2703, `_nearest_marina`:2710, `_check_marina`:2724, `_discover_marina`:2737, `_shop_available`:2750, `_nearest_shop`:2753, `_premium_cars`:2761, `_glass`:2768, `_shop_building`:2774, `_shop_pad`:2784

## 2793-3312  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2794, `_bus_last`:2797, `_build_bus`:2800, `_bus_boxes`:2827, `_bus_skin`:2837, `_bus_side`:2850, `_bus_reset`:2853, `_bus_text`:2862, `_bus_tick`:2867, `_bus_near`:2907, `_bus_board`:2918, `_bus_alight`:2933, `_build_marina`:2947, `_set_hat`:3057, `_build_hat`:3060, `_cyl`:3125, `_hat_part`:3134, `_apply_avatar`:3143, `_shop_count`:3155, `_shop_open`:3165, `_shop_step`:3183, `_shop_close`:3189, `_owned_text`:3202, `_refresh_shop`:3205, `_shop_action`:3258, `_journal_flip`:3309

## 3313-3367  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3324, `_xp`:3327, `_level_for`:3334, `_level`:3342, `_level_text`:3345, `_check_level`:3355

## 3368-3470  v0.11.0: online police vs thief

`_orole_ready`:3369, `_orole_start`:3372, `_orole_end`:3399, `_orole_tick`:3408

## 3471-4419  v0.10.0: chase mode (offline)

`_chase_open`:3472, `_chase_clear`:3477, `_chase_make_unit`:3491, `_chase_spawn_point`:3521, `_chase_start`:3530, `_chase_end`:3566, `_chase_steer`:3585, `_chase_roadblock`:3621, `_chase_heli_build`:3666, `_chase_extras`:3692, `_chase_tick`:3719, `_start_trial`:3783, `_cancel_trial`:3810, `_check_trial`:3815, `_finish_trial`:3832, `_trial_count`:3848, `_open_trials`:3855, `_refresh_trials`:3859, `_update_gate`:3871, `_slab`:3889, `_build_ridge`:3907, `_check_ridge`:3975, `_discover`:3988, `_mission_progress`:4002, `_check_missions`:4064, `_open_garage`:4075, `_open_journal`:4080, `_close_sub`:4085, `_bar`:4088, `_refresh_garage`:4092, `_garage_step`:4117, `_garage_action`:4121, `_refresh_journal`:4141, `_visited_shops`:4174, `_build_panels`:4181, `_build_player`:4341, `_build_car`:4379, `_try_model`:4408

## 4420-5106  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4421, `_kshader`:4495, `_ksync`:4501, `_kskin`:4516, `_make_kperson`:4522, `_hat_y`:4586, `_sit_drop`:4589, `_kplay`:4592, `_kpeople_tick`:4602, `_pose_person`:4631, `_pose_limbs`:4648, `_person_lift`:4710, `_snap_crowd_feet`:4723, `_people_life_tick`:4739, `_life_one`:4776, `_cull_person`:4786, `_recolor_car_model`:4794, `_apply_car_model`:4808, `_landmark`:4828, `_label`:4838, `_button`:4845, `_panel`:4857, `_build_hud`:4867

## 5107-5225  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5113, `_menu_tab`:5119, `_watch_tick`:5142, `_watch_count`:5184, `_online_pill_tap`:5191, `_online_pill_tick`:5197, `online_config_ok`:5223

## 5226-5263  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5229, `_offroad`:5235, `_ground_near`:5248, `_collectibles_on_road`:5255

## 5264-5403  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5276, `_build_quest_offer`:5280, `_quest_offer_tick`:5310, `_quest_auto_pick`:5360, `_quest_accept`:5375, `_quest_decline`:5389, `_quest_stop`:5395

## 5404-5771  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5428, `_holo_material`:5437, `_build_future`:5445, `_build_neon`:5459, `_model_profile`:5528, `_model_body_box`:5551, `_build_holograms`:5565, `_holo_tick`:5615, `_build_sky_traffic`:5632, `_sky_hover_car`:5650, `_sky_drone`:5697, `_sky_traffic_tick`:5741, `_future_lights`:5760

## 5772-6271  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5831, `_crew_col`:5839, `_peer_crewmate`:5842, `_set_ring_color`:5845, `_level_color`:5872, `_tier_color`:5885, `_my_ach_tier`:5888, `_style_ring`:5895, `_social_peer_extras`:5943, `_social_tag`:5957, `_my_tag_extra`:5969, `_soc_send`:5982, `_social_msg`:5997, `_social_accept`:6036, `_social_go`:6057, `_soc_friend`:6076, `_soc_invite`:6083, `_soc_goto`:6088, `_soc_high_five`:6096, `_soc_gift`:6116, `_soc_crew_invite`:6133, `_gift_day_check`:6140, `_crew_create`:6146, `_crew_cycle_color`:6156, `_crew_leave`:6161, `_crew_mate_near`:6169, `_crew_board`:6177, `_build_social`:6196, `_social_online`:6258, `_open_social`:6262, `_close_social`:6268

## 6272-6522  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6275, `_track_pos`:6284, `_social_row_button`:6295, `_refresh_social`:6302, `_on_dance_floor`:6364, `_toggle_dance`:6367, `_build_dance_floor`:6375, `_social_tick`:6401, `_photo`:6473

## 6523-7018  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6545, `_game_state`:6553, `_build_arcade`:6565, `_c4_empty`:6616, `_c4_drop_row`:6622, `_c4_winner`:6628, `_c4_bot_move`:6649, `_c4_code`:6678, `_c4_ready`:6684, `_c4_tap`:6687, `_c4_check`:6708, `_c4_tick`:6732, `_rx_ready`:6759, `_rx_start`:6762, `_rx_tap`:6776, `_rx_send_time`:6801, `_rx_resolve`:6808, `_rx_tick`:6834, `_mem_start`:6849, `_mem_tap`:6865, `_mem_finish`:6880, `_mem_tick`:6896, `_mem_board_text`:6903, `_build_arcade_panel`:6914, `_refresh_arcade_panel`:6957

## 7019-7312  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7082, `_quiz_slot`:7085, `_quiz_question`:7095, `_quiz_bot_score`:7124, `_in_quiz`:7133, `_build_quiz`:7136, `_quiz_answer`:7206, `_quiz_msg`:7219, `_quiz_board`:7227, `_quiz_tick`:7237, `_quiz_refresh`:7279

## 7313-9034  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7484, `_sites_found`:7487, `_sites_total`:7490, `_bits`:7493, `_ach_value`:7500, `_ach_tick`:7555, `_ach_check`:7580, `_ach_by_id`:7616, `_ach_msg`:7622, `_build_ach`:7635, `_ach_show`:7666, `_open_ach`:7686, `_close_ach`:7692, `_refresh_ach`:7696, `_ach_num`:7727, `_minimap_tap`:7730, `_menu_go`:7737, `_menu_stay`:7742, `_menu_call_car`:7746, `_toggle_clean_hud`:7752, `_go_raid`:7758, `_go_my_world`:7762, `_go_work`:7766, `_toggle_fx`:7770, `_show_profile`:7782, `_refresh_menu_buttons`:7792, `_clean_hud_tick`:7806, `_draw_joystick`:7847, `_input`:7852, `_touch_text_focus`:7955, `_stick_zone`:7979, `_notification`:7983, `_physics_process`:8000, `_follow_camera`:8157, `_follow_walk_camera`:8202, `_interact`:8225, `_refresh_hud`:8387, `_open_panel`:8516, `_layout_panels`:8546, `_toggle_menu`:8573, `_rescue`:8619, `_cash_note`:8653, `_show_cash_log`:8671, `_show_toast`:8688, `_save_progress`:8692, `_load_progress`:8805

## 9035-12229  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9036, `_radio_voice`:9039, `_radio_make`:9072, `_radio_set`:9143, `_radio_play`:9165, `_radio_next`:9170, `_radio_talk_line`:9174, `_radio_caption`:9195, `_radio_refresh`:9203, `_process`:9216, `_build_peds`:9267, `_update_peds`:9378, `_update_ped`:9397, `_smoke_test`:9451, `_smoke_chase`:10104, `_smoke_orole`:10137, `_smoke_levels`:10166, `_smoke_bus`:10207, `_smoke_chase_extras`:10292, `_smoke_marina`:10320, `_blocked_at`:10422, `_blocker`:10437, `_on_screen`:10450, `_wait_radio`:10455, `_smoke_radio_peds`:10462, `_smoke_typed_chat`:10532, `_smoke_chat_touch`:10551, `_smoke_cafe`:10572, `_smoke_boutique`:10598, `_smoke_models`:10626, `_smoke_garage_ridge`:10650, `_save_shot`:11026, `_sky_shots`:11036, `_pet_shots`:11065, `_tracker_shots`:11100, `_infected_shots`:11134, `_dayrun_shots`:11185, `_barista_shots`:11264, `_jobs_shots`:11299, `_myworld_shots`:11381, `_raid_shots`:11459, `_exotic_shots`:11563, `_legend_shots`:11588, `star_ok_check`:11646, `_boss_shots`:11650, `_paris_shots`:11747, `_people_shots`:11977, `_shots`:12018, `_shot_car`:12212, `_capture_preview`:12222

## 12230-12878  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12297, `_downtown_count`:12300, `_nearest_downtown`:12307, `_check_downtown`:12321, `_discover_downtown`:12334, `_box_batch`:12348, `_model_batch`:12368, `_cut_ranges`:12422, `_dt_ranges`:12434, `_dt_has`:12441, `_dt_near_cross`:12447, `_place`:12453, `_signal_pole`:12464, `_cyl_batch`:12483, `_city_signals`:12507, `_ensure_light_mats`:12558, `_city_lamps`:12568, `_build_downtown`:12612, `_dt_block`:12812, `_downtown_token`:12818, `_build_park`:12835, `_build_plaza`:12864

## 12879-12982  old city and Bay details

`_build_city_detail`:12880

## 12983-13392  traffic

`_build_traffic`:12984, `_path_sample`:13079, `_light_look`:13093, `_light_green`:13101, `_traffic_place`:13105, `_traffic_blocked_by`:13117, `_traffic_tick`:13129, `_smoke_downtown`:13235, `_skyline_shot`:13347, `_skyline_shots`:13355

## 13393-13761  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13439, `_web_scale`:13502, `_web_fps_tick`:13512, `_world_to_uv`:13537, `_map_angle`:13540, `_build_minimap`:13548, `_open_map`:13621, `_close_map`:13632, `_mini_point`:13639, `_site_markers`:13643, `_draw_arrow`:13675, `_draw_minimap`:13682, `_draw_full_map`:13729, `_minimap_tick`:13754

## 13762-14042  camera views

`_build_view_controls`:13763, `_sky_grade`:13805, `_cycle_view`:13820, `_apply_view`:13830, `_hide_labels`:13874, `_unfade`:13880, `_bake_map`:13886, `_shot_stats`:13936, `_view_shots`:13939, `_smoke_views`:13980

## 14043-14290  v0.17.0: level-up celebration

`_build_level_fx`:14054, `_draw_level_rays`:14091, `_level_fx_tick`:14101, `_level_sound`:14106, `_fx_material`:14148, `_level_up_fx`:14156, `_smoke_level_fx`:14257, `_levelup_shots`:14266

## 14291-14412  v0.18.0: walk-in stadium

`_collider_yaw`:14296, `_build_stadium_walls`:14307, `_look`:14335, `_smoke_stadium_eye`:14344, `_stadium_shots`:14382

## 14413-14587  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14437, `_arrow_mesh`:14449, `_build_guidance`:14472, `_guide_target`:14497, `_guidance_tick`:14539, `_draw_hud_arrow`:14565

## 14588-14773  checkpoints

`_build_checkpoints`:14589, `_refresh_checkpoints`:14634, `_check_checkpoints`:14640, `_activate_checkpoint`:14650, `_checkpoint_spawn`:14671, `_spawn_at_checkpoint`:14676, `_draw_checkpoint_icon`:14692, `_smoke_guidance_checkpoints`:14698, `_guide_shots`:14748

## 14774-15052  v0.18.0: Harbor Dome social hub

`_hub_seat`:14832, `_build_hub`:14836

## 15053-15103  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15054, `_xm_mesh`:15063, `_xm_tree`:15071

## 15104-15427  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15107, `_gt_surface`:15122, `_xm_grand_tree`:15132, `_lux_mat`:15247, `_lux_part`:15263, `_lux_box`:15266, `_lux_cyl`:15271, `_lux_ball`:15279, `_lux_new`:15287, `_lux_commit`:15292, `_lux_sofa_mesh`:15296, `_lux_chair_mesh`:15326, `_lux_table_mesh`:15346, `_lux_pouf_mesh`:15361, `_lux_batch`:15376, `_hub_christmas`:15392

## 15428-15583  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15429

## 15584-15832  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15587, `_vx_cyl`:15594, `_vx_ball`:15602, `_vx_ring`:15610, `_hub_polish`:15618, `_hub_gate`:15641, `_hub_vip`:15703, `_hub_glass`:15816

## 15833-16047  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15834, `_build_hub_bots`:15859, `_seat_of`:15890, `_bubble`:15900, `_emote`:15956, `_hub_people_tick`:15970

## 16048-16166  seats

`_seat_taken`:16049, `_nearest_seat`:16057, `_seat_label`:16069, `_sit`:16085, `_stand_up`:16129, `_seated_tick`:16148

## 16167-16323  game panel

`_build_game_panel`:16168, `_open_game_panel`:16223, `_refresh_game_panel`:16242, `_play_robot`:16287, `_peer_at`:16301, `_opponent_name`:16308, `_pay`:16316

## 16324-16444  tic-tac-toe

`_ttt_ready`:16327, `_ttt_winner`:16333, `_ttt_bot_move`:16343, `_ttt_tap`:16369, `_ttt_code`:16389, `_ttt_check`:16395, `_ttt_tick`:16418

## 16445-16496  rock paper scissors

`_rps_ready`:16446, `_rps_pick`:16452, `_rps_resolve`:16470, `_rps_tick`:16494

## 16497-16579  online table messages

`_online_game_send`:16498, `_hub_game_msg`:16504

## 16580-16655  comedy show

`_joke_start`:16581, `_joke_tick`:16593, `_speak`:16619, `_play_rimshot`:16628

## 16656-17556  quick chat and emotes

`_build_chat`:16679, `_chat_toggle_to`:16796, `_chat_log_add`:16804, `_chat_area`:16810, `_chat_near_count`:16828, `_chat_tick`:16837, `_toggle_chat`:16886, `_chat_fit`:16901, `_chat_clean`:16907, `_chat_wrap`:16924, `_chat_send_text`:16946, `_typing`:16969, `_say`:16972, `_do_emote`:16988, `_smoke_hub`:16997, `_chat_shots`:17171, `_cafe_shots`:17196, `_shop_shots`:17244, `_car_shots`:17293, `_outfit_shots`:17324, `_hub_shots`:17372, `_sg_on_terrace`:17507, `_people_only`:17510, `_people_only_keep_cars_out`:17514, `_car_barrier`:17526, `_hub_keep_cars_out`:17540

## 17557-17722  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17566, `_feed_add`:17575, `_feed_render`:17581, `_feed_tick`:17609, `_online_event_send`:17618, `_at_pvp_table`:17625, `_game_name`:17632, `_send_lfp`:17635, `_lfp_msg`:17652, `_accept_invite`:17673

## 17723-17964  v0.18.2: nickname and HUD relayout

`_nick_rude`:17735, `_clean_nick`:17750, `_build_nick_panel`:17762, `_open_nick`:17800, `_random_nick`:17809, `_save_nick`:17815, `_close_nick`:17834, `_refresh_nick_button`:17843, `_relayout_hud`:17847, `_smoke_nick`:17884, `_nick_shots`:17916, `_smoke_sites_reachable`:17934

## 17965-18252  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17991, `_nearest_civic`:17998, `_check_civic`:18012, `_discover_civic`:18025, `_civ_ranges`:18038, `_civ_has`:18052, `_civ_near_cross`:18058, `_build_civic`:18064, `_civic_token`:18190, `_civic_shots`:18207, `_hub_focus`:18229

## 18253-18362  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18324, `_in_rw_lot`:18327, `_box_batch_rot`:18330, `_multi_collider`:18348

## 18363-18690  circuit geometry

`_cr_point`:18364, `_rw_build_path`:18378, `_rw_dir`:18406, `_rw_bend`:18411, `_ribbon`:18417, `_rw_band`:18437, `_rw_keepout`:18455, `_build_raceway`:18464, `_build_rw_parking`:18498, `_build_rw_pits`:18543, `_build_rw_track`:18580, `_build_rw_trackside`:18621

## 18691-18788  race car rental

`_model_key`:18692, `_race_car_start`:18695, `_tint_ghost`:18733, `_race_car_end`:18746, `_race_keep_cars_out`:18771

## 18789-18803  speed effects

`_eff_max`:18790, `_eff_accel`:18801

## 18804-18854  track helpers

`_rw_seg_progress`:18805, `_rw_track_dist`:18825, `_rw_point_dist`:18836, `_rw_player_progress`:18843, `_rw_target`:18849

## 18855-19091  events

`_rec_stop`:18856, `_rw_place`:18872, `_rw_grid_pos`:18879, `_rw_start`:18884, `_rw_spawn_ai`:18916, `_rw_ai_place`:18940, `_rw_tick`:18951, `_rw_ai_tick`:19004, `_rw_lap_done`:19046, `_rw_finish`:19058, `_rw_fmt`:19089

## 19092-19144  boosters and spikes

`_rw_buy`:19093, `_rw_use_boost`:19111, `_rw_use_spike`:19119, `_rw_drop_spike_at`:19130

## 19145-19202  online races

`_race_msg`:19146, `_join_race`:19168

## 19203-19558  raceway panel, HUD, board

`_build_raceway_ui`:19204, `_rw_layout`:19264, `_rw_open`:19271, `_rw_close`:19277, `_rw_refresh_panel`:19281, `_rw_refresh_board`:19294, `_rw_hud`:19306, `_peer_car_model`:19330, `_smoke_raceway`:19340, `_race_shots`:19521

## 19559-19766  v0.22.0: Call Car

`_call_block_reason`:19565, `_call_spot`:19582, `_call_car`:19613, `_play_horn`:19637, `_smoke_follow_call`:19661, `_follow_shots`:19734

## 19767-20240  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19798, `_walk_speed`:19808, `_place_portal_button`:19814, `_portal_pressed`:19821, `_build_travel`:19829, `_toggle_run`:19934, `_refresh_run`:19938, `_hud_v23_tick`:19946, `_travel_block_reason`:19978, `_travel_open`:19998, `_open_travel`:20004, `_open_worlds`:20010, `_open_case`:20016, `_case_step`:20028, `_case_refresh`:20032, `_case_submit`:20036, `_close_case`:20045, `_sky_go`:20049, `_close_worlds`:20059, `_refresh_worlds`:20063, `_world_go`:20069, `_close_travel`:20076, `_refresh_travel`:20080, `_travel_to`:20088, `_smoke_travel`:20115, `_v23_shots`:20153

## 20241-20314  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20248, `_qr_button`:20263, `_qr_layout`:20302, `_smoke_qr`:20308

## 20315-20751  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20335, `_open_crate`:20351, `_build_crate_ui`:20368, `_crate_pick`:20455, `_crate_reveal`:20478, `_crate_draw_car`:20505, `_crate_confetti`:20524, `_crate_sound`:20549, `_crate_drive`:20575, `_feed_add_system`:20605, `_smoke_crate`:20608, `_crate_shots`:20656

## 20752-21420  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20793, `_quick_today`:20798, `_quick_is_done`:20801, `_quick_left`:20804, `_quick_next`:20811, `_quick_fix_target`:20824, `_quick_daily_check`:20838, `_quick_complete`:20852, `_quick_side`:20886, `_build_quick_props`:20904, `_cafein_shots`:21056, `_comeback_shots`:21154, `_daily_shots`:21233, `_quick_props_refresh`:21275, `_quick_fx`:21279, `_play_coin`:21295, `_smoke_quick`:21312

## 21421-21571  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21430, `_quest_nearby`:21485, `_open_quests`:21492, `_close_quests`:21499, `_refresh_quests`:21503, `_quest_pick`:21529, `_quest_mode`:21543, `_smoke_quests`:21546

## 21572-21606  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21576, `_my_tag_tick`:21579

## 21607-21921  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21624, `_fc_torus`:21634, `_fc_pearl`:21642, `_fc_chrome`:21652, `_fc_glass`:21661, `_fc_glow`:21671, `_fc_ghost`:21680, `_fc_holo`:21692, `_fc_mesh`:21702, `_fc_sphere`:21722, `_fc_capsule`:21730, `_fc_cone`:21738, `_build_food_court`:21747, `_food_court_tick`:21901

## 21922-22243  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21951, `_cm_bench`:21967, `_build_commons`:21980, `_commons_tick`:22202

## 22244-22558  v0.36: the daily puzzle

`_pz_today`:22267, `_pz_new`:22270, `_pz_neighbours`:22315, `_pz_flip`:22325, `_pz_done`:22330, `_pz_tap`:22338, `_pz_win`:22354, `_pz_reset`:22375, `_puzzle_near`:22379, `_open_puzzle`:22384, `_close_puzzle`:22392, `_pz_refresh_sign`:22396, `_build_puzzle_panel`:22404, `_pz_draw`:22435, `_smoke_chat`:22476, `_smoke_feet`:22514, `_smoke_commons`:22535

## 22559-22747  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22621, `_bio_theta`:22625, `_bio_sec_n`:22630, `_bio_sec_of`:22633, `_bio_pt`:22636, `_bio_lp`:22641, `_bio_la`:22645, `_bio_dir`:22649, `_bio_hex_r`:22652, `_bio_apo`:22657, `_bio_open_angles`:22663, `_bio_si`:22673, `_bm`:22679, `_bsph`:22684, `_blow`:22687, `_bcone`:22698, `_bbox`:22701, `_bp`:22704, `_bq`:22709, `_bio_glass_mat`:22713, `_bio_water_mat`:22726, `_bio_mat`:22738

## 22748-23120  building blocks

`_bio_inst`:22749, `_bio_add`:22755, `_bio_model`:22758, `_bio_nature_mesh`:22764, `_bio_flush`:22798, `_bio_bar`:22833, `_bio_slab`:22846, `_bio_body`:22861, `_bio_cyl_col`:22874, `_bio_hexmesh`:22887, `_bio_hexslab`:22899, `_bio_hexpt`:22905, `_bio_gridshell`:22912, `_bio_rail`:23019, `_bio_rail_arc`:23024, `_bio_disc_deck`:23036, `_bio_ring_deck`:23042, `_bio_helix`:23053, `_bio_pillar`:23073, `_bio_cafe`:23079, `_bio_fence_line`:23093, `_bio_fence_seg`:23098, `_bio_pen`:23108

## 23121-23622  building

`_build_biosphere`:23122, `_build_biosphere_legacy`:23126, `_bio_text`:23288, `_bio_plaque`:23306, `_bio_ticket_hall`:23320, `_on_foot_collision_guard`:23376, `_bio_inside`:23386, `_bio_pass_ok`:23389, `_ticket_near`:23393, `_bio_buy_pass`:23398, `_bio_gates_update`:23414, `_bio_gate_tick`:23440, `_bio_tunnel`:23452, `_bio_grounds`:23505, `_bio_dome`:23551, `_bio_deck_mats`:23619

## 23623-23778  garden planting

`_bio_free`:23624, `_bio_spot`:23641, `_bio_garden`:23649, `_bio_pine`:23690, `_bio_tree`:23693, `_bio_big_tree`:23703, `_bio_rock`:23708, `_bio_pond`:23711, `_bio_particles`:23715, `_bio_mist`:23743, `_bio_mini_dome`:23772

## 23779-24186  the four layouts

`_bio_winter`:23780, `_bio_spring`:23872, `_bio_summer`:23997, `_bio_autumn`:24081

## 24187-24457  animals

`_bio_spawn`:24188, `_bio_load_animal`:24260, `_bio_make_quad`:24281, `_bio_load_bird`:24358, `_bio_make_penguin`:24378, `_bio_make_bird`:24400, `_bio_make_flamingo`:24424, `_bio_make_butterfly`:24445

## 24458-24605  animation, spotting and rewards

`_bio_stuck_check`:24463, `_biosphere_tick`:24481, `_bio_animate`:24506, `_bio_spot_check`:24586, `_bio_spotted`:24598, `_smoke_biosphere`:24602

## 24606-25130  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24693, `_wear_piece`:24696, `_wear_mat`:24719, `_person_index`:24735, `_dress`:24758, `_smoke_style`:24871, `_style_shots`:25022, `_npc_look`:25094

## 25131-25284  your look: apply, save, share

`_look_clean`:25135, `_look_pack`:25150, `_owns`:25156, `_apply_look`:25161, `_relic_model`:25172, `_fc_mesh_mat`:25237, `_relic_refresh`:25240, `_relic_tick`:25254, `_peer_style`:25265

## 25285-25712  stores and the wardrobe

`_style_today`:25304, `_style_items`:25307, `_style_cat`:25315, `_style_price`:25318, `_style_deal`:25332, `_style_price_base`:25345, `_relic_stock`:25352, `_build_style_panel`:25364, `_open_store`:25404, `_open_wardrobe`:25423, `_style_close`:25426, `_style_finish`:25430, `_sync_old_avatar`:25445, `_style_tabs_for`:25452, `_refresh_style`:25457, `_style_body_rows`:25608, `_style_set_tab`:25625, `_style_step`:25629, `_style_color`:25634, `_style_pick`:25639, `_style_buy`:25674, `_ach_relics_check`:25696, `_style_face_camera`:25701

## 25713-26180  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25749, `_ga_text`:25755, `_ga_box`:25772, `_build_galleria`:25788, `_ga_inner_tick`:25929, `_ga_shell`:25945, `_ga_inside`:25995, `_bio_cyl_col_on`:25998, `_ga_models`:26010, `_ga_lbox`:26025, `_ga_ltext`:26039, `_ga_store`:26046, `_bio_cafe_on`:26148, `_ga_mannequins`:26156

## 26181-26332  featured outfits and the Sky Run

`_ga_featured_look`:26194, `_build_ga_fun`:26215, `_ga_fun_tick`:26260, `_sky_finish`:26287, `_extra_near`:26306, `_extra_open`:26315, `_store_near`:26324

## 26333-26429  v0.41: THE SKY GARDEN

`_sg_now`:26387, `_sg_progress`:26390, `_sg_time`:26396, `_sg_stock`:26403, `_sg_mut_roll`:26418

## 26430-26567  building

`_sg_box`:26431, `_sg_text`:26437, `_build_sky_garden`:26451, `_sg_seed_spot`:26562, `_sg_codex_spot`:26565

## 26568-26748  plants

`_sg_plant_model`:26569, `_sg_refresh_all`:26674, `_sg_refresh`:26678, `_sky_garden_tick`:26714, `_sg_ready_count`:26733, `_sg_boot_note`:26740

## 26749-26868  interacting

`_sg_near`:26750, `_sg_button_text`:26773, `_sg_value`:26786, `_sg_interact`:26790, `_sg_buy`:26806, `_sg_plant`:26828, `_sg_harvest`:26839

## 26869-27112  the garden screen

`_build_sg_panel`:26870, `_sg_open`:26905, `_sg_close`:26914, `_sg_row`:26918, `_sg_refresh_panel`:26933, `_sg_pick_buy`:26978, `_sg_pick_plant`:26982, `_smoke_car_barriers`:26988, `_smoke_sky_garden`:27029

## 27113-27151  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:27144, `_pass_day`:27147

## 27152-27183  album

`_album_pages`:27153, `_album_claim`:27168

## 27184-27235  season

`_season_index`:27185, `_season_tick`:27188, `_season_xp`:27197, `_season_tier`:27200, `_season_reward`:27203, `_season_claim`:27217

## 27236-27243  Harbor Night

`_harbor_night`:27237

## 27244-27275  check-in calendar

`_cal_tick`:27245

## 27276-27452  the panel

`_build_hp_panel`:27277, `_open_pass`:27312, `_hp_open`:27315, `_hp_close`:27322, `_hp_row`:27326, `_hp_bar`:27341, `_hp_refresh`:27345, `_smoke_pass`:27390

## 27453-27691  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27457, `_cash_pill_tick`:27465, `_build_lb`:27503, `_open_lb`:27549, `_close_lb`:27557, `_lb_pick`:27561, `_lb_headers`:27566, `_lb_url`:27570, `_lb_me`:27573, `_lb_level`:27578, `_lb_test_run`:27588, `_lb_tick`:27595, `_lb_upload`:27603, `_lb_fetch`:27613, `_lb_got`:27621, `_lb_value`:27634, `_lb_refresh_ui`:27645

## 27692-28290  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27717, `_market_near`:27796, `_build_gear`:27806, `_gear_piece`:27814, `_pet_m`:27859, `_pet_eyes`:27873, `_build_pet`:27880, `_pet_gild`:28021, `_pet_nose`:28045, `_pet_anim`:28048, `_market_apply`:28059, `_market_tick`:28083, `_build_market_panel`:28108, `_open_market`:28134, `_close_market`:28141, `_refresh_market`:28145, `_market_pick`:28203, `_toggle_board`:28244, `_board_tick`:28254

## 28291-28535  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28323, `_ds_label`:28342, `_build_display`:28356, `_ds_got`:28436, `_ds_sorted`:28445, `_ds_render_board`:28459, `_ds_render_news`:28485, `_display_tick`:28506

## 28536-28714  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28553, `_toggle_streamer`:28640, `_streamer_badge_tap`:28656, `_streamer_tick`:28660

## 28715-28751  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28721, `_car_back`:28728, `_car_park_tick`:28735

## 28752-28848  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28756, `_bus_eta`:28810, `_bus_displays_tick`:28826

## 28849-29140  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28867, `_treasure_pick`:28870, `_treasure_spot`:28879, `_treasure_district`:28883, `_treasure_clue`:28895, `_treasure_prop`:28908, `_tp_part`:28911, `_tp_sphere`:28921, `_tp_cyl`:28929, `_treasure_prop_side`:28938, `_build_treasure_props`:28950, `_build_treasure`:28994, `_treasure_dir_char`:29063, `_treasure_tick`:29072, `_treasure_claim`:29126

## 29141-29241  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:29142, `_halo_mat`:29174, `_smoke_treasure`:29199

## 29242-29565  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29263, `_fm_send`:29266, `_fm_area`:29272, `_fm_glow_mesh`:29288, `_fm_block_reason`:29306, `_fm_start`:29318, `_fm_announce`:29346, `_fm_finish`:29349, `_fm_msg`:29367, `_fm_check_paid`:29418, `_fm_tick`:29436, `_smoke_findme`:29492

## 29566-29676  v0.24.2: road map (for moving people off the road)

`_floor_note`:29572, `_floor_disc`:29586, `_floor_top`:29595, `_ground_at`:29613, `_note_road`:29631, `_on_road`:29638, `_ped_curb`:29648, `_curb_spot`:29658

## 29677-29972  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29699, `_ex_grid`:29707, `_ex_lamps`:29742, `_ex_umbrella`:29765, `_ex_yards`:29772, `_build_expansion`:29787, `_expand_shots`:29950

## 29973-30167  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:30014, `_v27_near_cross`:30106, `_v27_near_any_road`:30113, `_v27_in_district`:30119, `_sea_tick`:30133, `_sea_tow`:30152

## 30168-30835  Harbor Loop sky train

`_sky_build_path`:30219, `_sky_pos`:30260, `_sky_dir`:30274, `_sky_project`:30279, `_sky_trip_time`:30298, `_sky_trip_dist`:30304, `_sky_now`:30315, `_sky_state`:30318, `_sky_time_at_station`:30333, `_sky_next_arrival`:30340, `_build_skytrain`:30353, `_sky_make_car`:30505, `_sky_skin`:30542, `_sky_place_trains`:30562, `_sky_build_station`:30581, `_sky_near`:30646, `_sky_fmt`:30655, `_sky_enter`:30659, `_sky_leave_platform`:30677, `_sky_board`:30687, `_sky_alight`:30701, `_sky_action`:30715, `_sky_tick`:30732, `_sky_camera`:30772, `_tour_today`:30788, `_tour_stamp`:30791, `_sky_hud`:30814

## 30836-31219  Day and night

`_toggle_weather`:30919, `_refresh_weather_button`:30925, `_game_hour`:30931, `_day_key`:30943, `_night_setup`:30958, `_night_scan_mesh`:31048, `_daynight_tick`:31073, `_daynight_apply`:31083, `_daynight_lights`:31204, `_cycle_day_mode`:31209, `_refresh_time_button`:31216

## 31220-31857  v0.27 smoke test and screenshots

`_smoke_v27`:31221, `_city_shots`:31426

## 31858-32274  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31892, `_ap_plane`:32068, `_ap_truck`:32088, `_ap_baggage_train`:32129, `_ap_loop_pos`:32142, `_ap_loop_len`:32158, `_ap_flight_at`:32164, `_ap_tick`:32188, `_airport_ped_plan`:32211, `_smoke_airport`:32231

## 32275-32788  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32289, `_nav_spot`:32296, `_nav_idx`:32300, `_nav_pos`:32307, `_nav_blocked`:32311, `_nav_nearest_free`:32321, `_nav_bfs`:32349, `_nav_build`:32393, `_stroller`:32464, `_stroll_place`:32480, `_stroll_next`:32501, `_nav_clear_line`:32535, `_stroll_aim`:32546, `_strollers_tick`:32578, `_smoke_strollers`:32673

## 32789-32949  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32824, `_dir_fmt`:32827, `_signpost_spot`:32830, `_build_signposts`:32847

## 32950-33046  the Directions panel and chip

`_build_dir_panel`:32951, `_open_dir`:32993, `_dir_close`:33002, `_dir_pick`:33006, `_dir_stop`:33011, `_dir_stop_and_close`:33016, `_dir_tick`:33020

## 33047-33588  v0.44: Grand Central

`_gc_mesh`:33076, `_gc_mat`:33109, `_gc_glass`:33118, `_gb`:33128, `_gb_solid`:33134, `_gb_flush`:33138, `_gc_tree`:33168, `_gc_text`:33173, `_gc_planter`:33188, `_gc_kiosk`:33194, `_goods_color`:33224, `_goods_mat`:33227, `_kiosk_goods`:33231, `_build_grand_central`:33309, `_build_gc_towers`:33477, `_gc_tick`:33572

## 33589-33880  v0.44: filling the empty land

`_loft`:33606, `_fill_clear`:33648, `_build_fill`:33658, `_hg_in_lake`:33706, `_hg_path`:33710, `_floor_note_rot`:33718, `_build_gardens`:33726, `_build_fan_plaza`:33836

## 33881-33915  v0.45: hover car underglow

`_car_underglow`:33884

## 33916-34080  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33917

## 34081-34112  v0.47: street stalls downtown

`_build_street_stalls`:34085, `_cull_people_in`:34105

## 34113-34211  v0.48: places that open as you level up

`_place_lock_of`:34126, `_place_root`:34132, `_place_unlocked`:34135, `_build_place_signs`:34143, `_places_refresh`:34188, `_places_tick`:34205

## 34212-34256  v0.50: city careers

`_career_rank_name`:34237, `_career_mult`:34240, `_career_block_reason`:34245, `_career_start`:34248, `_career_end`:34253

## 34257-34307  v0.52: careers as clear job loops

`_cid`:34284, `_career_target`:34298, `_career_tick`:34305

## 34308-34315  taxi

`_taxi_meter`:34309

## 34316-34319  paramedic

(no functions)

## 34320-34324  police

`_career_chase_over`:34322

## 34325-34330  firefighter

`_fire_aimed`:34326

## 34331-34340  the step bar

`_career_bar_text`:34334, `_career_hud`:34338

## 34341-34367  cut scenes

`_cs_skip`:34359

## 34368-34372  siren

(no functions)

## 34373-34384  the Careers panel

`_build_career_panel`:34374, `_open_careers`:34377, `_career_close`:34381

## 34385-34808  v0.50: homes

`_home_door_spots`:34425, `_build_homes`:34440, `_home_labels`:34469, `_home_door_near`:34478, `_home_origin`:34487, `_home_slot_near`:34490, `_home_exit_near`:34501, `_home_btn`:34508, `_home_interact`:34521, `_home_buy`:34540, `_home_default_layout`:34554, `_home_enter`:34562, `_home_leave`:34582, `_hm`:34590, `_home_build_room`:34609, `_home_refresh_room`:34718, `_furni_build`:34732

## 34809-35144  decorating

`_build_home_panels`:34810, `_open_homes`:34855, `_home_row_go`:34865, `_home_panel_close`:34885, `_deco_open`:34889, `_deco_pick`:34912, `_smoke_careers_homes`:34935

## 35145-35279  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:35149, `_home_slots`:35157, `_home_ring`:35184, `_furni_cat`:35190, `_home_fix_layout`:35196, `_home_build_layout`:35224

## 35280-35713  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35343, `_ch_homes`:35349, `_ch_step_text`:35356, `_ch_step_done`:35367, `_ch_target`:35381, `_ch_finish_chapter`:35390, `_chapters_tick`:35412, `_hud_top_stack`:35452, `_build_chapters_ui`:35482, `_chapters_restart_ask`:35524, `_chapters_restart`:35527, `_chapters_text`:35537, `_open_chapters`:35557, `_chapters_close`:35564, `_smoke_chapters`:35568, `_step_sound`:35689

## 35714-35752  v0.51.1: join and leave messages

`_announce_join`:35721, `_announce_already_here`:35740, `_announce_leave`:35748

## 35753-36017  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35769, `_shot_tick`:35775, `_draw_shot_icon`:35807, `_shot_enter`:35816, `_shot_exit`:35830, `_shot_release_controls`:35842, `_shot_stick_zone`:35849, `_shot_input`:35852, `_smoke_photo`:35924

## 36018-36316  v0.51.3: stream joiners

`_viewer_count`:36038, `_stream_join_check`:36044, `_stream_join_start`:36051, `_sj_streamer`:36068, `_stream_join_tick`:36077, `_stream_join_land`:36101, `_sj_welcome`:36117, `_smoke_stream_join`:36151, `_career_shot`:36234

## 36317-36433  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36321, `_st_restore`:36359, `_smoke_streamer_clean`:36380, `_world_bio_passport`:36431

