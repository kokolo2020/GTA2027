# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-650  Core (unlabelled)

`_symbol_font`:296, `_ready`:308, `_surf_texture`:593, `_surface_material`:615

## 651-723  v0.34.6: futuristic towers for the old city

`_future_tower`:655

## 724-802  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:731, `_skin_common`:766, `_future_wall`:774, `_future_roof`:788, `_future_pave`:796

## 803-863  v0.34.4: futuristic road surface

`_road_textures`:810, `_future_road`:844

## 864-2072  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:883, `_real_tex`:924, `_real_setup`:932, `_real_kind`:953, `_realify`:959, `_real_glass`:996, `_make_window_textures`:1016, `_material`:1049, `_box`:1074, `_sign`:1096, `_build_world`:1108, `_future_kiosk`:1219, `_build_collectibles`:1245, `_auto_collect_tick`:1278, `_find_count`:1299, `_nearest_find`:1306, `_destination`:1320, `_toggle_activity`:1356, `_collect_find`:1385, `_owned_count`:1400, `_ridge_open`:1407, `_ridge_count`:1411, `_nearest_ridge`:1418, `_apply_car`:1432, `_tune_level`:1462, `_tune_cost`:1465, `_car_stats`:1471, `_buy_tune`:1478, `_open_tune`:1499, `_back_to_garage`:1505, `_refresh_tune`:1509, `_bay_open`:1520, `_area_open`:1523, `_bay_count`:1526, `_nearest_bay`:1533, `_build_bay`:1547, `_check_bay`:1600, `_discover_bay`:1613, `_north_count`:1626, `_north_open`:1633, `_nearest_north`:1636, `_check_north`:1650, `_discover_north`:1663, `_prop`:1676, `_collider`:1690, `_first_mesh`:1700, `_scatter`:1709, `_prop_stretch`:1743, `_north_token`:1752, `_nm_roads`:1779, `_prop_big`:1794, `_nm_near_cross`:1810, `_build_north`:1817, `_build_nm_blocks`:1934, `_build_north_landscape`:2019, `_nm_free`:2046, `_build_landscape`:2056

## 2073-2564  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2074, `_online_toggle`:2088, `_online_autostart`:2114, `_online_connect`:2133, `_online_stop`:2140, `_online_next_ref`:2151, `_online_send`:2155, `_online_join_frame`:2159, `_online_pos_frame`:2162, `_online_tick`:2171, `_online_handle`:2205, `_online_clean_name`:2265, `_online_peer_update`:2274, `_online_make_peer`:2344, `_peer_look`:2385, `_online_tint`:2442, `_paint_mat`:2458, `_online_update_peers`:2470, `_online_clear_peers`:2550, `_online_refresh_button`:2555

## 2565-2737  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2645, `_marina_count`:2648, `_nearest_marina`:2655, `_check_marina`:2669, `_discover_marina`:2682, `_shop_available`:2695, `_nearest_shop`:2698, `_premium_cars`:2706, `_glass`:2713, `_shop_building`:2719, `_shop_pad`:2729

## 2738-3256  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2739, `_bus_last`:2742, `_build_bus`:2745, `_bus_boxes`:2772, `_bus_skin`:2782, `_bus_side`:2795, `_bus_reset`:2798, `_bus_text`:2807, `_bus_tick`:2812, `_bus_near`:2852, `_bus_board`:2863, `_bus_alight`:2878, `_build_marina`:2892, `_set_hat`:3001, `_build_hat`:3004, `_cyl`:3069, `_hat_part`:3078, `_apply_avatar`:3087, `_shop_count`:3099, `_shop_open`:3109, `_shop_step`:3127, `_shop_close`:3133, `_owned_text`:3146, `_refresh_shop`:3149, `_shop_action`:3202, `_journal_flip`:3253

## 3257-3311  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3268, `_xp`:3271, `_level_for`:3278, `_level`:3286, `_level_text`:3289, `_check_level`:3299

## 3312-3414  v0.11.0: online police vs thief

`_orole_ready`:3313, `_orole_start`:3316, `_orole_end`:3343, `_orole_tick`:3352

## 3415-4363  v0.10.0: chase mode (offline)

`_chase_open`:3416, `_chase_clear`:3421, `_chase_make_unit`:3435, `_chase_spawn_point`:3465, `_chase_start`:3474, `_chase_end`:3510, `_chase_steer`:3529, `_chase_roadblock`:3565, `_chase_heli_build`:3610, `_chase_extras`:3636, `_chase_tick`:3663, `_start_trial`:3727, `_cancel_trial`:3754, `_check_trial`:3759, `_finish_trial`:3776, `_trial_count`:3792, `_open_trials`:3799, `_refresh_trials`:3803, `_update_gate`:3815, `_slab`:3833, `_build_ridge`:3851, `_check_ridge`:3919, `_discover`:3932, `_mission_progress`:3946, `_check_missions`:4008, `_open_garage`:4019, `_open_journal`:4024, `_close_sub`:4029, `_bar`:4032, `_refresh_garage`:4036, `_garage_step`:4061, `_garage_action`:4065, `_refresh_journal`:4085, `_visited_shops`:4118, `_build_panels`:4125, `_build_player`:4285, `_build_car`:4323, `_try_model`:4352

