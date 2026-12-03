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

## 9006-12178  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9007, `_radio_voice`:9010, `_radio_make`:9043, `_radio_set`:9114, `_radio_play`:9136, `_radio_next`:9141, `_radio_talk_line`:9145, `_radio_caption`:9166, `_radio_refresh`:9174, `_process`:9187, `_build_peds`:9238, `_update_peds`:9349, `_update_ped`:9368, `_smoke_test`:9422, `_smoke_chase`:10075, `_smoke_orole`:10108, `_smoke_levels`:10137, `_smoke_bus`:10178, `_smoke_chase_extras`:10263, `_smoke_marina`:10291, `_blocked_at`:10393, `_blocker`:10408, `_on_screen`:10421, `_wait_radio`:10426, `_smoke_radio_peds`:10433, `_smoke_typed_chat`:10503, `_smoke_chat_touch`:10522, `_smoke_cafe`:10543, `_smoke_boutique`:10569, `_smoke_models`:10597, `_smoke_garage_ridge`:10621, `_save_shot`:10997, `_sky_shots`:11007, `_pet_shots`:11036, `_tracker_shots`:11071, `_infected_shots`:11105, `_dayrun_shots`:11156, `_barista_shots`:11213, `_jobs_shots`:11248, `_myworld_shots`:11330, `_raid_shots`:11408, `_exotic_shots`:11512, `_legend_shots`:11537, `star_ok_check`:11595, `_boss_shots`:11599, `_paris_shots`:11696, `_people_shots`:11926, `_shots`:11967, `_shot_car`:12161, `_capture_preview`:12171

## 12179-12827  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12246, `_downtown_count`:12249, `_nearest_downtown`:12256, `_check_downtown`:12270, `_discover_downtown`:12283, `_box_batch`:12297, `_model_batch`:12317, `_cut_ranges`:12371, `_dt_ranges`:12383, `_dt_has`:12390, `_dt_near_cross`:12396, `_place`:12402, `_signal_pole`:12413, `_cyl_batch`:12432, `_city_signals`:12456, `_ensure_light_mats`:12507, `_city_lamps`:12517, `_build_downtown`:12561, `_dt_block`:12761, `_downtown_token`:12767, `_build_park`:12784, `_build_plaza`:12813

## 12828-12931  old city and Bay details

`_build_city_detail`:12829

## 12932-13341  traffic

`_build_traffic`:12933, `_path_sample`:13028, `_light_look`:13042, `_light_green`:13050, `_traffic_place`:13054, `_traffic_blocked_by`:13066, `_traffic_tick`:13078, `_smoke_downtown`:13184, `_skyline_shot`:13296, `_skyline_shots`:13304

## 13342-13710  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13388, `_web_scale`:13451, `_web_fps_tick`:13461, `_world_to_uv`:13486, `_map_angle`:13489, `_build_minimap`:13497, `_open_map`:13570, `_close_map`:13581, `_mini_point`:13588, `_site_markers`:13592, `_draw_arrow`:13624, `_draw_minimap`:13631, `_draw_full_map`:13678, `_minimap_tick`:13703

## 13711-13991  camera views

`_build_view_controls`:13712, `_sky_grade`:13754, `_cycle_view`:13769, `_apply_view`:13779, `_hide_labels`:13823, `_unfade`:13829, `_bake_map`:13835, `_shot_stats`:13885, `_view_shots`:13888, `_smoke_views`:13929

## 13992-14239  v0.17.0: level-up celebration

`_build_level_fx`:14003, `_draw_level_rays`:14040, `_level_fx_tick`:14050, `_level_sound`:14055, `_fx_material`:14097, `_level_up_fx`:14105, `_smoke_level_fx`:14206, `_levelup_shots`:14215

## 14240-14361  v0.18.0: walk-in stadium

`_collider_yaw`:14245, `_build_stadium_walls`:14256, `_look`:14284, `_smoke_stadium_eye`:14293, `_stadium_shots`:14331

