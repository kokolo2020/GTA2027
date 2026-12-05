# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-689  Core (unlabelled)

`_symbol_font`:307, `_ready`:319, `_surf_texture`:632, `_surface_material`:654

## 690-762  v0.34.6: futuristic towers for the old city

`_future_tower`:694

## 763-841  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:770, `_skin_common`:805, `_future_wall`:813, `_future_roof`:827, `_future_pave`:835

## 842-902  v0.34.4: futuristic road surface

`_road_textures`:849, `_future_road`:883

## 903-2111  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:922, `_real_tex`:963, `_real_setup`:971, `_real_kind`:992, `_realify`:998, `_real_glass`:1035, `_make_window_textures`:1055, `_material`:1088, `_box`:1113, `_sign`:1135, `_build_world`:1147, `_future_kiosk`:1258, `_build_collectibles`:1284, `_auto_collect_tick`:1317, `_find_count`:1338, `_nearest_find`:1345, `_destination`:1359, `_toggle_activity`:1395, `_collect_find`:1424, `_owned_count`:1439, `_ridge_open`:1446, `_ridge_count`:1450, `_nearest_ridge`:1457, `_apply_car`:1471, `_tune_level`:1501, `_tune_cost`:1504, `_car_stats`:1510, `_buy_tune`:1517, `_open_tune`:1538, `_back_to_garage`:1544, `_refresh_tune`:1548, `_bay_open`:1559, `_area_open`:1562, `_bay_count`:1565, `_nearest_bay`:1572, `_build_bay`:1586, `_check_bay`:1639, `_discover_bay`:1652, `_north_count`:1665, `_north_open`:1672, `_nearest_north`:1675, `_check_north`:1689, `_discover_north`:1702, `_prop`:1715, `_collider`:1729, `_first_mesh`:1739, `_scatter`:1748, `_prop_stretch`:1782, `_north_token`:1791, `_nm_roads`:1818, `_prop_big`:1833, `_nm_near_cross`:1849, `_build_north`:1856, `_build_nm_blocks`:1973, `_build_north_landscape`:2058, `_nm_free`:2085, `_build_landscape`:2095

## 2112-2614  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2113, `_online_toggle`:2127, `_online_autostart`:2153, `_online_connect`:2172, `_online_stop`:2179, `_online_next_ref`:2190, `_online_send`:2194, `_online_join_frame`:2198, `_online_pos_frame`:2201, `_online_tick`:2210, `_online_handle`:2251, `_online_clean_name`:2315, `_online_peer_update`:2324, `_online_make_peer`:2394, `_peer_look`:2435, `_online_tint`:2492, `_paint_mat`:2508, `_online_update_peers`:2520, `_online_clear_peers`:2600, `_online_refresh_button`:2605

## 2615-2787  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2695, `_marina_count`:2698, `_nearest_marina`:2705, `_check_marina`:2719, `_discover_marina`:2732, `_shop_available`:2745, `_nearest_shop`:2748, `_premium_cars`:2756, `_glass`:2763, `_shop_building`:2769, `_shop_pad`:2779

## 2788-3307  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2789, `_bus_last`:2792, `_build_bus`:2795, `_bus_boxes`:2822, `_bus_skin`:2832, `_bus_side`:2845, `_bus_reset`:2848, `_bus_text`:2857, `_bus_tick`:2862, `_bus_near`:2902, `_bus_board`:2913, `_bus_alight`:2928, `_build_marina`:2942, `_set_hat`:3052, `_build_hat`:3055, `_cyl`:3120, `_hat_part`:3129, `_apply_avatar`:3138, `_shop_count`:3150, `_shop_open`:3160, `_shop_step`:3178, `_shop_close`:3184, `_owned_text`:3197, `_refresh_shop`:3200, `_shop_action`:3253, `_journal_flip`:3304

## 3308-3362  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3319, `_xp`:3322, `_level_for`:3329, `_level`:3337, `_level_text`:3340, `_check_level`:3350

## 3363-3465  v0.11.0: online police vs thief

`_orole_ready`:3364, `_orole_start`:3367, `_orole_end`:3394, `_orole_tick`:3403

## 3466-4414  v0.10.0: chase mode (offline)

`_chase_open`:3467, `_chase_clear`:3472, `_chase_make_unit`:3486, `_chase_spawn_point`:3516, `_chase_start`:3525, `_chase_end`:3561, `_chase_steer`:3580, `_chase_roadblock`:3616, `_chase_heli_build`:3661, `_chase_extras`:3687, `_chase_tick`:3714, `_start_trial`:3778, `_cancel_trial`:3805, `_check_trial`:3810, `_finish_trial`:3827, `_trial_count`:3843, `_open_trials`:3850, `_refresh_trials`:3854, `_update_gate`:3866, `_slab`:3884, `_build_ridge`:3902, `_check_ridge`:3970, `_discover`:3983, `_mission_progress`:3997, `_check_missions`:4059, `_open_garage`:4070, `_open_journal`:4075, `_close_sub`:4080, `_bar`:4083, `_refresh_garage`:4087, `_garage_step`:4112, `_garage_action`:4116, `_refresh_journal`:4136, `_visited_shops`:4169, `_build_panels`:4176, `_build_player`:4336, `_build_car`:4374, `_try_model`:4403