## 4364-5048  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4365, `_kshader`:4439, `_ksync`:4445, `_kskin`:4460, `_make_kperson`:4466, `_hat_y`:4530, `_sit_drop`:4533, `_kplay`:4536, `_kpeople_tick`:4546, `_pose_person`:4575, `_pose_limbs`:4592, `_person_lift`:4654, `_snap_crowd_feet`:4667, `_people_life_tick`:4683, `_life_one`:4720, `_cull_person`:4730, `_recolor_car_model`:4738, `_apply_car_model`:4752, `_landmark`:4772, `_label`:4782, `_button`:4789, `_panel`:4801, `_build_hud`:4811

## 5049-5167  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5055, `_menu_tab`:5061, `_watch_tick`:5084, `_watch_count`:5126, `_online_pill_tap`:5133, `_online_pill_tick`:5139, `online_config_ok`:5165

## 5168-5205  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5171, `_offroad`:5177, `_ground_near`:5190, `_collectibles_on_road`:5197

## 5206-5345  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5218, `_build_quest_offer`:5222, `_quest_offer_tick`:5252, `_quest_auto_pick`:5302, `_quest_accept`:5317, `_quest_decline`:5331, `_quest_stop`:5337

## 5346-5713  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5370, `_holo_material`:5379, `_build_future`:5387, `_build_neon`:5401, `_model_profile`:5470, `_model_body_box`:5493, `_build_holograms`:5507, `_holo_tick`:5557, `_build_sky_traffic`:5574, `_sky_hover_car`:5592, `_sky_drone`:5639, `_sky_traffic_tick`:5683, `_future_lights`:5702

## 5714-6213  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5773, `_crew_col`:5781, `_peer_crewmate`:5784, `_set_ring_color`:5787, `_level_color`:5814, `_tier_color`:5827, `_my_ach_tier`:5830, `_style_ring`:5837, `_social_peer_extras`:5885, `_social_tag`:5899, `_my_tag_extra`:5911, `_soc_send`:5924, `_social_msg`:5939, `_social_accept`:5978, `_social_go`:5999, `_soc_friend`:6018, `_soc_invite`:6025, `_soc_goto`:6030, `_soc_high_five`:6038, `_soc_gift`:6058, `_soc_crew_invite`:6075, `_gift_day_check`:6082, `_crew_create`:6088, `_crew_cycle_color`:6098, `_crew_leave`:6103, `_crew_mate_near`:6111, `_crew_board`:6119, `_build_social`:6138, `_social_online`:6200, `_open_social`:6204, `_close_social`:6210

## 6214-6464  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6217, `_track_pos`:6226, `_social_row_button`:6237, `_refresh_social`:6244, `_on_dance_floor`:6306, `_toggle_dance`:6309, `_build_dance_floor`:6317, `_social_tick`:6343, `_photo`:6415

## 6465-6960  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6487, `_game_state`:6495, `_build_arcade`:6507, `_c4_empty`:6558, `_c4_drop_row`:6564, `_c4_winner`:6570, `_c4_bot_move`:6591, `_c4_code`:6620, `_c4_ready`:6626, `_c4_tap`:6629, `_c4_check`:6650, `_c4_tick`:6674, `_rx_ready`:6701, `_rx_start`:6704, `_rx_tap`:6718, `_rx_send_time`:6743, `_rx_resolve`:6750, `_rx_tick`:6776, `_mem_start`:6791, `_mem_tap`:6807, `_mem_finish`:6822, `_mem_tick`:6838, `_mem_board_text`:6845, `_build_arcade_panel`:6856, `_refresh_arcade_panel`:6899

## 6961-7254  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7024, `_quiz_slot`:7027, `_quiz_question`:7037, `_quiz_bot_score`:7066, `_in_quiz`:7075, `_build_quiz`:7078, `_quiz_answer`:7148, `_quiz_msg`:7161, `_quiz_board`:7169, `_quiz_tick`:7179, `_quiz_refresh`:7221

## 7255-8898  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7426, `_sites_found`:7429, `_sites_total`:7432, `_bits`:7435, `_ach_value`:7442, `_ach_tick`:7497, `_ach_check`:7522, `_ach_by_id`:7558, `_ach_msg`:7564, `_build_ach`:7577, `_ach_show`:7608, `_open_ach`:7628, `_close_ach`:7634, `_refresh_ach`:7638, `_ach_num`:7669, `_minimap_tap`:7672, `_menu_go`:7679, `_menu_stay`:7684, `_menu_call_car`:7688, `_toggle_clean_hud`:7694, `_refresh_menu_buttons`:7700, `_clean_hud_tick`:7710, `_draw_joystick`:7751, `_input`:7756, `_touch_text_focus`:7857, `_stick_zone`:7877, `_notification`:7881, `_physics_process`:7898, `_follow_camera`:8054, `_follow_walk_camera`:8096, `_interact`:8119, `_refresh_hud`:8281, `_open_panel`:8410, `_layout_panels`:8440, `_toggle_menu`:8467, `_rescue`:8513, `_cash_note`:8547, `_show_cash_log`:8565, `_show_toast`:8582, `_save_progress`:8586, `_load_progress`:8684