## 14362-14523  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14386, `_arrow_mesh`:14398, `_build_guidance`:14421, `_guide_target`:14446, `_guidance_tick`:14475, `_draw_hud_arrow`:14501

## 14524-14709  checkpoints

`_build_checkpoints`:14525, `_refresh_checkpoints`:14570, `_check_checkpoints`:14576, `_activate_checkpoint`:14586, `_checkpoint_spawn`:14607, `_spawn_at_checkpoint`:14612, `_draw_checkpoint_icon`:14628, `_smoke_guidance_checkpoints`:14634, `_guide_shots`:14684

## 14710-14988  v0.18.0: Harbor Dome social hub

`_hub_seat`:14768, `_build_hub`:14772

## 14989-15039  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14990, `_xm_mesh`:14999, `_xm_tree`:15007

## 15040-15363  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15043, `_gt_surface`:15058, `_xm_grand_tree`:15068, `_lux_mat`:15183, `_lux_part`:15199, `_lux_box`:15202, `_lux_cyl`:15207, `_lux_ball`:15215, `_lux_new`:15223, `_lux_commit`:15228, `_lux_sofa_mesh`:15232, `_lux_chair_mesh`:15262, `_lux_table_mesh`:15282, `_lux_pouf_mesh`:15297, `_lux_batch`:15312, `_hub_christmas`:15328

## 15364-15519  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15365

## 15520-15768  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15523, `_vx_cyl`:15530, `_vx_ball`:15538, `_vx_ring`:15546, `_hub_polish`:15554, `_hub_gate`:15577, `_hub_vip`:15639, `_hub_glass`:15752

## 15769-15983  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15770, `_build_hub_bots`:15795, `_seat_of`:15826, `_bubble`:15836, `_emote`:15892, `_hub_people_tick`:15906

## 15984-16102  seats

`_seat_taken`:15985, `_nearest_seat`:15993, `_seat_label`:16005, `_sit`:16021, `_stand_up`:16065, `_seated_tick`:16084

## 16103-16259  game panel

`_build_game_panel`:16104, `_open_game_panel`:16159, `_refresh_game_panel`:16178, `_play_robot`:16223, `_peer_at`:16237, `_opponent_name`:16244, `_pay`:16252

## 16260-16380  tic-tac-toe

`_ttt_ready`:16263, `_ttt_winner`:16269, `_ttt_bot_move`:16279, `_ttt_tap`:16305, `_ttt_code`:16325, `_ttt_check`:16331, `_ttt_tick`:16354

## 16381-16432  rock paper scissors

`_rps_ready`:16382, `_rps_pick`:16388, `_rps_resolve`:16406, `_rps_tick`:16430

## 16433-16515  online table messages

`_online_game_send`:16434, `_hub_game_msg`:16440

## 16516-16591  comedy show

`_joke_start`:16517, `_joke_tick`:16529, `_speak`:16555, `_play_rimshot`:16564

## 16592-17491  quick chat and emotes

`_build_chat`:16614, `_chat_toggle_to`:16731, `_chat_log_add`:16739, `_chat_area`:16745, `_chat_near_count`:16763, `_chat_tick`:16772, `_toggle_chat`:16821, `_chat_fit`:16836, `_chat_clean`:16842, `_chat_wrap`:16859, `_chat_send_text`:16881, `_typing`:16904, `_say`:16907, `_do_emote`:16923, `_smoke_hub`:16932, `_chat_shots`:17106, `_cafe_shots`:17131, `_shop_shots`:17179, `_car_shots`:17228, `_outfit_shots`:17259, `_hub_shots`:17307, `_sg_on_terrace`:17442, `_people_only`:17445, `_people_only_keep_cars_out`:17449, `_car_barrier`:17461, `_hub_keep_cars_out`:17475

## 17492-17657  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17501, `_feed_add`:17510, `_feed_render`:17516, `_feed_tick`:17544, `_online_event_send`:17553, `_at_pvp_table`:17560, `_game_name`:17567, `_send_lfp`:17570, `_lfp_msg`:17587, `_accept_invite`:17608