## 4415-5101  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4416, `_kshader`:4490, `_ksync`:4496, `_kskin`:4511, `_make_kperson`:4517, `_hat_y`:4581, `_sit_drop`:4584, `_kplay`:4587, `_kpeople_tick`:4597, `_pose_person`:4626, `_pose_limbs`:4643, `_person_lift`:4705, `_snap_crowd_feet`:4718, `_people_life_tick`:4734, `_life_one`:4771, `_cull_person`:4781, `_recolor_car_model`:4789, `_apply_car_model`:4803, `_landmark`:4823, `_label`:4833, `_button`:4840, `_panel`:4852, `_build_hud`:4862

## 5102-5220  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5108, `_menu_tab`:5114, `_watch_tick`:5137, `_watch_count`:5179, `_online_pill_tap`:5186, `_online_pill_tick`:5192, `online_config_ok`:5218

## 5221-5258  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5224, `_offroad`:5230, `_ground_near`:5243, `_collectibles_on_road`:5250

## 5259-5398  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5271, `_build_quest_offer`:5275, `_quest_offer_tick`:5305, `_quest_auto_pick`:5355, `_quest_accept`:5370, `_quest_decline`:5384, `_quest_stop`:5390

## 5399-5766  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5423, `_holo_material`:5432, `_build_future`:5440, `_build_neon`:5454, `_model_profile`:5523, `_model_body_box`:5546, `_build_holograms`:5560, `_holo_tick`:5610, `_build_sky_traffic`:5627, `_sky_hover_car`:5645, `_sky_drone`:5692, `_sky_traffic_tick`:5736, `_future_lights`:5755

## 5767-6266  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5826, `_crew_col`:5834, `_peer_crewmate`:5837, `_set_ring_color`:5840, `_level_color`:5867, `_tier_color`:5880, `_my_ach_tier`:5883, `_style_ring`:5890, `_social_peer_extras`:5938, `_social_tag`:5952, `_my_tag_extra`:5964, `_soc_send`:5977, `_social_msg`:5992, `_social_accept`:6031, `_social_go`:6052, `_soc_friend`:6071, `_soc_invite`:6078, `_soc_goto`:6083, `_soc_high_five`:6091, `_soc_gift`:6111, `_soc_crew_invite`:6128, `_gift_day_check`:6135, `_crew_create`:6141, `_crew_cycle_color`:6151, `_crew_leave`:6156, `_crew_mate_near`:6164, `_crew_board`:6172, `_build_social`:6191, `_social_online`:6253, `_open_social`:6257, `_close_social`:6263

## 6267-6517  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6270, `_track_pos`:6279, `_social_row_button`:6290, `_refresh_social`:6297, `_on_dance_floor`:6359, `_toggle_dance`:6362, `_build_dance_floor`:6370, `_social_tick`:6396, `_photo`:6468

## 6518-7013  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6540, `_game_state`:6548, `_build_arcade`:6560, `_c4_empty`:6611, `_c4_drop_row`:6617, `_c4_winner`:6623, `_c4_bot_move`:6644, `_c4_code`:6673, `_c4_ready`:6679, `_c4_tap`:6682, `_c4_check`:6703, `_c4_tick`:6727, `_rx_ready`:6754, `_rx_start`:6757, `_rx_tap`:6771, `_rx_send_time`:6796, `_rx_resolve`:6803, `_rx_tick`:6829, `_mem_start`:6844, `_mem_tap`:6860, `_mem_finish`:6875, `_mem_tick`:6891, `_mem_board_text`:6898, `_build_arcade_panel`:6909, `_refresh_arcade_panel`:6952

## 7014-7307  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7077, `_quiz_slot`:7080, `_quiz_question`:7090, `_quiz_bot_score`:7119, `_in_quiz`:7128, `_build_quiz`:7131, `_quiz_answer`:7201, `_quiz_msg`:7214, `_quiz_board`:7222, `_quiz_tick`:7232, `_quiz_refresh`:7274

## 7308-9022  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7479, `_sites_found`:7482, `_sites_total`:7485, `_bits`:7488, `_ach_value`:7495, `_ach_tick`:7550, `_ach_check`:7575, `_ach_by_id`:7611, `_ach_msg`:7617, `_build_ach`:7630, `_ach_show`:7661, `_open_ach`:7681, `_close_ach`:7687, `_refresh_ach`:7691, `_ach_num`:7722, `_minimap_tap`:7725, `_menu_go`:7732, `_menu_stay`:7737, `_menu_call_car`:7741, `_toggle_clean_hud`:7747, `_go_raid`:7753, `_go_my_world`:7757, `_go_work`:7761, `_toggle_fx`:7765, `_show_profile`:7777, `_refresh_menu_buttons`:7787, `_clean_hud_tick`:7801, `_draw_joystick`:7842, `_input`:7847, `_touch_text_focus`:7950, `_stick_zone`:7974, `_notification`:7978, `_physics_process`:7995, `_follow_camera`:8152, `_follow_walk_camera`:8194, `_interact`:8217, `_refresh_hud`:8379, `_open_panel`:8508, `_layout_panels`:8538, `_toggle_menu`:8565, `_rescue`:8611, `_cash_note`:8645, `_show_cash_log`:8663, `_show_toast`:8680, `_save_progress`:8684, `_load_progress`:8795