## 8899-11659  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:8900, `_radio_voice`:8903, `_radio_make`:8936, `_radio_set`:9007, `_radio_play`:9029, `_radio_next`:9034, `_radio_talk_line`:9038, `_radio_caption`:9059, `_radio_refresh`:9067, `_process`:9080, `_build_peds`:9131, `_update_peds`:9242, `_update_ped`:9261, `_smoke_test`:9315, `_smoke_chase`:9968, `_smoke_orole`:10001, `_smoke_levels`:10030, `_smoke_bus`:10071, `_smoke_chase_extras`:10156, `_smoke_marina`:10184, `_blocked_at`:10286, `_blocker`:10301, `_on_screen`:10314, `_wait_radio`:10319, `_smoke_radio_peds`:10326, `_smoke_typed_chat`:10396, `_smoke_chat_touch`:10415, `_smoke_cafe`:10436, `_smoke_boutique`:10462, `_smoke_models`:10490, `_smoke_garage_ridge`:10514, `_save_shot`:10890, `_sky_shots`:10900, `_pet_shots`:10929, `_tracker_shots`:10964, `_infected_shots`:10998, `_legend_shots`:11049, `_boss_shots`:11080, `_paris_shots`:11177, `_people_shots`:11407, `_shots`:11448, `_shot_car`:11642, `_capture_preview`:11652

## 11660-12308  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:11727, `_downtown_count`:11730, `_nearest_downtown`:11737, `_check_downtown`:11751, `_discover_downtown`:11764, `_box_batch`:11778, `_model_batch`:11798, `_cut_ranges`:11852, `_dt_ranges`:11864, `_dt_has`:11871, `_dt_near_cross`:11877, `_place`:11883, `_signal_pole`:11894, `_cyl_batch`:11913, `_city_signals`:11937, `_ensure_light_mats`:11988, `_city_lamps`:11998, `_build_downtown`:12042, `_dt_block`:12242, `_downtown_token`:12248, `_build_park`:12265, `_build_plaza`:12294

## 12309-12412  old city and Bay details

`_build_city_detail`:12310

## 12413-12822  traffic

`_build_traffic`:12414, `_path_sample`:12509, `_light_look`:12523, `_light_green`:12531, `_traffic_place`:12535, `_traffic_blocked_by`:12547, `_traffic_tick`:12559, `_smoke_downtown`:12665, `_skyline_shot`:12777, `_skyline_shots`:12785

## 12823-13190  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:12869, `_web_scale`:12932, `_web_fps_tick`:12942, `_world_to_uv`:12966, `_map_angle`:12969, `_build_minimap`:12977, `_open_map`:13050, `_close_map`:13061, `_mini_point`:13068, `_site_markers`:13072, `_draw_arrow`:13104, `_draw_minimap`:13111, `_draw_full_map`:13158, `_minimap_tick`:13183

## 13191-13471  camera views

`_build_view_controls`:13192, `_sky_grade`:13234, `_cycle_view`:13249, `_apply_view`:13259, `_hide_labels`:13303, `_unfade`:13309, `_bake_map`:13315, `_shot_stats`:13365, `_view_shots`:13368, `_smoke_views`:13409

## 13472-13719  v0.17.0: level-up celebration

`_build_level_fx`:13483, `_draw_level_rays`:13520, `_level_fx_tick`:13530, `_level_sound`:13535, `_fx_material`:13577, `_level_up_fx`:13585, `_smoke_level_fx`:13686, `_levelup_shots`:13695

## 13720-13841  v0.18.0: walk-in stadium

`_collider_yaw`:13725, `_build_stadium_walls`:13736, `_look`:13764, `_smoke_stadium_eye`:13773, `_stadium_shots`:13811

## 13842-14003  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:13866, `_arrow_mesh`:13878, `_build_guidance`:13901, `_guide_target`:13926, `_guidance_tick`:13955, `_draw_hud_arrow`:13981

## 14004-14189  checkpoints

`_build_checkpoints`:14005, `_refresh_checkpoints`:14050, `_check_checkpoints`:14056, `_activate_checkpoint`:14066, `_checkpoint_spawn`:14087, `_spawn_at_checkpoint`:14092, `_draw_checkpoint_icon`:14108, `_smoke_guidance_checkpoints`:14114, `_guide_shots`:14164

## 14190-14468  v0.18.0: Harbor Dome social hub

`_hub_seat`:14248, `_build_hub`:14252

## 14469-14519  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14470, `_xm_mesh`:14479, `_xm_tree`:14487

## 14520-14843  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:14523, `_gt_surface`:14538, `_xm_grand_tree`:14548, `_lux_mat`:14663, `_lux_part`:14679, `_lux_box`:14682, `_lux_cyl`:14687, `_lux_ball`:14695, `_lux_new`:14703, `_lux_commit`:14708, `_lux_sofa_mesh`:14712, `_lux_chair_mesh`:14742, `_lux_table_mesh`:14762, `_lux_pouf_mesh`:14777, `_lux_batch`:14792, `_hub_christmas`:14808

## 14844-14999  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:14845

## 15000-15248  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15003, `_vx_cyl`:15010, `_vx_ball`:15018, `_vx_ring`:15026, `_hub_polish`:15034, `_hub_gate`:15057, `_hub_vip`:15119, `_hub_glass`:15232