## 17658-17899  v0.18.2: nickname and HUD relayout

`_nick_rude`:17670, `_clean_nick`:17685, `_build_nick_panel`:17697, `_open_nick`:17735, `_random_nick`:17744, `_save_nick`:17750, `_close_nick`:17769, `_refresh_nick_button`:17778, `_relayout_hud`:17782, `_smoke_nick`:17819, `_nick_shots`:17851, `_smoke_sites_reachable`:17869

## 17900-18187  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17926, `_nearest_civic`:17933, `_check_civic`:17947, `_discover_civic`:17960, `_civ_ranges`:17973, `_civ_has`:17987, `_civ_near_cross`:17993, `_build_civic`:17999, `_civic_token`:18125, `_civic_shots`:18142, `_hub_focus`:18164

## 18188-18297  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18259, `_in_rw_lot`:18262, `_box_batch_rot`:18265, `_multi_collider`:18283

## 18298-18625  circuit geometry

`_cr_point`:18299, `_rw_build_path`:18313, `_rw_dir`:18341, `_rw_bend`:18346, `_ribbon`:18352, `_rw_band`:18372, `_rw_keepout`:18390, `_build_raceway`:18399, `_build_rw_parking`:18433, `_build_rw_pits`:18478, `_build_rw_track`:18515, `_build_rw_trackside`:18556

## 18626-18723  race car rental

`_model_key`:18627, `_race_car_start`:18630, `_tint_ghost`:18668, `_race_car_end`:18681, `_race_keep_cars_out`:18706

## 18724-18738  speed effects

`_eff_max`:18725, `_eff_accel`:18736

## 18739-18789  track helpers

`_rw_seg_progress`:18740, `_rw_track_dist`:18760, `_rw_point_dist`:18771, `_rw_player_progress`:18778, `_rw_target`:18784

## 18790-19026  events

`_rec_stop`:18791, `_rw_place`:18807, `_rw_grid_pos`:18814, `_rw_start`:18819, `_rw_spawn_ai`:18851, `_rw_ai_place`:18875, `_rw_tick`:18886, `_rw_ai_tick`:18939, `_rw_lap_done`:18981, `_rw_finish`:18993, `_rw_fmt`:19024

## 19027-19079  boosters and spikes

`_rw_buy`:19028, `_rw_use_boost`:19046, `_rw_use_spike`:19054, `_rw_drop_spike_at`:19065

## 19080-19137  online races

`_race_msg`:19081, `_join_race`:19103

## 19138-19493  raceway panel, HUD, board

`_build_raceway_ui`:19139, `_rw_layout`:19199, `_rw_open`:19206, `_rw_close`:19212, `_rw_refresh_panel`:19216, `_rw_refresh_board`:19229, `_rw_hud`:19241, `_peer_car_model`:19265, `_smoke_raceway`:19275, `_race_shots`:19456

## 19494-19701  v0.22.0: Call Car

`_call_block_reason`:19500, `_call_spot`:19517, `_call_car`:19548, `_play_horn`:19572, `_smoke_follow_call`:19596, `_follow_shots`:19669

## 19702-20175  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19733, `_walk_speed`:19743, `_place_portal_button`:19749, `_portal_pressed`:19756, `_build_travel`:19764, `_toggle_run`:19869, `_refresh_run`:19873, `_hud_v23_tick`:19881, `_travel_block_reason`:19913, `_travel_open`:19933, `_open_travel`:19939, `_open_worlds`:19945, `_open_case`:19951, `_case_step`:19963, `_case_refresh`:19967, `_case_submit`:19971, `_close_case`:19980, `_sky_go`:19984, `_close_worlds`:19994, `_refresh_worlds`:19998, `_world_go`:20004, `_close_travel`:20011, `_refresh_travel`:20015, `_travel_to`:20023, `_smoke_travel`:20050, `_v23_shots`:20088

## 20176-20249  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20183, `_qr_button`:20198, `_qr_layout`:20237, `_smoke_qr`:20243

