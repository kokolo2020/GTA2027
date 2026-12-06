# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-704  Core (unlabelled)

`_symbol_font`:313, `_ready`:325, `_surf_texture`:647, `_surface_material`:669

## 705-777  v0.34.6: futuristic towers for the old city

`_future_tower`:709

## 778-856  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:785, `_skin_common`:820, `_future_wall`:828, `_future_roof`:842, `_future_pave`:850

## 857-917  v0.34.4: futuristic road surface

`_road_textures`:864, `_future_road`:898

## 918-2126  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:937, `_real_tex`:978, `_real_setup`:986, `_real_kind`:1007, `_realify`:1013, `_real_glass`:1050, `_make_window_textures`:1070, `_material`:1103, `_box`:1128, `_sign`:1150, `_build_world`:1162, `_future_kiosk`:1273, `_build_collectibles`:1299, `_auto_collect_tick`:1332, `_find_count`:1353, `_nearest_find`:1360, `_destination`:1374, `_toggle_activity`:1410, `_collect_find`:1439, `_owned_count`:1454, `_ridge_open`:1461, `_ridge_count`:1465, `_nearest_ridge`:1472, `_apply_car`:1486, `_tune_level`:1516, `_tune_cost`:1519, `_car_stats`:1525, `_buy_tune`:1532, `_open_tune`:1553, `_back_to_garage`:1559, `_refresh_tune`:1563, `_bay_open`:1574, `_area_open`:1577, `_bay_count`:1580, `_nearest_bay`:1587, `_build_bay`:1601, `_check_bay`:1654, `_discover_bay`:1667, `_north_count`:1680, `_north_open`:1687, `_nearest_north`:1690, `_check_north`:1704, `_discover_north`:1717, `_prop`:1730, `_collider`:1744, `_first_mesh`:1754, `_scatter`:1763, `_prop_stretch`:1797, `_north_token`:1806, `_nm_roads`:1833, `_prop_big`:1848, `_nm_near_cross`:1864, `_build_north`:1871, `_build_nm_blocks`:1988, `_build_north_landscape`:2073, `_nm_free`:2100, `_build_landscape`:2110

## 2127-2629  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2128, `_online_toggle`:2142, `_online_autostart`:2168, `_online_connect`:2187, `_online_stop`:2194, `_online_next_ref`:2205, `_online_send`:2209, `_online_join_frame`:2213, `_online_pos_frame`:2216, `_online_tick`:2225, `_online_handle`:2266, `_online_clean_name`:2330, `_online_peer_update`:2339, `_online_make_peer`:2409, `_peer_look`:2450, `_online_tint`:2507, `_paint_mat`:2523, `_online_update_peers`:2535, `_online_clear_peers`:2615, `_online_refresh_button`:2620

## 2630-2802  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2710, `_marina_count`:2713, `_nearest_marina`:2720, `_check_marina`:2734, `_discover_marina`:2747, `_shop_available`:2760, `_nearest_shop`:2763, `_premium_cars`:2771, `_glass`:2778, `_shop_building`:2784, `_shop_pad`:2794

## 2803-3322  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2804, `_bus_last`:2807, `_build_bus`:2810, `_bus_boxes`:2837, `_bus_skin`:2847, `_bus_side`:2860, `_bus_reset`:2863, `_bus_text`:2872, `_bus_tick`:2877, `_bus_near`:2917, `_bus_board`:2928, `_bus_alight`:2943, `_build_marina`:2957, `_set_hat`:3067, `_build_hat`:3070, `_cyl`:3135, `_hat_part`:3144, `_apply_avatar`:3153, `_shop_count`:3165, `_shop_open`:3175, `_shop_step`:3193, `_shop_close`:3199, `_owned_text`:3212, `_refresh_shop`:3215, `_shop_action`:3268, `_journal_flip`:3319

## 3323-3377  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3334, `_xp`:3337, `_level_for`:3344, `_level`:3352, `_level_text`:3355, `_check_level`:3365

## 3378-3480  v0.11.0: online police vs thief

`_orole_ready`:3379, `_orole_start`:3382, `_orole_end`:3409, `_orole_tick`:3418

## 3481-4429  v0.10.0: chase mode (offline)

`_chase_open`:3482, `_chase_clear`:3487, `_chase_make_unit`:3501, `_chase_spawn_point`:3531, `_chase_start`:3540, `_chase_end`:3576, `_chase_steer`:3595, `_chase_roadblock`:3631, `_chase_heli_build`:3676, `_chase_extras`:3702, `_chase_tick`:3729, `_start_trial`:3793, `_cancel_trial`:3820, `_check_trial`:3825, `_finish_trial`:3842, `_trial_count`:3858, `_open_trials`:3865, `_refresh_trials`:3869, `_update_gate`:3881, `_slab`:3899, `_build_ridge`:3917, `_check_ridge`:3985, `_discover`:3998, `_mission_progress`:4012, `_check_missions`:4074, `_open_garage`:4085, `_open_journal`:4090, `_close_sub`:4095, `_bar`:4098, `_refresh_garage`:4102, `_garage_step`:4127, `_garage_action`:4131, `_refresh_journal`:4151, `_visited_shops`:4184, `_build_panels`:4191, `_build_player`:4351, `_build_car`:4389, `_try_model`:4418