## 9023-12217  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9024, `_radio_voice`:9027, `_radio_make`:9060, `_radio_set`:9131, `_radio_play`:9153, `_radio_next`:9158, `_radio_talk_line`:9162, `_radio_caption`:9183, `_radio_refresh`:9191, `_process`:9204, `_build_peds`:9255, `_update_peds`:9366, `_update_ped`:9385, `_smoke_test`:9439, `_smoke_chase`:10092, `_smoke_orole`:10125, `_smoke_levels`:10154, `_smoke_bus`:10195, `_smoke_chase_extras`:10280, `_smoke_marina`:10308, `_blocked_at`:10410, `_blocker`:10425, `_on_screen`:10438, `_wait_radio`:10443, `_smoke_radio_peds`:10450, `_smoke_typed_chat`:10520, `_smoke_chat_touch`:10539, `_smoke_cafe`:10560, `_smoke_boutique`:10586, `_smoke_models`:10614, `_smoke_garage_ridge`:10638, `_save_shot`:11014, `_sky_shots`:11024, `_pet_shots`:11053, `_tracker_shots`:11088, `_infected_shots`:11122, `_dayrun_shots`:11173, `_barista_shots`:11252, `_jobs_shots`:11287, `_myworld_shots`:11369, `_raid_shots`:11447, `_exotic_shots`:11551, `_legend_shots`:11576, `star_ok_check`:11634, `_boss_shots`:11638, `_paris_shots`:11735, `_people_shots`:11965, `_shots`:12006, `_shot_car`:12200, `_capture_preview`:12210

## 12218-12866  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12285, `_downtown_count`:12288, `_nearest_downtown`:12295, `_check_downtown`:12309, `_discover_downtown`:12322, `_box_batch`:12336, `_model_batch`:12356, `_cut_ranges`:12410, `_dt_ranges`:12422, `_dt_has`:12429, `_dt_near_cross`:12435, `_place`:12441, `_signal_pole`:12452, `_cyl_batch`:12471, `_city_signals`:12495, `_ensure_light_mats`:12546, `_city_lamps`:12556, `_build_downtown`:12600, `_dt_block`:12800, `_downtown_token`:12806, `_build_park`:12823, `_build_plaza`:12852

## 12867-12970  old city and Bay details

`_build_city_detail`:12868

## 12971-13380  traffic

`_build_traffic`:12972, `_path_sample`:13067, `_light_look`:13081, `_light_green`:13089, `_traffic_place`:13093, `_traffic_blocked_by`:13105, `_traffic_tick`:13117, `_smoke_downtown`:13223, `_skyline_shot`:13335, `_skyline_shots`:13343

## 13381-13749  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13427, `_web_scale`:13490, `_web_fps_tick`:13500, `_world_to_uv`:13525, `_map_angle`:13528, `_build_minimap`:13536, `_open_map`:13609, `_close_map`:13620, `_mini_point`:13627, `_site_markers`:13631, `_draw_arrow`:13663, `_draw_minimap`:13670, `_draw_full_map`:13717, `_minimap_tick`:13742

## 13750-14030  camera views

`_build_view_controls`:13751, `_sky_grade`:13793, `_cycle_view`:13808, `_apply_view`:13818, `_hide_labels`:13862, `_unfade`:13868, `_bake_map`:13874, `_shot_stats`:13924, `_view_shots`:13927, `_smoke_views`:13968

## 14031-14278  v0.17.0: level-up celebration

`_build_level_fx`:14042, `_draw_level_rays`:14079, `_level_fx_tick`:14089, `_level_sound`:14094, `_fx_material`:14136, `_level_up_fx`:14144, `_smoke_level_fx`:14245, `_levelup_shots`:14254

## 14279-14400  v0.18.0: walk-in stadium

`_collider_yaw`:14284, `_build_stadium_walls`:14295, `_look`:14323, `_smoke_stadium_eye`:14332, `_stadium_shots`:14370

## 14401-14571  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14425, `_arrow_mesh`:14437, `_build_guidance`:14460, `_guide_target`:14485, `_guidance_tick`:14523, `_draw_hud_arrow`:14549

## 14572-14757  checkpoints

`_build_checkpoints`:14573, `_refresh_checkpoints`:14618, `_check_checkpoints`:14624, `_activate_checkpoint`:14634, `_checkpoint_spawn`:14655, `_spawn_at_checkpoint`:14660, `_draw_checkpoint_icon`:14676, `_smoke_guidance_checkpoints`:14682, `_guide_shots`:14732

## 14758-15036  v0.18.0: Harbor Dome social hub

`_hub_seat`:14816, `_build_hub`:14820

## 15037-15087  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15038, `_xm_mesh`:15047, `_xm_tree`:15055

## 15088-15411  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15091, `_gt_surface`:15106, `_xm_grand_tree`:15116, `_lux_mat`:15231, `_lux_part`:15247, `_lux_box`:15250, `_lux_cyl`:15255, `_lux_ball`:15263, `_lux_new`:15271, `_lux_commit`:15276, `_lux_sofa_mesh`:15280, `_lux_chair_mesh`:15310, `_lux_table_mesh`:15330, `_lux_pouf_mesh`:15345, `_lux_batch`:15360, `_hub_christmas`:15376

## 15412-15567  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15413