## 20250-20686  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20270, `_open_crate`:20286, `_build_crate_ui`:20303, `_crate_pick`:20390, `_crate_reveal`:20413, `_crate_draw_car`:20440, `_crate_confetti`:20459, `_crate_sound`:20484, `_crate_drive`:20510, `_feed_add_system`:20540, `_smoke_crate`:20543, `_crate_shots`:20591

## 20687-21178  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20728, `_quick_today`:20733, `_quick_is_done`:20736, `_quick_left`:20739, `_quick_next`:20746, `_quick_fix_target`:20759, `_quick_daily_check`:20773, `_quick_complete`:20787, `_quick_side`:20821, `_build_quick_props`:20839, `_daily_shots`:20991, `_quick_props_refresh`:21033, `_quick_fx`:21037, `_play_coin`:21053, `_smoke_quick`:21070

## 21179-21329  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21188, `_quest_nearby`:21243, `_open_quests`:21250, `_close_quests`:21257, `_refresh_quests`:21261, `_quest_pick`:21287, `_quest_mode`:21301, `_smoke_quests`:21304

## 21330-21364  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21334, `_my_tag_tick`:21337

## 21365-21679  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21382, `_fc_torus`:21392, `_fc_pearl`:21400, `_fc_chrome`:21410, `_fc_glass`:21419, `_fc_glow`:21429, `_fc_ghost`:21438, `_fc_holo`:21450, `_fc_mesh`:21460, `_fc_sphere`:21480, `_fc_capsule`:21488, `_fc_cone`:21496, `_build_food_court`:21505, `_food_court_tick`:21659

## 21680-22001  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21709, `_cm_bench`:21725, `_build_commons`:21738, `_commons_tick`:21960

## 22002-22316  v0.36: the daily puzzle

`_pz_today`:22025, `_pz_new`:22028, `_pz_neighbours`:22073, `_pz_flip`:22083, `_pz_done`:22088, `_pz_tap`:22096, `_pz_win`:22112, `_pz_reset`:22133, `_puzzle_near`:22137, `_open_puzzle`:22142, `_close_puzzle`:22150, `_pz_refresh_sign`:22154, `_build_puzzle_panel`:22162, `_pz_draw`:22193, `_smoke_chat`:22234, `_smoke_feet`:22272, `_smoke_commons`:22293

## 22317-22505  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22379, `_bio_theta`:22383, `_bio_sec_n`:22388, `_bio_sec_of`:22391, `_bio_pt`:22394, `_bio_lp`:22399, `_bio_la`:22403, `_bio_dir`:22407, `_bio_hex_r`:22410, `_bio_apo`:22415, `_bio_open_angles`:22421, `_bio_si`:22431, `_bm`:22437, `_bsph`:22442, `_blow`:22445, `_bcone`:22456, `_bbox`:22459, `_bp`:22462, `_bq`:22467, `_bio_glass_mat`:22471, `_bio_water_mat`:22484, `_bio_mat`:22496

## 22506-22878  building blocks

`_bio_inst`:22507, `_bio_add`:22513, `_bio_model`:22516, `_bio_nature_mesh`:22522, `_bio_flush`:22556, `_bio_bar`:22591, `_bio_slab`:22604, `_bio_body`:22619, `_bio_cyl_col`:22632, `_bio_hexmesh`:22645, `_bio_hexslab`:22657, `_bio_hexpt`:22663, `_bio_gridshell`:22670, `_bio_rail`:22777, `_bio_rail_arc`:22782, `_bio_disc_deck`:22794, `_bio_ring_deck`:22800, `_bio_helix`:22811, `_bio_pillar`:22831, `_bio_cafe`:22837, `_bio_fence_line`:22851, `_bio_fence_seg`:22856, `_bio_pen`:22866

## 22879-23380  building