## 4430-5116  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4431, `_kshader`:4505, `_ksync`:4511, `_kskin`:4526, `_make_kperson`:4532, `_hat_y`:4596, `_sit_drop`:4599, `_kplay`:4602, `_kpeople_tick`:4612, `_pose_person`:4641, `_pose_limbs`:4658, `_person_lift`:4720, `_snap_crowd_feet`:4733, `_people_life_tick`:4749, `_life_one`:4786, `_cull_person`:4796, `_recolor_car_model`:4804, `_apply_car_model`:4818, `_landmark`:4838, `_label`:4848, `_button`:4855, `_panel`:4867, `_build_hud`:4877

## 5117-5235  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5123, `_menu_tab`:5129, `_watch_tick`:5152, `_watch_count`:5194, `_online_pill_tap`:5201, `_online_pill_tick`:5207, `online_config_ok`:5233

## 5236-5273  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5239, `_offroad`:5245, `_ground_near`:5258, `_collectibles_on_road`:5265

## 5274-5413  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5286, `_build_quest_offer`:5290, `_quest_offer_tick`:5320, `_quest_auto_pick`:5370, `_quest_accept`:5385, `_quest_decline`:5399, `_quest_stop`:5405

## 5414-5781  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5438, `_holo_material`:5447, `_build_future`:5455, `_build_neon`:5469, `_model_profile`:5538, `_model_body_box`:5561, `_build_holograms`:5575, `_holo_tick`:5625, `_build_sky_traffic`:5642, `_sky_hover_car`:5660, `_sky_drone`:5707, `_sky_traffic_tick`:5751, `_future_lights`:5770

## 5782-6281  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5841, `_crew_col`:5849, `_peer_crewmate`:5852, `_set_ring_color`:5855, `_level_color`:5882, `_tier_color`:5895, `_my_ach_tier`:5898, `_style_ring`:5905, `_social_peer_extras`:5953, `_social_tag`:5967, `_my_tag_extra`:5979, `_soc_send`:5992, `_social_msg`:6007, `_social_accept`:6046, `_social_go`:6067, `_soc_friend`:6086, `_soc_invite`:6093, `_soc_goto`:6098, `_soc_high_five`:6106, `_soc_gift`:6126, `_soc_crew_invite`:6143, `_gift_day_check`:6150, `_crew_create`:6156, `_crew_cycle_color`:6166, `_crew_leave`:6171, `_crew_mate_near`:6179, `_crew_board`:6187, `_build_social`:6206, `_social_online`:6268, `_open_social`:6272, `_close_social`:6278

## 6282-6532  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6285, `_track_pos`:6294, `_social_row_button`:6305, `_refresh_social`:6312, `_on_dance_floor`:6374, `_toggle_dance`:6377, `_build_dance_floor`:6385, `_social_tick`:6411, `_photo`:6483

## 6533-7028  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6555, `_game_state`:6563, `_build_arcade`:6575, `_c4_empty`:6626, `_c4_drop_row`:6632, `_c4_winner`:6638, `_c4_bot_move`:6659, `_c4_code`:6688, `_c4_ready`:6694, `_c4_tap`:6697, `_c4_check`:6718, `_c4_tick`:6742, `_rx_ready`:6769, `_rx_start`:6772, `_rx_tap`:6786, `_rx_send_time`:6811, `_rx_resolve`:6818, `_rx_tick`:6844, `_mem_start`:6859, `_mem_tap`:6875, `_mem_finish`:6890, `_mem_tick`:6906, `_mem_board_text`:6913, `_build_arcade_panel`:6924, `_refresh_arcade_panel`:6967

## 7029-7322  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7092, `_quiz_slot`:7095, `_quiz_question`:7105, `_quiz_bot_score`:7134, `_in_quiz`:7143, `_build_quiz`:7146, `_quiz_answer`:7216, `_quiz_msg`:7229, `_quiz_board`:7237, `_quiz_tick`:7247, `_quiz_refresh`:7289

## 7323-9052  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7494, `_sites_found`:7497, `_sites_total`:7500, `_bits`:7503, `_ach_value`:7510, `_ach_tick`:7565, `_ach_check`:7590, `_ach_by_id`:7626, `_ach_msg`:7632, `_build_ach`:7645, `_ach_show`:7676, `_open_ach`:7696, `_close_ach`:7702, `_refresh_ach`:7706, `_ach_num`:7737, `_minimap_tap`:7740, `_menu_go`:7747, `_menu_stay`:7752, `_menu_call_car`:7756, `_toggle_clean_hud`:7762, `_go_raid`:7768, `_go_my_world`:7772, `_go_work`:7776, `_toggle_fx`:7780, `_show_profile`:7792, `_refresh_menu_buttons`:7802, `_clean_hud_tick`:7816, `_draw_joystick`:7857, `_input`:7862, `_touch_text_focus`:7965, `_stick_zone`:7989, `_notification`:7993, `_physics_process`:8010, `_follow_camera`:8167, `_follow_walk_camera`:8212, `_interact`:8235, `_refresh_hud`:8397, `_open_panel`:8526, `_layout_panels`:8556, `_toggle_menu`:8583, `_rescue`:8629, `_cash_note`:8663, `_show_cash_log`:8681, `_show_toast`:8698, `_save_progress`:8702, `_load_progress`:8819