## 15568-15816  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15571, `_vx_cyl`:15578, `_vx_ball`:15586, `_vx_ring`:15594, `_hub_polish`:15602, `_hub_gate`:15625, `_hub_vip`:15687, `_hub_glass`:15800

## 15817-16031  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15818, `_build_hub_bots`:15843, `_seat_of`:15874, `_bubble`:15884, `_emote`:15940, `_hub_people_tick`:15954

## 16032-16150  seats

`_seat_taken`:16033, `_nearest_seat`:16041, `_seat_label`:16053, `_sit`:16069, `_stand_up`:16113, `_seated_tick`:16132

## 16151-16307  game panel

`_build_game_panel`:16152, `_open_game_panel`:16207, `_refresh_game_panel`:16226, `_play_robot`:16271, `_peer_at`:16285, `_opponent_name`:16292, `_pay`:16300

## 16308-16428  tic-tac-toe

`_ttt_ready`:16311, `_ttt_winner`:16317, `_ttt_bot_move`:16327, `_ttt_tap`:16353, `_ttt_code`:16373, `_ttt_check`:16379, `_ttt_tick`:16402

## 16429-16480  rock paper scissors

`_rps_ready`:16430, `_rps_pick`:16436, `_rps_resolve`:16454, `_rps_tick`:16478

## 16481-16563  online table messages

`_online_game_send`:16482, `_hub_game_msg`:16488

## 16564-16639  comedy show

`_joke_start`:16565, `_joke_tick`:16577, `_speak`:16603, `_play_rimshot`:16612

## 16640-17540  quick chat and emotes

`_build_chat`:16663, `_chat_toggle_to`:16780, `_chat_log_add`:16788, `_chat_area`:16794, `_chat_near_count`:16812, `_chat_tick`:16821, `_toggle_chat`:16870, `_chat_fit`:16885, `_chat_clean`:16891, `_chat_wrap`:16908, `_chat_send_text`:16930, `_typing`:16953, `_say`:16956, `_do_emote`:16972, `_smoke_hub`:16981, `_chat_shots`:17155, `_cafe_shots`:17180, `_shop_shots`:17228, `_car_shots`:17277, `_outfit_shots`:17308, `_hub_shots`:17356, `_sg_on_terrace`:17491, `_people_only`:17494, `_people_only_keep_cars_out`:17498, `_car_barrier`:17510, `_hub_keep_cars_out`:17524

## 17541-17706  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17550, `_feed_add`:17559, `_feed_render`:17565, `_feed_tick`:17593, `_online_event_send`:17602, `_at_pvp_table`:17609, `_game_name`:17616, `_send_lfp`:17619, `_lfp_msg`:17636, `_accept_invite`:17657

## 17707-17948  v0.18.2: nickname and HUD relayout

`_nick_rude`:17719, `_clean_nick`:17734, `_build_nick_panel`:17746, `_open_nick`:17784, `_random_nick`:17793, `_save_nick`:17799, `_close_nick`:17818, `_refresh_nick_button`:17827, `_relayout_hud`:17831, `_smoke_nick`:17868, `_nick_shots`:17900, `_smoke_sites_reachable`:17918

## 17949-18236  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17975, `_nearest_civic`:17982, `_check_civic`:17996, `_discover_civic`:18009, `_civ_ranges`:18022, `_civ_has`:18036, `_civ_near_cross`:18042, `_build_civic`:18048, `_civic_token`:18174, `_civic_shots`:18191, `_hub_focus`:18213

## 18237-18346  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18308, `_in_rw_lot`:18311, `_box_batch_rot`:18314, `_multi_collider`:18332

## 18347-18674  circuit geometry

`_cr_point`:18348, `_rw_build_path`:18362, `_rw_dir`:18390, `_rw_bend`:18395, `_ribbon`:18401, `_rw_band`:18421, `_rw_keepout`:18439, `_build_raceway`:18448, `_build_rw_parking`:18482, `_build_rw_pits`:18527, `_build_rw_track`:18564, `_build_rw_trackside`:18605

## 18675-18772  race car rental

`_model_key`:18676, `_race_car_start`:18679, `_tint_ghost`:18717, `_race_car_end`:18730, `_race_keep_cars_out`:18755

## 18773-18787  speed effects

`_eff_max`:18774, `_eff_accel`:18785

## 18788-18838  track helpers

`_rw_seg_progress`:18789, `_rw_track_dist`:18809, `_rw_point_dist`:18820, `_rw_player_progress`:18827, `_rw_target`:18833

## 18839-19075  events

`_rec_stop`:18840, `_rw_place`:18856, `_rw_grid_pos`:18863, `_rw_start`:18868, `_rw_spawn_ai`:18900, `_rw_ai_place`:18924, `_rw_tick`:18935, `_rw_ai_tick`:18988, `_rw_lap_done`:19030, `_rw_finish`:19042, `_rw_fmt`:19073

## 19076-19128  boosters and spikes

`_rw_buy`:19077, `_rw_use_boost`:19095, `_rw_use_spike`:19103, `_rw_drop_spike_at`:19114

## 19129-19186  online races

`_race_msg`:19130, `_join_race`:19152

## 19187-19542  raceway panel, HUD, board