## 15249-15463  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15250, `_build_hub_bots`:15275, `_seat_of`:15306, `_bubble`:15316, `_emote`:15372, `_hub_people_tick`:15386

## 15464-15582  seats

`_seat_taken`:15465, `_nearest_seat`:15473, `_seat_label`:15485, `_sit`:15501, `_stand_up`:15545, `_seated_tick`:15564

## 15583-15739  game panel

`_build_game_panel`:15584, `_open_game_panel`:15639, `_refresh_game_panel`:15658, `_play_robot`:15703, `_peer_at`:15717, `_opponent_name`:15724, `_pay`:15732

## 15740-15860  tic-tac-toe

`_ttt_ready`:15743, `_ttt_winner`:15749, `_ttt_bot_move`:15759, `_ttt_tap`:15785, `_ttt_code`:15805, `_ttt_check`:15811, `_ttt_tick`:15834

## 15861-15912  rock paper scissors

`_rps_ready`:15862, `_rps_pick`:15868, `_rps_resolve`:15886, `_rps_tick`:15910

## 15913-15995  online table messages

`_online_game_send`:15914, `_hub_game_msg`:15920

## 15996-16071  comedy show

`_joke_start`:15997, `_joke_tick`:16009, `_speak`:16035, `_play_rimshot`:16044

## 16072-16971  quick chat and emotes

`_build_chat`:16094, `_chat_toggle_to`:16211, `_chat_log_add`:16219, `_chat_area`:16225, `_chat_near_count`:16243, `_chat_tick`:16252, `_toggle_chat`:16301, `_chat_fit`:16316, `_chat_clean`:16322, `_chat_wrap`:16339, `_chat_send_text`:16361, `_typing`:16384, `_say`:16387, `_do_emote`:16403, `_smoke_hub`:16412, `_chat_shots`:16586, `_cafe_shots`:16611, `_shop_shots`:16659, `_car_shots`:16708, `_outfit_shots`:16739, `_hub_shots`:16787, `_sg_on_terrace`:16922, `_people_only`:16925, `_people_only_keep_cars_out`:16929, `_car_barrier`:16941, `_hub_keep_cars_out`:16955

## 16972-17137  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:16981, `_feed_add`:16990, `_feed_render`:16996, `_feed_tick`:17024, `_online_event_send`:17033, `_at_pvp_table`:17040, `_game_name`:17047, `_send_lfp`:17050, `_lfp_msg`:17067, `_accept_invite`:17088

## 17138-17379  v0.18.2: nickname and HUD relayout

`_nick_rude`:17150, `_clean_nick`:17165, `_build_nick_panel`:17177, `_open_nick`:17215, `_random_nick`:17224, `_save_nick`:17230, `_close_nick`:17249, `_refresh_nick_button`:17258, `_relayout_hud`:17262, `_smoke_nick`:17299, `_nick_shots`:17331, `_smoke_sites_reachable`:17349

## 17380-17667  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17406, `_nearest_civic`:17413, `_check_civic`:17427, `_discover_civic`:17440, `_civ_ranges`:17453, `_civ_has`:17467, `_civ_near_cross`:17473, `_build_civic`:17479, `_civic_token`:17605, `_civic_shots`:17622, `_hub_focus`:17644

## 17668-17777  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:17739, `_in_rw_lot`:17742, `_box_batch_rot`:17745, `_multi_collider`:17763

## 17778-18105  circuit geometry

`_cr_point`:17779, `_rw_build_path`:17793, `_rw_dir`:17821, `_rw_bend`:17826, `_ribbon`:17832, `_rw_band`:17852, `_rw_keepout`:17870, `_build_raceway`:17879, `_build_rw_parking`:17913, `_build_rw_pits`:17958, `_build_rw_track`:17995, `_build_rw_trackside`:18036

## 18106-18203  race car rental

`_model_key`:18107, `_race_car_start`:18110, `_tint_ghost`:18148, `_race_car_end`:18161, `_race_keep_cars_out`:18186

## 18204-18218  speed effects

`_eff_max`:18205, `_eff_accel`:18216

## 18219-18269  track helpers

`_rw_seg_progress`:18220, `_rw_track_dist`:18240, `_rw_point_dist`:18251, `_rw_player_progress`:18258, `_rw_target`:18264

## 18270-18506  events

`_rec_stop`:18271, `_rw_place`:18287, `_rw_grid_pos`:18294, `_rw_start`:18299, `_rw_spawn_ai`:18331, `_rw_ai_place`:18355, `_rw_tick`:18366, `_rw_ai_tick`:18419, `_rw_lap_done`:18461, `_rw_finish`:18473, `_rw_fmt`:18504

## 18507-18559  boosters and spikes

`_rw_buy`:18508, `_rw_use_boost`:18526, `_rw_use_spike`:18534, `_rw_drop_spike_at`:18545

## 18560-18617  online races

`_race_msg`:18561, `_join_race`:18583

## 18618-18973  raceway panel, HUD, board

`_build_raceway_ui`:18619, `_rw_layout`:18679, `_rw_open`:18686, `_rw_close`:18692, `_rw_refresh_panel`:18696, `_rw_refresh_board`:18709, `_rw_hud`:18721, `_peer_car_model`:18745, `_smoke_raceway`:18755, `_race_shots`:18936