## 9053-12247  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9054, `_radio_voice`:9057, `_radio_make`:9090, `_radio_set`:9161, `_radio_play`:9183, `_radio_next`:9188, `_radio_talk_line`:9192, `_radio_caption`:9213, `_radio_refresh`:9221, `_process`:9234, `_build_peds`:9285, `_update_peds`:9396, `_update_ped`:9415, `_smoke_test`:9469, `_smoke_chase`:10122, `_smoke_orole`:10155, `_smoke_levels`:10184, `_smoke_bus`:10225, `_smoke_chase_extras`:10310, `_smoke_marina`:10338, `_blocked_at`:10440, `_blocker`:10455, `_on_screen`:10468, `_wait_radio`:10473, `_smoke_radio_peds`:10480, `_smoke_typed_chat`:10550, `_smoke_chat_touch`:10569, `_smoke_cafe`:10590, `_smoke_boutique`:10616, `_smoke_models`:10644, `_smoke_garage_ridge`:10668, `_save_shot`:11044, `_sky_shots`:11054, `_pet_shots`:11083, `_tracker_shots`:11118, `_infected_shots`:11152, `_dayrun_shots`:11203, `_barista_shots`:11282, `_jobs_shots`:11317, `_myworld_shots`:11399, `_raid_shots`:11477, `_exotic_shots`:11581, `_legend_shots`:11606, `star_ok_check`:11664, `_boss_shots`:11668, `_paris_shots`:11765, `_people_shots`:11995, `_shots`:12036, `_shot_car`:12230, `_capture_preview`:12240

## 12248-12896  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12315, `_downtown_count`:12318, `_nearest_downtown`:12325, `_check_downtown`:12339, `_discover_downtown`:12352, `_box_batch`:12366, `_model_batch`:12386, `_cut_ranges`:12440, `_dt_ranges`:12452, `_dt_has`:12459, `_dt_near_cross`:12465, `_place`:12471, `_signal_pole`:12482, `_cyl_batch`:12501, `_city_signals`:12525, `_ensure_light_mats`:12576, `_city_lamps`:12586, `_build_downtown`:12630, `_dt_block`:12830, `_downtown_token`:12836, `_build_park`:12853, `_build_plaza`:12882

## 12897-13000  old city and Bay details

`_build_city_detail`:12898

## 13001-13410  traffic

`_build_traffic`:13002, `_path_sample`:13097, `_light_look`:13111, `_light_green`:13119, `_traffic_place`:13123, `_traffic_blocked_by`:13135, `_traffic_tick`:13147, `_smoke_downtown`:13253, `_skyline_shot`:13365, `_skyline_shots`:13373

## 13411-13779  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13457, `_web_scale`:13520, `_web_fps_tick`:13530, `_world_to_uv`:13555, `_map_angle`:13558, `_build_minimap`:13566, `_open_map`:13639, `_close_map`:13650, `_mini_point`:13657, `_site_markers`:13661, `_draw_arrow`:13693, `_draw_minimap`:13700, `_draw_full_map`:13747, `_minimap_tick`:13772

## 13780-14060  camera views

`_build_view_controls`:13781, `_sky_grade`:13823, `_cycle_view`:13838, `_apply_view`:13848, `_hide_labels`:13892, `_unfade`:13898, `_bake_map`:13904, `_shot_stats`:13954, `_view_shots`:13957, `_smoke_views`:13998

## 14061-14308  v0.17.0: level-up celebration

`_build_level_fx`:14072, `_draw_level_rays`:14109, `_level_fx_tick`:14119, `_level_sound`:14124, `_fx_material`:14166, `_level_up_fx`:14174, `_smoke_level_fx`:14275, `_levelup_shots`:14284

## 14309-14430  v0.18.0: walk-in stadium

`_collider_yaw`:14314, `_build_stadium_walls`:14325, `_look`:14353, `_smoke_stadium_eye`:14362, `_stadium_shots`:14400

## 14431-14609  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14455, `_arrow_mesh`:14467, `_build_guidance`:14490, `_guide_target`:14515, `_guidance_tick`:14561, `_draw_hud_arrow`:14587

## 14610-14795  checkpoints

`_build_checkpoints`:14611, `_refresh_checkpoints`:14656, `_check_checkpoints`:14662, `_activate_checkpoint`:14672, `_checkpoint_spawn`:14693, `_spawn_at_checkpoint`:14698, `_draw_checkpoint_icon`:14714, `_smoke_guidance_checkpoints`:14720, `_guide_shots`:14770

## 14796-15074  v0.18.0: Harbor Dome social hub

`_hub_seat`:14854, `_build_hub`:14858

## 15075-15125  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15076, `_xm_mesh`:15085, `_xm_tree`:15093

## 15126-15449  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15129, `_gt_surface`:15144, `_xm_grand_tree`:15154, `_lux_mat`:15269, `_lux_part`:15285, `_lux_box`:15288, `_lux_cyl`:15293, `_lux_ball`:15301, `_lux_new`:15309, `_lux_commit`:15314, `_lux_sofa_mesh`:15318, `_lux_chair_mesh`:15348, `_lux_table_mesh`:15368, `_lux_pouf_mesh`:15383, `_lux_batch`:15398, `_hub_christmas`:15414

## 15450-15605  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15451

## 15606-15854  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15609, `_vx_cyl`:15616, `_vx_ball`:15624, `_vx_ring`:15632, `_hub_polish`:15640, `_hub_gate`:15663, `_hub_vip`:15725, `_hub_glass`:15838