`_build_biosphere`:22880, `_build_biosphere_legacy`:22884, `_bio_text`:23046, `_bio_plaque`:23064, `_bio_ticket_hall`:23078, `_on_foot_collision_guard`:23134, `_bio_inside`:23144, `_bio_pass_ok`:23147, `_ticket_near`:23151, `_bio_buy_pass`:23156, `_bio_gates_update`:23172, `_bio_gate_tick`:23198, `_bio_tunnel`:23210, `_bio_grounds`:23263, `_bio_dome`:23309, `_bio_deck_mats`:23377

## 23381-23536  garden planting

`_bio_free`:23382, `_bio_spot`:23399, `_bio_garden`:23407, `_bio_pine`:23448, `_bio_tree`:23451, `_bio_big_tree`:23461, `_bio_rock`:23466, `_bio_pond`:23469, `_bio_particles`:23473, `_bio_mist`:23501, `_bio_mini_dome`:23530

## 23537-23944  the four layouts

`_bio_winter`:23538, `_bio_spring`:23630, `_bio_summer`:23755, `_bio_autumn`:23839

## 23945-24215  animals

`_bio_spawn`:23946, `_bio_load_animal`:24018, `_bio_make_quad`:24039, `_bio_load_bird`:24116, `_bio_make_penguin`:24136, `_bio_make_bird`:24158, `_bio_make_flamingo`:24182, `_bio_make_butterfly`:24203

## 24216-24361  animation, spotting and rewards

`_bio_stuck_check`:24221, `_biosphere_tick`:24239, `_bio_animate`:24262, `_bio_spot_check`:24342, `_bio_spotted`:24354, `_smoke_biosphere`:24358

## 24362-24886  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24449, `_wear_piece`:24452, `_wear_mat`:24475, `_person_index`:24491, `_dress`:24514, `_smoke_style`:24627, `_style_shots`:24778, `_npc_look`:24850

## 24887-25040  your look: apply, save, share

`_look_clean`:24891, `_look_pack`:24906, `_owns`:24912, `_apply_look`:24917, `_relic_model`:24928, `_fc_mesh_mat`:24993, `_relic_refresh`:24996, `_relic_tick`:25010, `_peer_style`:25021

## 25041-25468  stores and the wardrobe

`_style_today`:25060, `_style_items`:25063, `_style_cat`:25071, `_style_price`:25074, `_style_deal`:25088, `_style_price_base`:25101, `_relic_stock`:25108, `_build_style_panel`:25120, `_open_store`:25160, `_open_wardrobe`:25179, `_style_close`:25182, `_style_finish`:25186, `_sync_old_avatar`:25201, `_style_tabs_for`:25208, `_refresh_style`:25213, `_style_body_rows`:25364, `_style_set_tab`:25381, `_style_step`:25385, `_style_color`:25390, `_style_pick`:25395, `_style_buy`:25430, `_ach_relics_check`:25452, `_style_face_camera`:25457

## 25469-25936  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25505, `_ga_text`:25511, `_ga_box`:25528, `_build_galleria`:25544, `_ga_inner_tick`:25685, `_ga_shell`:25701, `_ga_inside`:25751, `_bio_cyl_col_on`:25754, `_ga_models`:25766, `_ga_lbox`:25781, `_ga_ltext`:25795, `_ga_store`:25802, `_bio_cafe_on`:25904, `_ga_mannequins`:25912

## 25937-26088  featured outfits and the Sky Run

`_ga_featured_look`:25950, `_build_ga_fun`:25971, `_ga_fun_tick`:26016, `_sky_finish`:26043, `_extra_near`:26062, `_extra_open`:26071, `_store_near`:26080

## 26089-26185  v0.41: THE SKY GARDEN

`_sg_now`:26143, `_sg_progress`:26146, `_sg_time`:26152, `_sg_stock`:26159, `_sg_mut_roll`:26174

## 26186-26323  building

`_sg_box`:26187, `_sg_text`:26193, `_build_sky_garden`:26207, `_sg_seed_spot`:26318, `_sg_codex_spot`:26321

## 26324-26504  plants