## 18974-19181  v0.22.0: Call Car

`_call_block_reason`:18980, `_call_spot`:18997, `_call_car`:19028, `_play_horn`:19052, `_smoke_follow_call`:19076, `_follow_shots`:19149

## 19182-19649  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19207, `_walk_speed`:19217, `_place_portal_button`:19223, `_portal_pressed`:19230, `_build_travel`:19238, `_toggle_run`:19343, `_refresh_run`:19347, `_hud_v23_tick`:19355, `_travel_block_reason`:19387, `_travel_open`:19407, `_open_travel`:19413, `_open_worlds`:19419, `_open_case`:19425, `_case_step`:19437, `_case_refresh`:19441, `_case_submit`:19445, `_close_case`:19454, `_sky_go`:19458, `_close_worlds`:19468, `_refresh_worlds`:19472, `_world_go`:19478, `_close_travel`:19485, `_refresh_travel`:19489, `_travel_to`:19497, `_smoke_travel`:19524, `_v23_shots`:19562

## 19650-19723  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:19657, `_qr_button`:19672, `_qr_layout`:19711, `_smoke_qr`:19717

## 19724-20160  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:19744, `_open_crate`:19760, `_build_crate_ui`:19777, `_crate_pick`:19864, `_crate_reveal`:19887, `_crate_draw_car`:19914, `_crate_confetti`:19933, `_crate_sound`:19958, `_crate_drive`:19984, `_feed_add_system`:20014, `_smoke_crate`:20017, `_crate_shots`:20065

## 20161-20652  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20202, `_quick_today`:20207, `_quick_is_done`:20210, `_quick_left`:20213, `_quick_next`:20220, `_quick_fix_target`:20233, `_quick_daily_check`:20247, `_quick_complete`:20261, `_quick_side`:20295, `_build_quick_props`:20313, `_daily_shots`:20465, `_quick_props_refresh`:20507, `_quick_fx`:20511, `_play_coin`:20527, `_smoke_quick`:20544

## 20653-20803  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:20662, `_quest_nearby`:20717, `_open_quests`:20724, `_close_quests`:20731, `_refresh_quests`:20735, `_quest_pick`:20761, `_quest_mode`:20775, `_smoke_quests`:20778

## 20804-20838  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:20808, `_my_tag_tick`:20811

## 20839-21153  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:20856, `_fc_torus`:20866, `_fc_pearl`:20874, `_fc_chrome`:20884, `_fc_glass`:20893, `_fc_glow`:20903, `_fc_ghost`:20912, `_fc_holo`:20924, `_fc_mesh`:20934, `_fc_sphere`:20954, `_fc_capsule`:20962, `_fc_cone`:20970, `_build_food_court`:20979, `_food_court_tick`:21133

## 21154-21475  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21183, `_cm_bench`:21199, `_build_commons`:21212, `_commons_tick`:21434

## 21476-21790  v0.36: the daily puzzle

`_pz_today`:21499, `_pz_new`:21502, `_pz_neighbours`:21547, `_pz_flip`:21557, `_pz_done`:21562, `_pz_tap`:21570, `_pz_win`:21586, `_pz_reset`:21607, `_puzzle_near`:21611, `_open_puzzle`:21616, `_close_puzzle`:21624, `_pz_refresh_sign`:21628, `_build_puzzle_panel`:21636, `_pz_draw`:21667, `_smoke_chat`:21708, `_smoke_feet`:21746, `_smoke_commons`:21767

## 21791-21979  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:21853, `_bio_theta`:21857, `_bio_sec_n`:21862, `_bio_sec_of`:21865, `_bio_pt`:21868, `_bio_lp`:21873, `_bio_la`:21877, `_bio_dir`:21881, `_bio_hex_r`:21884, `_bio_apo`:21889, `_bio_open_angles`:21895, `_bio_si`:21905, `_bm`:21911, `_bsph`:21916, `_blow`:21919, `_bcone`:21930, `_bbox`:21933, `_bp`:21936, `_bq`:21941, `_bio_glass_mat`:21945, `_bio_water_mat`:21958, `_bio_mat`:21970

## 21980-22352  building blocks

`_bio_inst`:21981, `_bio_add`:21987, `_bio_model`:21990, `_bio_nature_mesh`:21996, `_bio_flush`:22030, `_bio_bar`:22065, `_bio_slab`:22078, `_bio_body`:22093, `_bio_cyl_col`:22106, `_bio_hexmesh`:22119, `_bio_hexslab`:22131, `_bio_hexpt`:22137, `_bio_gridshell`:22144, `_bio_rail`:22251, `_bio_rail_arc`:22256, `_bio_disc_deck`:22268, `_bio_ring_deck`:22274, `_bio_helix`:22285, `_bio_pillar`:22305, `_bio_cafe`:22311, `_bio_fence_line`:22325, `_bio_fence_seg`:22330, `_bio_pen`:22340

## 22353-22854  building

`_build_biosphere`:22354, `_build_biosphere_legacy`:22358, `_bio_text`:22520, `_bio_plaque`:22538, `_bio_ticket_hall`:22552, `_on_foot_collision_guard`:22608, `_bio_inside`:22618, `_bio_pass_ok`:22621, `_ticket_near`:22625, `_bio_buy_pass`:22630, `_bio_gates_update`:22646, `_bio_gate_tick`:22672, `_bio_tunnel`:22684, `_bio_grounds`:22737, `_bio_dome`:22783, `_bio_deck_mats`:22851