## 15855-16069  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15856, `_build_hub_bots`:15881, `_seat_of`:15912, `_bubble`:15922, `_emote`:15978, `_hub_people_tick`:15992

## 16070-16188  seats

`_seat_taken`:16071, `_nearest_seat`:16079, `_seat_label`:16091, `_sit`:16107, `_stand_up`:16151, `_seated_tick`:16170

## 16189-16345  game panel

`_build_game_panel`:16190, `_open_game_panel`:16245, `_refresh_game_panel`:16264, `_play_robot`:16309, `_peer_at`:16323, `_opponent_name`:16330, `_pay`:16338

## 16346-16466  tic-tac-toe

`_ttt_ready`:16349, `_ttt_winner`:16355, `_ttt_bot_move`:16365, `_ttt_tap`:16391, `_ttt_code`:16411, `_ttt_check`:16417, `_ttt_tick`:16440

## 16467-16518  rock paper scissors

`_rps_ready`:16468, `_rps_pick`:16474, `_rps_resolve`:16492, `_rps_tick`:16516

## 16519-16601  online table messages

`_online_game_send`:16520, `_hub_game_msg`:16526

## 16602-16677  comedy show

`_joke_start`:16603, `_joke_tick`:16615, `_speak`:16641, `_play_rimshot`:16650

## 16678-17578  quick chat and emotes

`_build_chat`:16701, `_chat_toggle_to`:16818, `_chat_log_add`:16826, `_chat_area`:16832, `_chat_near_count`:16850, `_chat_tick`:16859, `_toggle_chat`:16908, `_chat_fit`:16923, `_chat_clean`:16929, `_chat_wrap`:16946, `_chat_send_text`:16968, `_typing`:16991, `_say`:16994, `_do_emote`:17010, `_smoke_hub`:17019, `_chat_shots`:17193, `_cafe_shots`:17218, `_shop_shots`:17266, `_car_shots`:17315, `_outfit_shots`:17346, `_hub_shots`:17394, `_sg_on_terrace`:17529, `_people_only`:17532, `_people_only_keep_cars_out`:17536, `_car_barrier`:17548, `_hub_keep_cars_out`:17562

## 17579-17744  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17588, `_feed_add`:17597, `_feed_render`:17603, `_feed_tick`:17631, `_online_event_send`:17640, `_at_pvp_table`:17647, `_game_name`:17654, `_send_lfp`:17657, `_lfp_msg`:17674, `_accept_invite`:17695

## 17745-17986  v0.18.2: nickname and HUD relayout

`_nick_rude`:17757, `_clean_nick`:17772, `_build_nick_panel`:17784, `_open_nick`:17822, `_random_nick`:17831, `_save_nick`:17837, `_close_nick`:17856, `_refresh_nick_button`:17865, `_relayout_hud`:17869, `_smoke_nick`:17906, `_nick_shots`:17938, `_smoke_sites_reachable`:17956

## 17987-18274  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:18013, `_nearest_civic`:18020, `_check_civic`:18034, `_discover_civic`:18047, `_civ_ranges`:18060, `_civ_has`:18074, `_civ_near_cross`:18080, `_build_civic`:18086, `_civic_token`:18212, `_civic_shots`:18229, `_hub_focus`:18251

## 18275-18384  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18346, `_in_rw_lot`:18349, `_box_batch_rot`:18352, `_multi_collider`:18370

## 18385-18712  circuit geometry

`_cr_point`:18386, `_rw_build_path`:18400, `_rw_dir`:18428, `_rw_bend`:18433, `_ribbon`:18439, `_rw_band`:18459, `_rw_keepout`:18477, `_build_raceway`:18486, `_build_rw_parking`:18520, `_build_rw_pits`:18565, `_build_rw_track`:18602, `_build_rw_trackside`:18643

## 18713-18810  race car rental

`_model_key`:18714, `_race_car_start`:18717, `_tint_ghost`:18755, `_race_car_end`:18768, `_race_keep_cars_out`:18793

## 18811-18825  speed effects

`_eff_max`:18812, `_eff_accel`:18823

## 18826-18876  track helpers

`_rw_seg_progress`:18827, `_rw_track_dist`:18847, `_rw_point_dist`:18858, `_rw_player_progress`:18865, `_rw_target`:18871

## 18877-19113  events

`_rec_stop`:18878, `_rw_place`:18894, `_rw_grid_pos`:18901, `_rw_start`:18906, `_rw_spawn_ai`:18938, `_rw_ai_place`:18962, `_rw_tick`:18973, `_rw_ai_tick`:19026, `_rw_lap_done`:19068, `_rw_finish`:19080, `_rw_fmt`:19111

## 19114-19166  boosters and spikes

`_rw_buy`:19115, `_rw_use_boost`:19133, `_rw_use_spike`:19141, `_rw_drop_spike_at`:19152

## 19167-19224  online races

`_race_msg`:19168, `_join_race`:19190

## 19225-19580  raceway panel, HUD, board

`_build_raceway_ui`:19226, `_rw_layout`:19286, `_rw_open`:19293, `_rw_close`:19299, `_rw_refresh_panel`:19303, `_rw_refresh_board`:19316, `_rw_hud`:19328, `_peer_car_model`:19352, `_smoke_raceway`:19362, `_race_shots`:19543