`_build_raceway_ui`:19188, `_rw_layout`:19248, `_rw_open`:19255, `_rw_close`:19261, `_rw_refresh_panel`:19265, `_rw_refresh_board`:19278, `_rw_hud`:19290, `_peer_car_model`:19314, `_smoke_raceway`:19324, `_race_shots`:19505

## 19543-19750  v0.22.0: Call Car

`_call_block_reason`:19549, `_call_spot`:19566, `_call_car`:19597, `_play_horn`:19621, `_smoke_follow_call`:19645, `_follow_shots`:19718

## 19751-20224  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19782, `_walk_speed`:19792, `_place_portal_button`:19798, `_portal_pressed`:19805, `_build_travel`:19813, `_toggle_run`:19918, `_refresh_run`:19922, `_hud_v23_tick`:19930, `_travel_block_reason`:19962, `_travel_open`:19982, `_open_travel`:19988, `_open_worlds`:19994, `_open_case`:20000, `_case_step`:20012, `_case_refresh`:20016, `_case_submit`:20020, `_close_case`:20029, `_sky_go`:20033, `_close_worlds`:20043, `_refresh_worlds`:20047, `_world_go`:20053, `_close_travel`:20060, `_refresh_travel`:20064, `_travel_to`:20072, `_smoke_travel`:20099, `_v23_shots`:20137

## 20225-20298  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20232, `_qr_button`:20247, `_qr_layout`:20286, `_smoke_qr`:20292

## 20299-20735  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20319, `_open_crate`:20335, `_build_crate_ui`:20352, `_crate_pick`:20439, `_crate_reveal`:20462, `_crate_draw_car`:20489, `_crate_confetti`:20508, `_crate_sound`:20533, `_crate_drive`:20559, `_feed_add_system`:20589, `_smoke_crate`:20592, `_crate_shots`:20640

## 20736-21306  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20777, `_quick_today`:20782, `_quick_is_done`:20785, `_quick_left`:20788, `_quick_next`:20795, `_quick_fix_target`:20808, `_quick_daily_check`:20822, `_quick_complete`:20836, `_quick_side`:20870, `_build_quick_props`:20888, `_comeback_shots`:21040, `_daily_shots`:21119, `_quick_props_refresh`:21161, `_quick_fx`:21165, `_play_coin`:21181, `_smoke_quick`:21198

## 21307-21457  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21316, `_quest_nearby`:21371, `_open_quests`:21378, `_close_quests`:21385, `_refresh_quests`:21389, `_quest_pick`:21415, `_quest_mode`:21429, `_smoke_quests`:21432

## 21458-21492  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21462, `_my_tag_tick`:21465

## 21493-21807  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21510, `_fc_torus`:21520, `_fc_pearl`:21528, `_fc_chrome`:21538, `_fc_glass`:21547, `_fc_glow`:21557, `_fc_ghost`:21566, `_fc_holo`:21578, `_fc_mesh`:21588, `_fc_sphere`:21608, `_fc_capsule`:21616, `_fc_cone`:21624, `_build_food_court`:21633, `_food_court_tick`:21787

## 21808-22129  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21837, `_cm_bench`:21853, `_build_commons`:21866, `_commons_tick`:22088

## 22130-22444  v0.36: the daily puzzle

`_pz_today`:22153, `_pz_new`:22156, `_pz_neighbours`:22201, `_pz_flip`:22211, `_pz_done`:22216, `_pz_tap`:22224, `_pz_win`:22240, `_pz_reset`:22261, `_puzzle_near`:22265, `_open_puzzle`:22270, `_close_puzzle`:22278, `_pz_refresh_sign`:22282, `_build_puzzle_panel`:22290, `_pz_draw`:22321, `_smoke_chat`:22362, `_smoke_feet`:22400, `_smoke_commons`:22421

## 22445-22633  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22507, `_bio_theta`:22511, `_bio_sec_n`:22516, `_bio_sec_of`:22519, `_bio_pt`:22522, `_bio_lp`:22527, `_bio_la`:22531, `_bio_dir`:22535, `_bio_hex_r`:22538, `_bio_apo`:22543, `_bio_open_angles`:22549, `_bio_si`:22559, `_bm`:22565, `_bsph`:22570, `_blow`:22573, `_bcone`:22584, `_bbox`:22587, `_bp`:22590, `_bq`:22595, `_bio_glass_mat`:22599, `_bio_water_mat`:22612, `_bio_mat`:22624

## 22634-23006  building blocks

`_bio_inst`:22635, `_bio_add`:22641, `_bio_model`:22644, `_bio_nature_mesh`:22650, `_bio_flush`:22684, `_bio_bar`:22719, `_bio_slab`:22732, `_bio_body`:22747, `_bio_cyl_col`:22760, `_bio_hexmesh`:22773, `_bio_hexslab`:22785, `_bio_hexpt`:22791, `_bio_gridshell`:22798, `_bio_rail`:22905, `_bio_rail_arc`:22910, `_bio_disc_deck`:22922, `_bio_ring_deck`:22928, `_bio_helix`:22939, `_bio_pillar`:22959, `_bio_cafe`:22965, `_bio_fence_line`:22979, `_bio_fence_seg`:22984, `_bio_pen`:22994

## 23007-23508  building