## 22855-23010  garden planting

`_bio_free`:22856, `_bio_spot`:22873, `_bio_garden`:22881, `_bio_pine`:22922, `_bio_tree`:22925, `_bio_big_tree`:22935, `_bio_rock`:22940, `_bio_pond`:22943, `_bio_particles`:22947, `_bio_mist`:22975, `_bio_mini_dome`:23004

## 23011-23418  the four layouts

`_bio_winter`:23012, `_bio_spring`:23104, `_bio_summer`:23229, `_bio_autumn`:23313

## 23419-23689  animals

`_bio_spawn`:23420, `_bio_load_animal`:23492, `_bio_make_quad`:23513, `_bio_load_bird`:23590, `_bio_make_penguin`:23610, `_bio_make_bird`:23632, `_bio_make_flamingo`:23656, `_bio_make_butterfly`:23677

## 23690-23827  animation, spotting and rewards

`_bio_stuck_check`:23695, `_biosphere_tick`:23713, `_bio_animate`:23728, `_bio_spot_check`:23808, `_bio_spotted`:23820, `_smoke_biosphere`:23824

## 23828-24345  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:23915, `_wear_piece`:23918, `_wear_mat`:23941, `_person_index`:23957, `_dress`:23980, `_smoke_style`:24086, `_style_shots`:24237, `_npc_look`:24309

## 24346-24499  your look: apply, save, share

`_look_clean`:24350, `_look_pack`:24365, `_owns`:24371, `_apply_look`:24376, `_relic_model`:24387, `_fc_mesh_mat`:24452, `_relic_refresh`:24455, `_relic_tick`:24469, `_peer_style`:24480

## 24500-24927  stores and the wardrobe

`_style_today`:24519, `_style_items`:24522, `_style_cat`:24530, `_style_price`:24533, `_style_deal`:24547, `_style_price_base`:24560, `_relic_stock`:24567, `_build_style_panel`:24579, `_open_store`:24619, `_open_wardrobe`:24638, `_style_close`:24641, `_style_finish`:24645, `_sync_old_avatar`:24660, `_style_tabs_for`:24667, `_refresh_style`:24672, `_style_body_rows`:24823, `_style_set_tab`:24840, `_style_step`:24844, `_style_color`:24849, `_style_pick`:24854, `_style_buy`:24889, `_ach_relics_check`:24911, `_style_face_camera`:24916

## 24928-25395  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:24964, `_ga_text`:24970, `_ga_box`:24987, `_build_galleria`:25003, `_ga_inner_tick`:25144, `_ga_shell`:25160, `_ga_inside`:25210, `_bio_cyl_col_on`:25213, `_ga_models`:25225, `_ga_lbox`:25240, `_ga_ltext`:25254, `_ga_store`:25261, `_bio_cafe_on`:25363, `_ga_mannequins`:25371

## 25396-25547  featured outfits and the Sky Run

`_ga_featured_look`:25409, `_build_ga_fun`:25430, `_ga_fun_tick`:25475, `_sky_finish`:25502, `_extra_near`:25521, `_extra_open`:25530, `_store_near`:25539

## 25548-25644  v0.41: THE SKY GARDEN

`_sg_now`:25602, `_sg_progress`:25605, `_sg_time`:25611, `_sg_stock`:25618, `_sg_mut_roll`:25633

## 25645-25782  building

`_sg_box`:25646, `_sg_text`:25652, `_build_sky_garden`:25666, `_sg_seed_spot`:25777, `_sg_codex_spot`:25780

## 25783-25963  plants

`_sg_plant_model`:25784, `_sg_refresh_all`:25889, `_sg_refresh`:25893, `_sky_garden_tick`:25929, `_sg_ready_count`:25948, `_sg_boot_note`:25955

## 25964-26083  interacting

`_sg_near`:25965, `_sg_button_text`:25988, `_sg_value`:26001, `_sg_interact`:26005, `_sg_buy`:26021, `_sg_plant`:26043, `_sg_harvest`:26054

## 26084-26327  the garden screen

`_build_sg_panel`:26085, `_sg_open`:26120, `_sg_close`:26129, `_sg_row`:26133, `_sg_refresh_panel`:26148, `_sg_pick_buy`:26193, `_sg_pick_plant`:26197, `_smoke_car_barriers`:26203, `_smoke_sky_garden`:26244

## 26328-26366  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26359, `_pass_day`:26362

## 26367-26398  album

`_album_pages`:26368, `_album_claim`:26383

## 26399-26450  season

`_season_index`:26400, `_season_tick`:26403, `_season_xp`:26412, `_season_tier`:26415, `_season_reward`:26418, `_season_claim`:26432

## 26451-26458  Harbor Night

`_harbor_night`:26452

## 26459-26490  check-in calendar

`_cal_tick`:26460

## 26491-26667  the panel

`_build_hp_panel`:26492, `_open_pass`:26527, `_hp_open`:26530, `_hp_close`:26537, `_hp_row`:26541, `_hp_bar`:26556, `_hp_refresh`:26560, `_smoke_pass`:26605