## 19581-19788  v0.22.0: Call Car

`_call_block_reason`:19587, `_call_spot`:19604, `_call_car`:19635, `_play_horn`:19659, `_smoke_follow_call`:19683, `_follow_shots`:19756

## 19789-20262  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19820, `_walk_speed`:19830, `_place_portal_button`:19836, `_portal_pressed`:19843, `_build_travel`:19851, `_toggle_run`:19956, `_refresh_run`:19960, `_hud_v23_tick`:19968, `_travel_block_reason`:20000, `_travel_open`:20020, `_open_travel`:20026, `_open_worlds`:20032, `_open_case`:20038, `_case_step`:20050, `_case_refresh`:20054, `_case_submit`:20058, `_close_case`:20067, `_sky_go`:20071, `_close_worlds`:20081, `_refresh_worlds`:20085, `_world_go`:20091, `_close_travel`:20098, `_refresh_travel`:20102, `_travel_to`:20110, `_smoke_travel`:20137, `_v23_shots`:20175

## 20263-20336  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20270, `_qr_button`:20285, `_qr_layout`:20324, `_smoke_qr`:20330

## 20337-20773  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20357, `_open_crate`:20373, `_build_crate_ui`:20390, `_crate_pick`:20477, `_crate_reveal`:20500, `_crate_draw_car`:20527, `_crate_confetti`:20546, `_crate_sound`:20571, `_crate_drive`:20597, `_feed_add_system`:20627, `_smoke_crate`:20630, `_crate_shots`:20678

## 20774-21738  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20815, `_quick_today`:20820, `_quick_is_done`:20823, `_quick_left`:20826, `_quick_next`:20833, `_quick_fix_target`:20846, `_quick_daily_check`:20860, `_quick_complete`:20874, `_quick_side`:20908, `_build_quick_props`:20926, `_mall_shots`:21078, `_range_shots`:21238, `_cafein_shots`:21374, `_comeback_shots`:21472, `_daily_shots`:21551, `_quick_props_refresh`:21593, `_quick_fx`:21597, `_play_coin`:21613, `_smoke_quick`:21630

## 21739-21889  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21748, `_quest_nearby`:21803, `_open_quests`:21810, `_close_quests`:21817, `_refresh_quests`:21821, `_quest_pick`:21847, `_quest_mode`:21861, `_smoke_quests`:21864

## 21890-21924  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21894, `_my_tag_tick`:21897

## 21925-22239  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21942, `_fc_torus`:21952, `_fc_pearl`:21960, `_fc_chrome`:21970, `_fc_glass`:21979, `_fc_glow`:21989, `_fc_ghost`:21998, `_fc_holo`:22010, `_fc_mesh`:22020, `_fc_sphere`:22040, `_fc_capsule`:22048, `_fc_cone`:22056, `_build_food_court`:22065, `_food_court_tick`:22219

## 22240-22561  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:22269, `_cm_bench`:22285, `_build_commons`:22298, `_commons_tick`:22520

## 22562-22876  v0.36: the daily puzzle

`_pz_today`:22585, `_pz_new`:22588, `_pz_neighbours`:22633, `_pz_flip`:22643, `_pz_done`:22648, `_pz_tap`:22656, `_pz_win`:22672, `_pz_reset`:22693, `_puzzle_near`:22697, `_open_puzzle`:22702, `_close_puzzle`:22710, `_pz_refresh_sign`:22714, `_build_puzzle_panel`:22722, `_pz_draw`:22753, `_smoke_chat`:22794, `_smoke_feet`:22832, `_smoke_commons`:22853

## 22877-23065  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22939, `_bio_theta`:22943, `_bio_sec_n`:22948, `_bio_sec_of`:22951, `_bio_pt`:22954, `_bio_lp`:22959, `_bio_la`:22963, `_bio_dir`:22967, `_bio_hex_r`:22970, `_bio_apo`:22975, `_bio_open_angles`:22981, `_bio_si`:22991, `_bm`:22997, `_bsph`:23002, `_blow`:23005, `_bcone`:23016, `_bbox`:23019, `_bp`:23022, `_bq`:23027, `_bio_glass_mat`:23031, `_bio_water_mat`:23044, `_bio_mat`:23056

## 23066-23438  building blocks

`_bio_inst`:23067, `_bio_add`:23073, `_bio_model`:23076, `_bio_nature_mesh`:23082, `_bio_flush`:23116, `_bio_bar`:23151, `_bio_slab`:23164, `_bio_body`:23179, `_bio_cyl_col`:23192, `_bio_hexmesh`:23205, `_bio_hexslab`:23217, `_bio_hexpt`:23223, `_bio_gridshell`:23230, `_bio_rail`:23337, `_bio_rail_arc`:23342, `_bio_disc_deck`:23354, `_bio_ring_deck`:23360, `_bio_helix`:23371, `_bio_pillar`:23391, `_bio_cafe`:23397, `_bio_fence_line`:23411, `_bio_fence_seg`:23416, `_bio_pen`:23426

## 23439-23940  building