`_sg_plant_model`:26325, `_sg_refresh_all`:26430, `_sg_refresh`:26434, `_sky_garden_tick`:26470, `_sg_ready_count`:26489, `_sg_boot_note`:26496

## 26505-26624  interacting

`_sg_near`:26506, `_sg_button_text`:26529, `_sg_value`:26542, `_sg_interact`:26546, `_sg_buy`:26562, `_sg_plant`:26584, `_sg_harvest`:26595

## 26625-26868  the garden screen

`_build_sg_panel`:26626, `_sg_open`:26661, `_sg_close`:26670, `_sg_row`:26674, `_sg_refresh_panel`:26689, `_sg_pick_buy`:26734, `_sg_pick_plant`:26738, `_smoke_car_barriers`:26744, `_smoke_sky_garden`:26785

## 26869-26907  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26900, `_pass_day`:26903

## 26908-26939  album

`_album_pages`:26909, `_album_claim`:26924

## 26940-26991  season

`_season_index`:26941, `_season_tick`:26944, `_season_xp`:26953, `_season_tier`:26956, `_season_reward`:26959, `_season_claim`:26973

## 26992-26999  Harbor Night

`_harbor_night`:26993

## 27000-27031  check-in calendar

`_cal_tick`:27001

## 27032-27208  the panel

`_build_hp_panel`:27033, `_open_pass`:27068, `_hp_open`:27071, `_hp_close`:27078, `_hp_row`:27082, `_hp_bar`:27097, `_hp_refresh`:27101, `_smoke_pass`:27146

## 27209-27447  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27213, `_cash_pill_tick`:27221, `_build_lb`:27259, `_open_lb`:27305, `_close_lb`:27313, `_lb_pick`:27317, `_lb_headers`:27322, `_lb_url`:27326, `_lb_me`:27329, `_lb_level`:27334, `_lb_test_run`:27344, `_lb_tick`:27351, `_lb_upload`:27359, `_lb_fetch`:27369, `_lb_got`:27377, `_lb_value`:27390, `_lb_refresh_ui`:27401

## 27448-28011  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27473, `_market_near`:27552, `_build_gear`:27562, `_gear_piece`:27570, `_pet_m`:27615, `_pet_eyes`:27629, `_build_pet`:27636, `_pet_nose`:27774, `_pet_anim`:27777, `_market_apply`:27788, `_market_tick`:27812, `_build_market_panel`:27837, `_open_market`:27863, `_close_market`:27870, `_refresh_market`:27874, `_market_pick`:27927, `_toggle_board`:27965, `_board_tick`:27975

## 28012-28256  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28044, `_ds_label`:28063, `_build_display`:28077, `_ds_got`:28157, `_ds_sorted`:28166, `_ds_render_board`:28180, `_ds_render_news`:28206, `_display_tick`:28227

## 28257-28435  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28274, `_toggle_streamer`:28361, `_streamer_badge_tap`:28377, `_streamer_tick`:28381

## 28436-28472  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28442, `_car_back`:28449, `_car_park_tick`:28456

## 28473-28569  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28477, `_bus_eta`:28531, `_bus_displays_tick`:28547

## 28570-28861  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28588, `_treasure_pick`:28591, `_treasure_spot`:28600, `_treasure_district`:28604, `_treasure_clue`:28616, `_treasure_prop`:28629, `_tp_part`:28632, `_tp_sphere`:28642, `_tp_cyl`:28650, `_treasure_prop_side`:28659, `_build_treasure_props`:28671, `_build_treasure`:28715, `_treasure_dir_char`:28784, `_treasure_tick`:28793, `_treasure_claim`:28847

## 28862-28962  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28863, `_halo_mat`:28895, `_smoke_treasure`:28920

## 28963-29286  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28984, `_fm_send`:28987, `_fm_area`:28993, `_fm_glow_mesh`:29009, `_fm_block_reason`:29027, `_fm_start`:29039, `_fm_announce`:29067, `_fm_finish`:29070, `_fm_msg`:29088, `_fm_check_paid`:29139, `_fm_tick`:29157, `_smoke_findme`:29213