## 26668-26906  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:26672, `_cash_pill_tick`:26680, `_build_lb`:26718, `_open_lb`:26764, `_close_lb`:26772, `_lb_pick`:26776, `_lb_headers`:26781, `_lb_url`:26785, `_lb_me`:26788, `_lb_level`:26793, `_lb_test_run`:26803, `_lb_tick`:26810, `_lb_upload`:26818, `_lb_fetch`:26828, `_lb_got`:26836, `_lb_value`:26849, `_lb_refresh_ui`:26860

## 26907-27470  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:26932, `_market_near`:27011, `_build_gear`:27021, `_gear_piece`:27029, `_pet_m`:27074, `_pet_eyes`:27088, `_build_pet`:27095, `_pet_nose`:27233, `_pet_anim`:27236, `_market_apply`:27247, `_market_tick`:27271, `_build_market_panel`:27296, `_open_market`:27322, `_close_market`:27329, `_refresh_market`:27333, `_market_pick`:27386, `_toggle_board`:27424, `_board_tick`:27434

## 27471-27715  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:27503, `_ds_label`:27522, `_build_display`:27536, `_ds_got`:27616, `_ds_sorted`:27625, `_ds_render_board`:27639, `_ds_render_news`:27665, `_display_tick`:27686

## 27716-27894  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:27733, `_toggle_streamer`:27820, `_streamer_badge_tap`:27836, `_streamer_tick`:27840

## 27895-27931  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:27901, `_car_back`:27908, `_car_park_tick`:27915

## 27932-28028  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:27936, `_bus_eta`:27990, `_bus_displays_tick`:28006

## 28029-28320  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28047, `_treasure_pick`:28050, `_treasure_spot`:28059, `_treasure_district`:28063, `_treasure_clue`:28075, `_treasure_prop`:28088, `_tp_part`:28091, `_tp_sphere`:28101, `_tp_cyl`:28109, `_treasure_prop_side`:28118, `_build_treasure_props`:28130, `_build_treasure`:28174, `_treasure_dir_char`:28243, `_treasure_tick`:28252, `_treasure_claim`:28306

## 28321-28421  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28322, `_halo_mat`:28354, `_smoke_treasure`:28379

## 28422-28745  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28443, `_fm_send`:28446, `_fm_area`:28452, `_fm_glow_mesh`:28468, `_fm_block_reason`:28486, `_fm_start`:28498, `_fm_announce`:28526, `_fm_finish`:28529, `_fm_msg`:28547, `_fm_check_paid`:28598, `_fm_tick`:28616, `_smoke_findme`:28672

## 28746-28856  v0.24.2: road map (for moving people off the road)

`_floor_note`:28752, `_floor_disc`:28766, `_floor_top`:28775, `_ground_at`:28793, `_note_road`:28811, `_on_road`:28818, `_ped_curb`:28828, `_curb_spot`:28838

## 28857-29152  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:28879, `_ex_grid`:28887, `_ex_lamps`:28922, `_ex_umbrella`:28945, `_ex_yards`:28952, `_build_expansion`:28967, `_expand_shots`:29130

## 29153-29347  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29194, `_v27_near_cross`:29286, `_v27_near_any_road`:29293, `_v27_in_district`:29299, `_sea_tick`:29313, `_sea_tow`:29332

## 29348-30015  Harbor Loop sky train

`_sky_build_path`:29399, `_sky_pos`:29440, `_sky_dir`:29454, `_sky_project`:29459, `_sky_trip_time`:29478, `_sky_trip_dist`:29484, `_sky_now`:29495, `_sky_state`:29498, `_sky_time_at_station`:29513, `_sky_next_arrival`:29520, `_build_skytrain`:29533, `_sky_make_car`:29685, `_sky_skin`:29722, `_sky_place_trains`:29742, `_sky_build_station`:29761, `_sky_near`:29826, `_sky_fmt`:29835, `_sky_enter`:29839, `_sky_leave_platform`:29857, `_sky_board`:29867, `_sky_alight`:29881, `_sky_action`:29895, `_sky_tick`:29912, `_sky_camera`:29952, `_tour_today`:29968, `_tour_stamp`:29971, `_sky_hud`:29994

## 30016-30389  Day and night

`_toggle_weather`:30099, `_refresh_weather_button`:30105, `_game_hour`:30111, `_day_key`:30123, `_night_setup`:30138, `_night_scan_mesh`:30228, `_daynight_tick`:30253, `_daynight_apply`:30262, `_daynight_lights`:30374, `_cycle_day_mode`:30379, `_refresh_time_button`:30386

## 30390-31027  v0.27 smoke test and screenshots

`_smoke_v27`:30391, `_city_shots`:30596

## 31028-31444  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31062, `_ap_plane`:31238, `_ap_truck`:31258, `_ap_baggage_train`:31299, `_ap_loop_pos`:31312, `_ap_loop_len`:31328, `_ap_flight_at`:31334, `_ap_tick`:31358, `_airport_ped_plan`:31381, `_smoke_airport`:31401