`_build_biosphere`:23440, `_build_biosphere_legacy`:23444, `_bio_text`:23606, `_bio_plaque`:23624, `_bio_ticket_hall`:23638, `_on_foot_collision_guard`:23694, `_bio_inside`:23704, `_bio_pass_ok`:23707, `_ticket_near`:23711, `_bio_buy_pass`:23716, `_bio_gates_update`:23732, `_bio_gate_tick`:23758, `_bio_tunnel`:23770, `_bio_grounds`:23823, `_bio_dome`:23869, `_bio_deck_mats`:23937

## 23941-24096  garden planting

`_bio_free`:23942, `_bio_spot`:23959, `_bio_garden`:23967, `_bio_pine`:24008, `_bio_tree`:24011, `_bio_big_tree`:24021, `_bio_rock`:24026, `_bio_pond`:24029, `_bio_particles`:24033, `_bio_mist`:24061, `_bio_mini_dome`:24090

## 24097-24504  the four layouts

`_bio_winter`:24098, `_bio_spring`:24190, `_bio_summer`:24315, `_bio_autumn`:24399

## 24505-24775  animals

`_bio_spawn`:24506, `_bio_load_animal`:24578, `_bio_make_quad`:24599, `_bio_load_bird`:24676, `_bio_make_penguin`:24696, `_bio_make_bird`:24718, `_bio_make_flamingo`:24742, `_bio_make_butterfly`:24763

## 24776-24927  animation, spotting and rewards

`_bio_stuck_check`:24781, `_biosphere_tick`:24799, `_bio_animate`:24828, `_bio_spot_check`:24908, `_bio_spotted`:24920, `_smoke_biosphere`:24924

## 24928-25452  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:25015, `_wear_piece`:25018, `_wear_mat`:25041, `_person_index`:25057, `_dress`:25080, `_smoke_style`:25193, `_style_shots`:25344, `_npc_look`:25416

## 25453-25606  your look: apply, save, share

`_look_clean`:25457, `_look_pack`:25472, `_owns`:25478, `_apply_look`:25483, `_relic_model`:25494, `_fc_mesh_mat`:25559, `_relic_refresh`:25562, `_relic_tick`:25576, `_peer_style`:25587

## 25607-26034  stores and the wardrobe

`_style_today`:25626, `_style_items`:25629, `_style_cat`:25637, `_style_price`:25640, `_style_deal`:25654, `_style_price_base`:25667, `_relic_stock`:25674, `_build_style_panel`:25686, `_open_store`:25726, `_open_wardrobe`:25745, `_style_close`:25748, `_style_finish`:25752, `_sync_old_avatar`:25767, `_style_tabs_for`:25774, `_refresh_style`:25779, `_style_body_rows`:25930, `_style_set_tab`:25947, `_style_step`:25951, `_style_color`:25956, `_style_pick`:25961, `_style_buy`:25996, `_ach_relics_check`:26018, `_style_face_camera`:26023

## 26035-26502  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:26071, `_ga_text`:26077, `_ga_box`:26094, `_build_galleria`:26110, `_ga_inner_tick`:26251, `_ga_shell`:26267, `_ga_inside`:26317, `_bio_cyl_col_on`:26320, `_ga_models`:26332, `_ga_lbox`:26347, `_ga_ltext`:26361, `_ga_store`:26368, `_bio_cafe_on`:26470, `_ga_mannequins`:26478

## 26503-26654  featured outfits and the Sky Run

`_ga_featured_look`:26516, `_build_ga_fun`:26537, `_ga_fun_tick`:26582, `_sky_finish`:26609, `_extra_near`:26628, `_extra_open`:26637, `_store_near`:26646

## 26655-26751  v0.41: THE SKY GARDEN

`_sg_now`:26709, `_sg_progress`:26712, `_sg_time`:26718, `_sg_stock`:26725, `_sg_mut_roll`:26740

## 26752-26889  building

`_sg_box`:26753, `_sg_text`:26759, `_build_sky_garden`:26773, `_sg_seed_spot`:26884, `_sg_codex_spot`:26887

## 26890-27070  plants

`_sg_plant_model`:26891, `_sg_refresh_all`:26996, `_sg_refresh`:27000, `_sky_garden_tick`:27036, `_sg_ready_count`:27055, `_sg_boot_note`:27062

## 27071-27190  interacting

`_sg_near`:27072, `_sg_button_text`:27095, `_sg_value`:27108, `_sg_interact`:27112, `_sg_buy`:27128, `_sg_plant`:27150, `_sg_harvest`:27161

## 27191-27434  the garden screen

`_build_sg_panel`:27192, `_sg_open`:27227, `_sg_close`:27236, `_sg_row`:27240, `_sg_refresh_panel`:27255, `_sg_pick_buy`:27300, `_sg_pick_plant`:27304, `_smoke_car_barriers`:27310, `_smoke_sky_garden`:27351

## 27435-27473  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:27466, `_pass_day`:27469

## 27474-27505  album

`_album_pages`:27475, `_album_claim`:27490

## 27506-27557  season

`_season_index`:27507, `_season_tick`:27510, `_season_xp`:27519, `_season_tier`:27522, `_season_reward`:27525, `_season_claim`:27539

## 27558-27565  Harbor Night

`_harbor_night`:27559

## 27566-27597  check-in calendar

`_cal_tick`:27567

## 27598-27774  the panel

`_build_hp_panel`:27599, `_open_pass`:27634, `_hp_open`:27637, `_hp_close`:27644, `_hp_row`:27648, `_hp_bar`:27663, `_hp_refresh`:27667, `_smoke_pass`:27712