## 29287-29397  v0.24.2: road map (for moving people off the road)

`_floor_note`:29293, `_floor_disc`:29307, `_floor_top`:29316, `_ground_at`:29334, `_note_road`:29352, `_on_road`:29359, `_ped_curb`:29369, `_curb_spot`:29379

## 29398-29693  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29420, `_ex_grid`:29428, `_ex_lamps`:29463, `_ex_umbrella`:29486, `_ex_yards`:29493, `_build_expansion`:29508, `_expand_shots`:29671

## 29694-29888  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29735, `_v27_near_cross`:29827, `_v27_near_any_road`:29834, `_v27_in_district`:29840, `_sea_tick`:29854, `_sea_tow`:29873

## 29889-30556  Harbor Loop sky train

`_sky_build_path`:29940, `_sky_pos`:29981, `_sky_dir`:29995, `_sky_project`:30000, `_sky_trip_time`:30019, `_sky_trip_dist`:30025, `_sky_now`:30036, `_sky_state`:30039, `_sky_time_at_station`:30054, `_sky_next_arrival`:30061, `_build_skytrain`:30074, `_sky_make_car`:30226, `_sky_skin`:30263, `_sky_place_trains`:30283, `_sky_build_station`:30302, `_sky_near`:30367, `_sky_fmt`:30376, `_sky_enter`:30380, `_sky_leave_platform`:30398, `_sky_board`:30408, `_sky_alight`:30422, `_sky_action`:30436, `_sky_tick`:30453, `_sky_camera`:30493, `_tour_today`:30509, `_tour_stamp`:30512, `_sky_hud`:30535

## 30557-30940  Day and night

`_toggle_weather`:30640, `_refresh_weather_button`:30646, `_game_hour`:30652, `_day_key`:30664, `_night_setup`:30679, `_night_scan_mesh`:30769, `_daynight_tick`:30794, `_daynight_apply`:30804, `_daynight_lights`:30925, `_cycle_day_mode`:30930, `_refresh_time_button`:30937

## 30941-31578  v0.27 smoke test and screenshots

`_smoke_v27`:30942, `_city_shots`:31147

## 31579-31995  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31613, `_ap_plane`:31789, `_ap_truck`:31809, `_ap_baggage_train`:31850, `_ap_loop_pos`:31863, `_ap_loop_len`:31879, `_ap_flight_at`:31885, `_ap_tick`:31909, `_airport_ped_plan`:31932, `_smoke_airport`:31952

## 31996-32509  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32010, `_nav_spot`:32017, `_nav_idx`:32021, `_nav_pos`:32028, `_nav_blocked`:32032, `_nav_nearest_free`:32042, `_nav_bfs`:32070, `_nav_build`:32114, `_stroller`:32185, `_stroll_place`:32201, `_stroll_next`:32222, `_nav_clear_line`:32256, `_stroll_aim`:32267, `_strollers_tick`:32299, `_smoke_strollers`:32394

## 32510-32670  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32545, `_dir_fmt`:32548, `_signpost_spot`:32551, `_build_signposts`:32568

## 32671-32767  the Directions panel and chip

`_build_dir_panel`:32672, `_open_dir`:32714, `_dir_close`:32723, `_dir_pick`:32727, `_dir_stop`:32732, `_dir_stop_and_close`:32737, `_dir_tick`:32741

## 32768-33309  v0.44: Grand Central

`_gc_mesh`:32797, `_gc_mat`:32830, `_gc_glass`:32839, `_gb`:32849, `_gb_solid`:32855, `_gb_flush`:32859, `_gc_tree`:32889, `_gc_text`:32894, `_gc_planter`:32909, `_gc_kiosk`:32915, `_goods_color`:32945, `_goods_mat`:32948, `_kiosk_goods`:32952, `_build_grand_central`:33030, `_build_gc_towers`:33198, `_gc_tick`:33293

## 33310-33601  v0.44: filling the empty land