`_build_biosphere`:23008, `_build_biosphere_legacy`:23012, `_bio_text`:23174, `_bio_plaque`:23192, `_bio_ticket_hall`:23206, `_on_foot_collision_guard`:23262, `_bio_inside`:23272, `_bio_pass_ok`:23275, `_ticket_near`:23279, `_bio_buy_pass`:23284, `_bio_gates_update`:23300, `_bio_gate_tick`:23326, `_bio_tunnel`:23338, `_bio_grounds`:23391, `_bio_dome`:23437, `_bio_deck_mats`:23505

## 23509-23664  garden planting

`_bio_free`:23510, `_bio_spot`:23527, `_bio_garden`:23535, `_bio_pine`:23576, `_bio_tree`:23579, `_bio_big_tree`:23589, `_bio_rock`:23594, `_bio_pond`:23597, `_bio_particles`:23601, `_bio_mist`:23629, `_bio_mini_dome`:23658

## 23665-24072  the four layouts

`_bio_winter`:23666, `_bio_spring`:23758, `_bio_summer`:23883, `_bio_autumn`:23967

## 24073-24343  animals

`_bio_spawn`:24074, `_bio_load_animal`:24146, `_bio_make_quad`:24167, `_bio_load_bird`:24244, `_bio_make_penguin`:24264, `_bio_make_bird`:24286, `_bio_make_flamingo`:24310, `_bio_make_butterfly`:24331

## 24344-24489  animation, spotting and rewards

`_bio_stuck_check`:24349, `_biosphere_tick`:24367, `_bio_animate`:24390, `_bio_spot_check`:24470, `_bio_spotted`:24482, `_smoke_biosphere`:24486

## 24490-25014  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24577, `_wear_piece`:24580, `_wear_mat`:24603, `_person_index`:24619, `_dress`:24642, `_smoke_style`:24755, `_style_shots`:24906, `_npc_look`:24978

## 25015-25168  your look: apply, save, share

`_look_clean`:25019, `_look_pack`:25034, `_owns`:25040, `_apply_look`:25045, `_relic_model`:25056, `_fc_mesh_mat`:25121, `_relic_refresh`:25124, `_relic_tick`:25138, `_peer_style`:25149

## 25169-25596  stores and the wardrobe

`_style_today`:25188, `_style_items`:25191, `_style_cat`:25199, `_style_price`:25202, `_style_deal`:25216, `_style_price_base`:25229, `_relic_stock`:25236, `_build_style_panel`:25248, `_open_store`:25288, `_open_wardrobe`:25307, `_style_close`:25310, `_style_finish`:25314, `_sync_old_avatar`:25329, `_style_tabs_for`:25336, `_refresh_style`:25341, `_style_body_rows`:25492, `_style_set_tab`:25509, `_style_step`:25513, `_style_color`:25518, `_style_pick`:25523, `_style_buy`:25558, `_ach_relics_check`:25580, `_style_face_camera`:25585

## 25597-26064  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25633, `_ga_text`:25639, `_ga_box`:25656, `_build_galleria`:25672, `_ga_inner_tick`:25813, `_ga_shell`:25829, `_ga_inside`:25879, `_bio_cyl_col_on`:25882, `_ga_models`:25894, `_ga_lbox`:25909, `_ga_ltext`:25923, `_ga_store`:25930, `_bio_cafe_on`:26032, `_ga_mannequins`:26040

## 26065-26216  featured outfits and the Sky Run

`_ga_featured_look`:26078, `_build_ga_fun`:26099, `_ga_fun_tick`:26144, `_sky_finish`:26171, `_extra_near`:26190, `_extra_open`:26199, `_store_near`:26208

## 26217-26313  v0.41: THE SKY GARDEN

`_sg_now`:26271, `_sg_progress`:26274, `_sg_time`:26280, `_sg_stock`:26287, `_sg_mut_roll`:26302

## 26314-26451  building

`_sg_box`:26315, `_sg_text`:26321, `_build_sky_garden`:26335, `_sg_seed_spot`:26446, `_sg_codex_spot`:26449

## 26452-26632  plants

`_sg_plant_model`:26453, `_sg_refresh_all`:26558, `_sg_refresh`:26562, `_sky_garden_tick`:26598, `_sg_ready_count`:26617, `_sg_boot_note`:26624

## 26633-26752  interacting

`_sg_near`:26634, `_sg_button_text`:26657, `_sg_value`:26670, `_sg_interact`:26674, `_sg_buy`:26690, `_sg_plant`:26712, `_sg_harvest`:26723

## 26753-26996  the garden screen

`_build_sg_panel`:26754, `_sg_open`:26789, `_sg_close`:26798, `_sg_row`:26802, `_sg_refresh_panel`:26817, `_sg_pick_buy`:26862, `_sg_pick_plant`:26866, `_smoke_car_barriers`:26872, `_smoke_sky_garden`:26913

## 26997-27035  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:27028, `_pass_day`:27031

## 27036-27067  album

`_album_pages`:27037, `_album_claim`:27052

## 27068-27119  season

`_season_index`:27069, `_season_tick`:27072, `_season_xp`:27081, `_season_tier`:27084, `_season_reward`:27087, `_season_claim`:27101

## 27120-27127  Harbor Night

`_harbor_night`:27121

## 27128-27159  check-in calendar

`_cal_tick`:27129

## 27160-27336  the panel