## 27775-28013  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27779, `_cash_pill_tick`:27787, `_build_lb`:27825, `_open_lb`:27871, `_close_lb`:27879, `_lb_pick`:27883, `_lb_headers`:27888, `_lb_url`:27892, `_lb_me`:27895, `_lb_level`:27900, `_lb_test_run`:27910, `_lb_tick`:27917, `_lb_upload`:27925, `_lb_fetch`:27935, `_lb_got`:27943, `_lb_value`:27956, `_lb_refresh_ui`:27967

## 28014-28642  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:28039, `_market_near`:28118, `_build_gear`:28128, `_gear_piece`:28136, `_pet_m`:28181, `_pet_eyes`:28195, `_build_pet`:28202, `_pet_gild`:28347, `_pet_tint`:28371, `_pet_nose`:28392, `_pet_anim`:28395, `_market_apply`:28406, `_market_tick`:28430, `_build_market_panel`:28455, `_open_market`:28481, `_close_market`:28488, `_refresh_market`:28492, `_market_pick`:28552, `_toggle_board`:28596, `_board_tick`:28606

## 28643-28887  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28675, `_ds_label`:28694, `_build_display`:28708, `_ds_got`:28788, `_ds_sorted`:28797, `_ds_render_board`:28811, `_ds_render_news`:28837, `_display_tick`:28858

## 28888-29066  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28905, `_toggle_streamer`:28992, `_streamer_badge_tap`:29008, `_streamer_tick`:29012

## 29067-29103  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:29073, `_car_back`:29080, `_car_park_tick`:29087

## 29104-29200  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:29108, `_bus_eta`:29162, `_bus_displays_tick`:29178

## 29201-29492  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:29219, `_treasure_pick`:29222, `_treasure_spot`:29231, `_treasure_district`:29235, `_treasure_clue`:29247, `_treasure_prop`:29260, `_tp_part`:29263, `_tp_sphere`:29273, `_tp_cyl`:29281, `_treasure_prop_side`:29290, `_build_treasure_props`:29302, `_build_treasure`:29346, `_treasure_dir_char`:29415, `_treasure_tick`:29424, `_treasure_claim`:29478

## 29493-29593  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:29494, `_halo_mat`:29526, `_smoke_treasure`:29551

## 29594-29917  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29615, `_fm_send`:29618, `_fm_area`:29624, `_fm_glow_mesh`:29640, `_fm_block_reason`:29658, `_fm_start`:29670, `_fm_announce`:29698, `_fm_finish`:29701, `_fm_msg`:29719, `_fm_check_paid`:29770, `_fm_tick`:29788, `_smoke_findme`:29844

## 29918-30028  v0.24.2: road map (for moving people off the road)

`_floor_note`:29924, `_floor_disc`:29938, `_floor_top`:29947, `_ground_at`:29965, `_note_road`:29983, `_on_road`:29990, `_ped_curb`:30000, `_curb_spot`:30010

## 30029-30324  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:30051, `_ex_grid`:30059, `_ex_lamps`:30094, `_ex_umbrella`:30117, `_ex_yards`:30124, `_build_expansion`:30139, `_expand_shots`:30302

## 30325-30519  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:30366, `_v27_near_cross`:30458, `_v27_near_any_road`:30465, `_v27_in_district`:30471, `_sea_tick`:30485, `_sea_tow`:30504

## 30520-31187  Harbor Loop sky train

`_sky_build_path`:30571, `_sky_pos`:30612, `_sky_dir`:30626, `_sky_project`:30631, `_sky_trip_time`:30650, `_sky_trip_dist`:30656, `_sky_now`:30667, `_sky_state`:30670, `_sky_time_at_station`:30685, `_sky_next_arrival`:30692, `_build_skytrain`:30705, `_sky_make_car`:30857, `_sky_skin`:30894, `_sky_place_trains`:30914, `_sky_build_station`:30933, `_sky_near`:30998, `_sky_fmt`:31007, `_sky_enter`:31011, `_sky_leave_platform`:31029, `_sky_board`:31039, `_sky_alight`:31053, `_sky_action`:31067, `_sky_tick`:31084, `_sky_camera`:31124, `_tour_today`:31140, `_tour_stamp`:31143, `_sky_hud`:31166

## 31188-31571  Day and night

`_toggle_weather`:31271, `_refresh_weather_button`:31277, `_game_hour`:31283, `_day_key`:31295, `_night_setup`:31310, `_night_scan_mesh`:31400, `_daynight_tick`:31425, `_daynight_apply`:31435, `_daynight_lights`:31556, `_cycle_day_mode`:31561, `_refresh_time_button`:31568

## 31572-32209  v0.27 smoke test and screenshots

`_smoke_v27`:31573, `_city_shots`:31778

## 32210-32626  v0.27: Harbor International Airport (north of the city)

`_build_airport`:32244, `_ap_plane`:32420, `_ap_truck`:32440, `_ap_baggage_train`:32481, `_ap_loop_pos`:32494, `_ap_loop_len`:32510, `_ap_flight_at`:32516, `_ap_tick`:32540, `_airport_ped_plan`:32563, `_smoke_airport`:32583