`_loft`:33327, `_fill_clear`:33369, `_build_fill`:33379, `_hg_in_lake`:33427, `_hg_path`:33431, `_floor_note_rot`:33439, `_build_gardens`:33447, `_build_fan_plaza`:33557

## 33602-33636  v0.45: hover car underglow

`_car_underglow`:33605

## 33637-33801  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33638

## 33802-33833  v0.47: street stalls downtown

`_build_street_stalls`:33806, `_cull_people_in`:33826

## 33834-33932  v0.48: places that open as you level up

`_place_lock_of`:33847, `_place_root`:33853, `_place_unlocked`:33856, `_build_place_signs`:33864, `_places_refresh`:33909, `_places_tick`:33926

## 33933-33977  v0.50: city careers

`_career_rank_name`:33958, `_career_mult`:33961, `_career_block_reason`:33966, `_career_start`:33969, `_career_end`:33974

## 33978-34028  v0.52: careers as clear job loops

`_cid`:34005, `_career_target`:34019, `_career_tick`:34026

## 34029-34036  taxi

`_taxi_meter`:34030

## 34037-34040  paramedic

(no functions)

## 34041-34045  police

`_career_chase_over`:34043

## 34046-34051  firefighter

`_fire_aimed`:34047

## 34052-34061  the step bar

`_career_bar_text`:34055, `_career_hud`:34059

## 34062-34088  cut scenes

`_cs_skip`:34080

## 34089-34093  siren

(no functions)

## 34094-34105  the Careers panel

`_build_career_panel`:34095, `_open_careers`:34098, `_career_close`:34102

## 34106-34529  v0.50: homes

`_home_door_spots`:34146, `_build_homes`:34161, `_home_labels`:34190, `_home_door_near`:34199, `_home_origin`:34208, `_home_slot_near`:34211, `_home_exit_near`:34222, `_home_btn`:34229, `_home_interact`:34242, `_home_buy`:34261, `_home_default_layout`:34275, `_home_enter`:34283, `_home_leave`:34303, `_hm`:34311, `_home_build_room`:34330, `_home_refresh_room`:34439, `_furni_build`:34453

## 34530-34865  decorating

`_build_home_panels`:34531, `_open_homes`:34576, `_home_row_go`:34586, `_home_panel_close`:34606, `_deco_open`:34610, `_deco_pick`:34633, `_smoke_careers_homes`:34656

## 34866-35000  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34870, `_home_slots`:34878, `_home_ring`:34905, `_furni_cat`:34911, `_home_fix_layout`:34917, `_home_build_layout`:34945

## 35001-35434  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35064, `_ch_homes`:35070, `_ch_step_text`:35077, `_ch_step_done`:35088, `_ch_target`:35102, `_ch_finish_chapter`:35111, `_chapters_tick`:35133, `_hud_top_stack`:35173, `_build_chapters_ui`:35203, `_chapters_restart_ask`:35245, `_chapters_restart`:35248, `_chapters_text`:35258, `_open_chapters`:35278, `_chapters_close`:35285, `_smoke_chapters`:35289, `_step_sound`:35410

## 35435-35473  v0.51.1: join and leave messages

`_announce_join`:35442, `_announce_already_here`:35461, `_announce_leave`:35469

## 35474-35738  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35490, `_shot_tick`:35496, `_draw_shot_icon`:35528, `_shot_enter`:35537, `_shot_exit`:35551, `_shot_release_controls`:35563, `_shot_stick_zone`:35570, `_shot_input`:35573, `_smoke_photo`:35645

## 35739-36037  v0.51.3: stream joiners

`_viewer_count`:35759, `_stream_join_check`:35765, `_stream_join_start`:35772, `_sj_streamer`:35789, `_stream_join_tick`:35798, `_stream_join_land`:35822, `_sj_welcome`:35838, `_smoke_stream_join`:35872, `_career_shot`:35955

## 36038-36154  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36042, `_st_restore`:36080, `_smoke_streamer_clean`:36101, `_world_bio_passport`:36152