## 31445-31958  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:31459, `_nav_spot`:31466, `_nav_idx`:31470, `_nav_pos`:31477, `_nav_blocked`:31481, `_nav_nearest_free`:31491, `_nav_bfs`:31519, `_nav_build`:31563, `_stroller`:31634, `_stroll_place`:31650, `_stroll_next`:31671, `_nav_clear_line`:31705, `_stroll_aim`:31716, `_strollers_tick`:31748, `_smoke_strollers`:31843

## 31959-32119  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:31994, `_dir_fmt`:31997, `_signpost_spot`:32000, `_build_signposts`:32017

## 32120-32216  the Directions panel and chip

`_build_dir_panel`:32121, `_open_dir`:32163, `_dir_close`:32172, `_dir_pick`:32176, `_dir_stop`:32181, `_dir_stop_and_close`:32186, `_dir_tick`:32190

## 32217-32758  v0.44: Grand Central

`_gc_mesh`:32246, `_gc_mat`:32279, `_gc_glass`:32288, `_gb`:32298, `_gb_solid`:32304, `_gb_flush`:32308, `_gc_tree`:32338, `_gc_text`:32343, `_gc_planter`:32358, `_gc_kiosk`:32364, `_goods_color`:32394, `_goods_mat`:32397, `_kiosk_goods`:32401, `_build_grand_central`:32479, `_build_gc_towers`:32647, `_gc_tick`:32742

## 32759-33050  v0.44: filling the empty land

`_loft`:32776, `_fill_clear`:32818, `_build_fill`:32828, `_hg_in_lake`:32876, `_hg_path`:32880, `_floor_note_rot`:32888, `_build_gardens`:32896, `_build_fan_plaza`:33006

## 33051-33085  v0.45: hover car underglow

`_car_underglow`:33054

## 33086-33250  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33087

## 33251-33282  v0.47: street stalls downtown

`_build_street_stalls`:33255, `_cull_people_in`:33275

## 33283-33381  v0.48: places that open as you level up

`_place_lock_of`:33296, `_place_root`:33302, `_place_unlocked`:33305, `_build_place_signs`:33313, `_places_refresh`:33358, `_places_tick`:33375

## 33382-33426  v0.50: city careers

`_career_rank_name`:33407, `_career_mult`:33410, `_career_block_reason`:33415, `_career_start`:33418, `_career_end`:33423

## 33427-33477  v0.52: careers as clear job loops

`_cid`:33454, `_career_target`:33468, `_career_tick`:33475

## 33478-33485  taxi

`_taxi_meter`:33479

## 33486-33489  paramedic

(no functions)

## 33490-33494  police

`_career_chase_over`:33492

## 33495-33500  firefighter

`_fire_aimed`:33496

## 33501-33510  the step bar

`_career_bar_text`:33504, `_career_hud`:33508

## 33511-33537  cut scenes

`_cs_skip`:33529

## 33538-33542  siren

(no functions)

## 33543-33554  the Careers panel

`_build_career_panel`:33544, `_open_careers`:33547, `_career_close`:33551

## 33555-33978  v0.50: homes

`_home_door_spots`:33595, `_build_homes`:33610, `_home_labels`:33639, `_home_door_near`:33648, `_home_origin`:33657, `_home_slot_near`:33660, `_home_exit_near`:33671, `_home_btn`:33678, `_home_interact`:33691, `_home_buy`:33710, `_home_default_layout`:33724, `_home_enter`:33732, `_home_leave`:33752, `_hm`:33760, `_home_build_room`:33779, `_home_refresh_room`:33888, `_furni_build`:33902

## 33979-34314  decorating

`_build_home_panels`:33980, `_open_homes`:34025, `_home_row_go`:34035, `_home_panel_close`:34055, `_deco_open`:34059, `_deco_pick`:34082, `_smoke_careers_homes`:34105

## 34315-34449  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34319, `_home_slots`:34327, `_home_ring`:34354, `_furni_cat`:34360, `_home_fix_layout`:34366, `_home_build_layout`:34394

## 34450-34883  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:34513, `_ch_homes`:34519, `_ch_step_text`:34526, `_ch_step_done`:34537, `_ch_target`:34551, `_ch_finish_chapter`:34560, `_chapters_tick`:34582, `_hud_top_stack`:34622, `_build_chapters_ui`:34652, `_chapters_restart_ask`:34694, `_chapters_restart`:34697, `_chapters_text`:34707, `_open_chapters`:34727, `_chapters_close`:34734, `_smoke_chapters`:34738, `_step_sound`:34859

## 34884-34922  v0.51.1: join and leave messages

`_announce_join`:34891, `_announce_already_here`:34910, `_announce_leave`:34918

## 34923-35187  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:34939, `_shot_tick`:34945, `_draw_shot_icon`:34977, `_shot_enter`:34986, `_shot_exit`:35000, `_shot_release_controls`:35012, `_shot_stick_zone`:35019, `_shot_input`:35022, `_smoke_photo`:35094

## 35188-35486  v0.51.3: stream joiners

`_viewer_count`:35208, `_stream_join_check`:35214, `_stream_join_start`:35221, `_sj_streamer`:35238, `_stream_join_tick`:35247, `_stream_join_land`:35271, `_sj_welcome`:35287, `_smoke_stream_join`:35321, `_career_shot`:35404

## 35487-35603  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:35491, `_st_restore`:35529, `_smoke_streamer_clean`:35550, `_world_bio_passport`:35601