`_build_hp_panel`:27161, `_open_pass`:27196, `_hp_open`:27199, `_hp_close`:27206, `_hp_row`:27210, `_hp_bar`:27225, `_hp_refresh`:27229, `_smoke_pass`:27274

## 27337-27575  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27341, `_cash_pill_tick`:27349, `_build_lb`:27387, `_open_lb`:27433, `_close_lb`:27441, `_lb_pick`:27445, `_lb_headers`:27450, `_lb_url`:27454, `_lb_me`:27457, `_lb_level`:27462, `_lb_test_run`:27472, `_lb_tick`:27479, `_lb_upload`:27487, `_lb_fetch`:27497, `_lb_got`:27505, `_lb_value`:27518, `_lb_refresh_ui`:27529

## 27576-28174  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27601, `_market_near`:27680, `_build_gear`:27690, `_gear_piece`:27698, `_pet_m`:27743, `_pet_eyes`:27757, `_build_pet`:27764, `_pet_gild`:27905, `_pet_nose`:27929, `_pet_anim`:27932, `_market_apply`:27943, `_market_tick`:27967, `_build_market_panel`:27992, `_open_market`:28018, `_close_market`:28025, `_refresh_market`:28029, `_market_pick`:28087, `_toggle_board`:28128, `_board_tick`:28138

## 28175-28419  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28207, `_ds_label`:28226, `_build_display`:28240, `_ds_got`:28320, `_ds_sorted`:28329, `_ds_render_board`:28343, `_ds_render_news`:28369, `_display_tick`:28390

## 28420-28598  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28437, `_toggle_streamer`:28524, `_streamer_badge_tap`:28540, `_streamer_tick`:28544

## 28599-28635  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28605, `_car_back`:28612, `_car_park_tick`:28619

## 28636-28732  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28640, `_bus_eta`:28694, `_bus_displays_tick`:28710

## 28733-29024  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28751, `_treasure_pick`:28754, `_treasure_spot`:28763, `_treasure_district`:28767, `_treasure_clue`:28779, `_treasure_prop`:28792, `_tp_part`:28795, `_tp_sphere`:28805, `_tp_cyl`:28813, `_treasure_prop_side`:28822, `_build_treasure_props`:28834, `_build_treasure`:28878, `_treasure_dir_char`:28947, `_treasure_tick`:28956, `_treasure_claim`:29010

## 29025-29125  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:29026, `_halo_mat`:29058, `_smoke_treasure`:29083

## 29126-29449  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29147, `_fm_send`:29150, `_fm_area`:29156, `_fm_glow_mesh`:29172, `_fm_block_reason`:29190, `_fm_start`:29202, `_fm_announce`:29230, `_fm_finish`:29233, `_fm_msg`:29251, `_fm_check_paid`:29302, `_fm_tick`:29320, `_smoke_findme`:29376

## 29450-29560  v0.24.2: road map (for moving people off the road)

`_floor_note`:29456, `_floor_disc`:29470, `_floor_top`:29479, `_ground_at`:29497, `_note_road`:29515, `_on_road`:29522, `_ped_curb`:29532, `_curb_spot`:29542

## 29561-29856  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29583, `_ex_grid`:29591, `_ex_lamps`:29626, `_ex_umbrella`:29649, `_ex_yards`:29656, `_build_expansion`:29671, `_expand_shots`:29834

## 29857-30051  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29898, `_v27_near_cross`:29990, `_v27_near_any_road`:29997, `_v27_in_district`:30003, `_sea_tick`:30017, `_sea_tow`:30036

## 30052-30719  Harbor Loop sky train

`_sky_build_path`:30103, `_sky_pos`:30144, `_sky_dir`:30158, `_sky_project`:30163, `_sky_trip_time`:30182, `_sky_trip_dist`:30188, `_sky_now`:30199, `_sky_state`:30202, `_sky_time_at_station`:30217, `_sky_next_arrival`:30224, `_build_skytrain`:30237, `_sky_make_car`:30389, `_sky_skin`:30426, `_sky_place_trains`:30446, `_sky_build_station`:30465, `_sky_near`:30530, `_sky_fmt`:30539, `_sky_enter`:30543, `_sky_leave_platform`:30561, `_sky_board`:30571, `_sky_alight`:30585, `_sky_action`:30599, `_sky_tick`:30616, `_sky_camera`:30656, `_tour_today`:30672, `_tour_stamp`:30675, `_sky_hud`:30698

## 30720-31103  Day and night

`_toggle_weather`:30803, `_refresh_weather_button`:30809, `_game_hour`:30815, `_day_key`:30827, `_night_setup`:30842, `_night_scan_mesh`:30932, `_daynight_tick`:30957, `_daynight_apply`:30967, `_daynight_lights`:31088, `_cycle_day_mode`:31093, `_refresh_time_button`:31100

## 31104-31741  v0.27 smoke test and screenshots

`_smoke_v27`:31105, `_city_shots`:31310

## 31742-32158  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31776, `_ap_plane`:31952, `_ap_truck`:31972, `_ap_baggage_train`:32013, `_ap_loop_pos`:32026, `_ap_loop_len`:32042, `_ap_flight_at`:32048, `_ap_tick`:32072, `_airport_ped_plan`:32095, `_smoke_airport`:32115