## 32627-33140  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32641, `_nav_spot`:32648, `_nav_idx`:32652, `_nav_pos`:32659, `_nav_blocked`:32663, `_nav_nearest_free`:32673, `_nav_bfs`:32701, `_nav_build`:32745, `_stroller`:32816, `_stroll_place`:32832, `_stroll_next`:32853, `_nav_clear_line`:32887, `_stroll_aim`:32898, `_strollers_tick`:32930, `_smoke_strollers`:33025

## 33141-33301  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:33176, `_dir_fmt`:33179, `_signpost_spot`:33182, `_build_signposts`:33199

## 33302-33398  the Directions panel and chip

`_build_dir_panel`:33303, `_open_dir`:33345, `_dir_close`:33354, `_dir_pick`:33358, `_dir_stop`:33363, `_dir_stop_and_close`:33368, `_dir_tick`:33372

## 33399-33940  v0.44: Grand Central

`_gc_mesh`:33428, `_gc_mat`:33461, `_gc_glass`:33470, `_gb`:33480, `_gb_solid`:33486, `_gb_flush`:33490, `_gc_tree`:33520, `_gc_text`:33525, `_gc_planter`:33540, `_gc_kiosk`:33546, `_goods_color`:33576, `_goods_mat`:33579, `_kiosk_goods`:33583, `_build_grand_central`:33661, `_build_gc_towers`:33829, `_gc_tick`:33924

## 33941-34232  v0.44: filling the empty land

`_loft`:33958, `_fill_clear`:34000, `_build_fill`:34010, `_hg_in_lake`:34058, `_hg_path`:34062, `_floor_note_rot`:34070, `_build_gardens`:34078, `_build_fan_plaza`:34188

## 34233-34267  v0.45: hover car underglow

`_car_underglow`:34236

## 34268-34432  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:34269

## 34433-34464  v0.47: street stalls downtown

`_build_street_stalls`:34437, `_cull_people_in`:34457

## 34465-34563  v0.48: places that open as you level up

`_place_lock_of`:34478, `_place_root`:34484, `_place_unlocked`:34487, `_build_place_signs`:34495, `_places_refresh`:34540, `_places_tick`:34557

## 34564-34608  v0.50: city careers

`_career_rank_name`:34589, `_career_mult`:34592, `_career_block_reason`:34597, `_career_start`:34600, `_career_end`:34605

## 34609-34659  v0.52: careers as clear job loops

`_cid`:34636, `_career_target`:34650, `_career_tick`:34657

## 34660-34667  taxi

`_taxi_meter`:34661

## 34668-34671  paramedic

(no functions)

## 34672-34676  police

`_career_chase_over`:34674

## 34677-34682  firefighter

`_fire_aimed`:34678

## 34683-34692  the step bar

`_career_bar_text`:34686, `_career_hud`:34690

## 34693-34719  cut scenes

`_cs_skip`:34711

## 34720-34724  siren

(no functions)

## 34725-34736  the Careers panel

`_build_career_panel`:34726, `_open_careers`:34729, `_career_close`:34733

## 34737-35160  v0.50: homes

`_home_door_spots`:34777, `_build_homes`:34792, `_home_labels`:34821, `_home_door_near`:34830, `_home_origin`:34839, `_home_slot_near`:34842, `_home_exit_near`:34853, `_home_btn`:34860, `_home_interact`:34873, `_home_buy`:34892, `_home_default_layout`:34906, `_home_enter`:34914, `_home_leave`:34934, `_hm`:34942, `_home_build_room`:34961, `_home_refresh_room`:35070, `_furni_build`:35084

## 35161-35496  decorating

`_build_home_panels`:35162, `_open_homes`:35207, `_home_row_go`:35217, `_home_panel_close`:35237, `_deco_open`:35241, `_deco_pick`:35264, `_smoke_careers_homes`:35287

## 35497-35631  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:35501, `_home_slots`:35509, `_home_ring`:35536, `_furni_cat`:35542, `_home_fix_layout`:35548, `_home_build_layout`:35576

## 35632-36065  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35695, `_ch_homes`:35701, `_ch_step_text`:35708, `_ch_step_done`:35719, `_ch_target`:35733, `_ch_finish_chapter`:35742, `_chapters_tick`:35764, `_hud_top_stack`:35804, `_build_chapters_ui`:35834, `_chapters_restart_ask`:35876, `_chapters_restart`:35879, `_chapters_text`:35889, `_open_chapters`:35909, `_chapters_close`:35916, `_smoke_chapters`:35920, `_step_sound`:36041

## 36066-36104  v0.51.1: join and leave messages

`_announce_join`:36073, `_announce_already_here`:36092, `_announce_leave`:36100

## 36105-36369  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:36121, `_shot_tick`:36127, `_draw_shot_icon`:36159, `_shot_enter`:36168, `_shot_exit`:36182, `_shot_release_controls`:36194, `_shot_stick_zone`:36201, `_shot_input`:36204, `_smoke_photo`:36276

## 36370-36668  v0.51.3: stream joiners

`_viewer_count`:36390, `_stream_join_check`:36396, `_stream_join_start`:36403, `_sj_streamer`:36420, `_stream_join_tick`:36429, `_stream_join_land`:36453, `_sj_welcome`:36469, `_smoke_stream_join`:36503, `_career_shot`:36586

## 36669-36785  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36673, `_st_restore`:36711, `_smoke_streamer_clean`:36732, `_world_bio_passport`:36783