## 32159-32672  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32173, `_nav_spot`:32180, `_nav_idx`:32184, `_nav_pos`:32191, `_nav_blocked`:32195, `_nav_nearest_free`:32205, `_nav_bfs`:32233, `_nav_build`:32277, `_stroller`:32348, `_stroll_place`:32364, `_stroll_next`:32385, `_nav_clear_line`:32419, `_stroll_aim`:32430, `_strollers_tick`:32462, `_smoke_strollers`:32557

## 32673-32833  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32708, `_dir_fmt`:32711, `_signpost_spot`:32714, `_build_signposts`:32731

## 32834-32930  the Directions panel and chip

`_build_dir_panel`:32835, `_open_dir`:32877, `_dir_close`:32886, `_dir_pick`:32890, `_dir_stop`:32895, `_dir_stop_and_close`:32900, `_dir_tick`:32904

## 32931-33472  v0.44: Grand Central

`_gc_mesh`:32960, `_gc_mat`:32993, `_gc_glass`:33002, `_gb`:33012, `_gb_solid`:33018, `_gb_flush`:33022, `_gc_tree`:33052, `_gc_text`:33057, `_gc_planter`:33072, `_gc_kiosk`:33078, `_goods_color`:33108, `_goods_mat`:33111, `_kiosk_goods`:33115, `_build_grand_central`:33193, `_build_gc_towers`:33361, `_gc_tick`:33456

## 33473-33764  v0.44: filling the empty land

`_loft`:33490, `_fill_clear`:33532, `_build_fill`:33542, `_hg_in_lake`:33590, `_hg_path`:33594, `_floor_note_rot`:33602, `_build_gardens`:33610, `_build_fan_plaza`:33720

## 33765-33799  v0.45: hover car underglow

`_car_underglow`:33768

## 33800-33964  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33801

## 33965-33996  v0.47: street stalls downtown

`_build_street_stalls`:33969, `_cull_people_in`:33989

## 33997-34095  v0.48: places that open as you level up

`_place_lock_of`:34010, `_place_root`:34016, `_place_unlocked`:34019, `_build_place_signs`:34027, `_places_refresh`:34072, `_places_tick`:34089

## 34096-34140  v0.50: city careers

`_career_rank_name`:34121, `_career_mult`:34124, `_career_block_reason`:34129, `_career_start`:34132, `_career_end`:34137

## 34141-34191  v0.52: careers as clear job loops

`_cid`:34168, `_career_target`:34182, `_career_tick`:34189

## 34192-34199  taxi

`_taxi_meter`:34193

## 34200-34203  paramedic

(no functions)

## 34204-34208  police

`_career_chase_over`:34206

## 34209-34214  firefighter

`_fire_aimed`:34210

## 34215-34224  the step bar

`_career_bar_text`:34218, `_career_hud`:34222

## 34225-34251  cut scenes

`_cs_skip`:34243

## 34252-34256  siren

(no functions)

## 34257-34268  the Careers panel

`_build_career_panel`:34258, `_open_careers`:34261, `_career_close`:34265

## 34269-34692  v0.50: homes

`_home_door_spots`:34309, `_build_homes`:34324, `_home_labels`:34353, `_home_door_near`:34362, `_home_origin`:34371, `_home_slot_near`:34374, `_home_exit_near`:34385, `_home_btn`:34392, `_home_interact`:34405, `_home_buy`:34424, `_home_default_layout`:34438, `_home_enter`:34446, `_home_leave`:34466, `_hm`:34474, `_home_build_room`:34493, `_home_refresh_room`:34602, `_furni_build`:34616

## 34693-35028  decorating

`_build_home_panels`:34694, `_open_homes`:34739, `_home_row_go`:34749, `_home_panel_close`:34769, `_deco_open`:34773, `_deco_pick`:34796, `_smoke_careers_homes`:34819

## 35029-35163  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:35033, `_home_slots`:35041, `_home_ring`:35068, `_furni_cat`:35074, `_home_fix_layout`:35080, `_home_build_layout`:35108

## 35164-35597  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35227, `_ch_homes`:35233, `_ch_step_text`:35240, `_ch_step_done`:35251, `_ch_target`:35265, `_ch_finish_chapter`:35274, `_chapters_tick`:35296, `_hud_top_stack`:35336, `_build_chapters_ui`:35366, `_chapters_restart_ask`:35408, `_chapters_restart`:35411, `_chapters_text`:35421, `_open_chapters`:35441, `_chapters_close`:35448, `_smoke_chapters`:35452, `_step_sound`:35573

## 35598-35636  v0.51.1: join and leave messages

`_announce_join`:35605, `_announce_already_here`:35624, `_announce_leave`:35632

## 35637-35901  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35653, `_shot_tick`:35659, `_draw_shot_icon`:35691, `_shot_enter`:35700, `_shot_exit`:35714, `_shot_release_controls`:35726, `_shot_stick_zone`:35733, `_shot_input`:35736, `_smoke_photo`:35808

## 35902-36200  v0.51.3: stream joiners

`_viewer_count`:35922, `_stream_join_check`:35928, `_stream_join_start`:35935, `_sj_streamer`:35952, `_stream_join_tick`:35961, `_stream_join_land`:35985, `_sj_welcome`:36001, `_smoke_stream_join`:36035, `_career_shot`:36118

## 36201-36317  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36205, `_st_restore`:36243, `_smoke_streamer_clean`:36264, `_world_bio_passport`:36315

