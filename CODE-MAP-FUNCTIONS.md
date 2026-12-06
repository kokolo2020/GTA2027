# CODE MAP: functions per section (generated)

Every function in game/main.gd under its section, with line numbers. See CODE-MAP.md for the overview.

## 1-709  Core (unlabelled)

`_symbol_font`:315, `_ready`:327, `_surf_texture`:652, `_surface_material`:674

## 710-782  v0.34.6: futuristic towers for the old city

`_future_tower`:714

## 783-861  v0.34.4: "100 years from now" skins for walls, roofs and pavements

`_skin_textures`:790, `_skin_common`:825, `_future_wall`:833, `_future_roof`:847, `_future_pave`:855

## 862-922  v0.34.4: futuristic road surface

`_road_textures`:869, `_future_road`:903

## 923-2131  v0.30: real-looking materials (CC0 photo textures from Poly Haven, see credits.txt)

`_real_foliage`:942, `_real_tex`:983, `_real_setup`:991, `_real_kind`:1012, `_realify`:1018, `_real_glass`:1055, `_make_window_textures`:1075, `_material`:1108, `_box`:1133, `_sign`:1155, `_build_world`:1167, `_future_kiosk`:1278, `_build_collectibles`:1304, `_auto_collect_tick`:1337, `_find_count`:1358, `_nearest_find`:1365, `_destination`:1379, `_toggle_activity`:1415, `_collect_find`:1444, `_owned_count`:1459, `_ridge_open`:1466, `_ridge_count`:1470, `_nearest_ridge`:1477, `_apply_car`:1491, `_tune_level`:1521, `_tune_cost`:1524, `_car_stats`:1530, `_buy_tune`:1537, `_open_tune`:1558, `_back_to_garage`:1564, `_refresh_tune`:1568, `_bay_open`:1579, `_area_open`:1582, `_bay_count`:1585, `_nearest_bay`:1592, `_build_bay`:1606, `_check_bay`:1659, `_discover_bay`:1672, `_north_count`:1685, `_north_open`:1692, `_nearest_north`:1695, `_check_north`:1709, `_discover_north`:1722, `_prop`:1735, `_collider`:1749, `_first_mesh`:1759, `_scatter`:1768, `_prop_stretch`:1802, `_north_token`:1811, `_nm_roads`:1838, `_prop_big`:1853, `_nm_near_cross`:1869, `_build_north`:1876, `_build_nm_blocks`:1993, `_build_north_landscape`:2078, `_nm_free`:2105, `_build_landscape`:2115

## 2132-2634  Online (v0.9.0): Supabase Realtime broadcast, other players shown as ghost cars.

`_online_load_config`:2133, `_online_toggle`:2147, `_online_autostart`:2173, `_online_connect`:2192, `_online_stop`:2199, `_online_next_ref`:2210, `_online_send`:2214, `_online_join_frame`:2218, `_online_pos_frame`:2221, `_online_tick`:2230, `_online_handle`:2271, `_online_clean_name`:2335, `_online_peer_update`:2344, `_online_make_peer`:2414, `_peer_look`:2455, `_online_tint`:2512, `_paint_mat`:2528, `_online_update_peers`:2540, `_online_clear_peers`:2620, `_online_refresh_button`:2625

## 2635-2807  v0.13.0: Marina Heights (Level 5 district: showroom, style shop, paint shop)

`_marina_open`:2715, `_marina_count`:2718, `_nearest_marina`:2725, `_check_marina`:2739, `_discover_marina`:2752, `_shop_available`:2765, `_nearest_shop`:2768, `_premium_cars`:2776, `_glass`:2783, `_shop_building`:2789, `_shop_pad`:2799

## 2808-3327  public bus (Airport Line): Marina Heights - Waterfront - North Highway - Harbor Airfield

`_bus_first`:2809, `_bus_last`:2812, `_build_bus`:2815, `_bus_boxes`:2842, `_bus_skin`:2852, `_bus_side`:2865, `_bus_reset`:2868, `_bus_text`:2877, `_bus_tick`:2882, `_bus_near`:2922, `_bus_board`:2933, `_bus_alight`:2948, `_build_marina`:2962, `_set_hat`:3072, `_build_hat`:3075, `_cyl`:3140, `_hat_part`:3149, `_apply_avatar`:3158, `_shop_count`:3170, `_shop_open`:3180, `_shop_step`:3198, `_shop_close`:3204, `_owned_text`:3217, `_refresh_shop`:3220, `_shop_action`:3273, `_journal_flip`:3324

## 3328-3382  v0.12.0: player level (derived from progress, so old saves convert automatically)

`_level_table`:3339, `_xp`:3342, `_level_for`:3349, `_level`:3357, `_level_text`:3360, `_check_level`:3370

## 3383-3485  v0.11.0: online police vs thief

`_orole_ready`:3384, `_orole_start`:3387, `_orole_end`:3414, `_orole_tick`:3423

## 3486-4434  v0.10.0: chase mode (offline)

`_chase_open`:3487, `_chase_clear`:3492, `_chase_make_unit`:3506, `_chase_spawn_point`:3536, `_chase_start`:3545, `_chase_end`:3581, `_chase_steer`:3600, `_chase_roadblock`:3636, `_chase_heli_build`:3681, `_chase_extras`:3707, `_chase_tick`:3734, `_start_trial`:3798, `_cancel_trial`:3825, `_check_trial`:3830, `_finish_trial`:3847, `_trial_count`:3863, `_open_trials`:3870, `_refresh_trials`:3874, `_update_gate`:3886, `_slab`:3904, `_build_ridge`:3922, `_check_ridge`:3990, `_discover`:4003, `_mission_progress`:4017, `_check_missions`:4079, `_open_garage`:4090, `_open_journal`:4095, `_close_sub`:4100, `_bar`:4103, `_refresh_garage`:4107, `_garage_step`:4132, `_garage_action`:4136, `_refresh_journal`:4156, `_visited_shops`:4189, `_build_panels`:4196, `_build_player`:4356, `_build_car`:4394, `_try_model`:4423

## 4435-5121  v0.14.0: Blender-made people (player, pedestrians, online players on foot)

`_make_person`:4436, `_kshader`:4510, `_ksync`:4516, `_kskin`:4531, `_make_kperson`:4537, `_hat_y`:4601, `_sit_drop`:4604, `_kplay`:4607, `_kpeople_tick`:4617, `_pose_person`:4646, `_pose_limbs`:4663, `_person_lift`:4725, `_snap_crowd_feet`:4738, `_people_life_tick`:4754, `_life_one`:4791, `_cull_person`:4801, `_recolor_car_model`:4809, `_apply_car_model`:4823, `_landmark`:4843, `_label`:4853, `_button`:4860, `_panel`:4872, `_build_hud`:4882

## 5122-5240  v0.29: clean screen (only the QR code and a small minimap; the rest is in the Menu)

`_clean_on`:5128, `_menu_tab`:5134, `_watch_tick`:5157, `_watch_count`:5199, `_online_pill_tap`:5206, `_online_pill_tick`:5212, `online_config_ok`:5238

## 5241-5278  v0.30.1: nothing to collect stands in a road

`_offroad_ok`:5244, `_offroad`:5250, `_ground_near`:5263, `_collectibles_on_road`:5270

## 5279-5418  v0.30.1: quests are offered when you get near them; you choose to take them

`_qt`:5291, `_build_quest_offer`:5295, `_quest_offer_tick`:5325, `_quest_auto_pick`:5375, `_quest_accept`:5390, `_quest_decline`:5404, `_quest_stop`:5410

## 5419-5786  v0.31: a futuristic Bonkers City (neon strips, holograms, flying traffic, glowing streets)

`_neon_mat`:5443, `_holo_material`:5452, `_build_future`:5460, `_build_neon`:5474, `_model_profile`:5543, `_model_body_box`:5566, `_build_holograms`:5580, `_holo_tick`:5630, `_build_sky_traffic`:5647, `_sky_hover_car`:5665, `_sky_drone`:5712, `_sky_traffic_tick`:5756, `_future_lights`:5775

## 5787-6286  v0.32: social. Friends, invites, crews, gifts, high-fives, dance floor, photos

`_uid`:5846, `_crew_col`:5854, `_peer_crewmate`:5857, `_set_ring_color`:5860, `_level_color`:5887, `_tier_color`:5900, `_my_ach_tier`:5903, `_style_ring`:5910, `_social_peer_extras`:5958, `_social_tag`:5972, `_my_tag_extra`:5984, `_soc_send`:5997, `_social_msg`:6012, `_social_accept`:6051, `_social_go`:6072, `_soc_friend`:6091, `_soc_invite`:6098, `_soc_goto`:6103, `_soc_high_five`:6111, `_soc_gift`:6131, `_soc_crew_invite`:6148, `_gift_day_check`:6155, `_crew_create`:6161, `_crew_cycle_color`:6171, `_crew_leave`:6176, `_crew_mate_near`:6184, `_crew_board`:6192, `_build_social`:6211, `_social_online`:6273, `_open_social`:6277, `_close_social`:6283

## 6287-6537  v0.33.5: track a player (the arrow follows them around the city)

`_soc_track`:6290, `_track_pos`:6299, `_social_row_button`:6310, `_refresh_social`:6317, `_on_dance_floor`:6379, `_toggle_dance`:6382, `_build_dance_floor`:6390, `_social_tick`:6416, `_photo`:6488

## 6538-7033  v0.33: Harbor Dome arcade (Connect Four, Reaction Duel, Memory Match) and party quiz

`_robot_table`:6560, `_game_state`:6568, `_build_arcade`:6580, `_c4_empty`:6631, `_c4_drop_row`:6637, `_c4_winner`:6643, `_c4_bot_move`:6664, `_c4_code`:6693, `_c4_ready`:6699, `_c4_tap`:6702, `_c4_check`:6723, `_c4_tick`:6747, `_rx_ready`:6774, `_rx_start`:6777, `_rx_tap`:6791, `_rx_send_time`:6816, `_rx_resolve`:6823, `_rx_tick`:6849, `_mem_start`:6864, `_mem_tap`:6880, `_mem_finish`:6895, `_mem_tick`:6911, `_mem_board_text`:6918, `_build_arcade_panel`:6929, `_refresh_arcade_panel`:6972

## 7034-7327  Party Quiz: everyone in the quiz zone gets the same question at the same time

`_quiz_now`:7097, `_quiz_slot`:7100, `_quiz_question`:7110, `_quiz_bot_score`:7139, `_in_quiz`:7148, `_build_quiz`:7151, `_quiz_answer`:7221, `_quiz_msg`:7234, `_quiz_board`:7242, `_quiz_tick`:7252, `_quiz_refresh`:7294

## 7328-9061  v0.34: achievements (75 of them in four tiers; Gold and Legend are announced to everyone online)

`_stat_add`:7499, `_sites_found`:7502, `_sites_total`:7505, `_bits`:7508, `_ach_value`:7515, `_ach_tick`:7570, `_ach_check`:7595, `_ach_by_id`:7631, `_ach_msg`:7637, `_build_ach`:7650, `_ach_show`:7681, `_open_ach`:7701, `_close_ach`:7707, `_refresh_ach`:7711, `_ach_num`:7742, `_minimap_tap`:7745, `_menu_go`:7752, `_menu_stay`:7757, `_menu_call_car`:7761, `_toggle_clean_hud`:7767, `_go_raid`:7773, `_go_my_world`:7777, `_go_work`:7781, `_toggle_fx`:7785, `_show_profile`:7797, `_refresh_menu_buttons`:7807, `_clean_hud_tick`:7821, `_draw_joystick`:7862, `_input`:7867, `_touch_text_focus`:7970, `_stick_zone`:7994, `_notification`:7998, `_physics_process`:8015, `_follow_camera`:8172, `_follow_walk_camera`:8217, `_interact`:8240, `_refresh_hud`:8402, `_open_panel`:8531, `_layout_panels`:8561, `_toggle_menu`:8588, `_rescue`:8634, `_cash_note`:8668, `_show_cash_log`:8686, `_show_toast`:8703, `_save_progress`:8707, `_load_progress`:8826

## 9062-12256  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:9063, `_radio_voice`:9066, `_radio_make`:9099, `_radio_set`:9170, `_radio_play`:9192, `_radio_next`:9197, `_radio_talk_line`:9201, `_radio_caption`:9222, `_radio_refresh`:9230, `_process`:9243, `_build_peds`:9294, `_update_peds`:9405, `_update_ped`:9424, `_smoke_test`:9478, `_smoke_chase`:10131, `_smoke_orole`:10164, `_smoke_levels`:10193, `_smoke_bus`:10234, `_smoke_chase_extras`:10319, `_smoke_marina`:10347, `_blocked_at`:10449, `_blocker`:10464, `_on_screen`:10477, `_wait_radio`:10482, `_smoke_radio_peds`:10489, `_smoke_typed_chat`:10559, `_smoke_chat_touch`:10578, `_smoke_cafe`:10599, `_smoke_boutique`:10625, `_smoke_models`:10653, `_smoke_garage_ridge`:10677, `_save_shot`:11053, `_sky_shots`:11063, `_pet_shots`:11092, `_tracker_shots`:11127, `_infected_shots`:11161, `_dayrun_shots`:11212, `_barista_shots`:11291, `_jobs_shots`:11326, `_myworld_shots`:11408, `_raid_shots`:11486, `_exotic_shots`:11590, `_legend_shots`:11615, `star_ok_check`:11673, `_boss_shots`:11677, `_paris_shots`:11774, `_people_shots`:12004, `_shots`:12045, `_shot_car`:12239, `_capture_preview`:12249

## 12257-12905  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:12324, `_downtown_count`:12327, `_nearest_downtown`:12334, `_check_downtown`:12348, `_discover_downtown`:12361, `_box_batch`:12375, `_model_batch`:12395, `_cut_ranges`:12449, `_dt_ranges`:12461, `_dt_has`:12468, `_dt_near_cross`:12474, `_place`:12480, `_signal_pole`:12491, `_cyl_batch`:12510, `_city_signals`:12534, `_ensure_light_mats`:12585, `_city_lamps`:12595, `_build_downtown`:12639, `_dt_block`:12839, `_downtown_token`:12845, `_build_park`:12862, `_build_plaza`:12891

## 12906-13009  old city and Bay details

`_build_city_detail`:12907

## 13010-13419  traffic

`_build_traffic`:13011, `_path_sample`:13106, `_light_look`:13120, `_light_green`:13128, `_traffic_place`:13132, `_traffic_blocked_by`:13144, `_traffic_tick`:13156, `_smoke_downtown`:13262, `_skyline_shot`:13374, `_skyline_shots`:13382

## 13420-13788  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13466, `_web_scale`:13529, `_web_fps_tick`:13539, `_world_to_uv`:13564, `_map_angle`:13567, `_build_minimap`:13575, `_open_map`:13648, `_close_map`:13659, `_mini_point`:13666, `_site_markers`:13670, `_draw_arrow`:13702, `_draw_minimap`:13709, `_draw_full_map`:13756, `_minimap_tick`:13781

## 13789-14069  camera views

`_build_view_controls`:13790, `_sky_grade`:13832, `_cycle_view`:13847, `_apply_view`:13857, `_hide_labels`:13901, `_unfade`:13907, `_bake_map`:13913, `_shot_stats`:13963, `_view_shots`:13966, `_smoke_views`:14007

## 14070-14317  v0.17.0: level-up celebration

`_build_level_fx`:14081, `_draw_level_rays`:14118, `_level_fx_tick`:14128, `_level_sound`:14133, `_fx_material`:14175, `_level_up_fx`:14183, `_smoke_level_fx`:14284, `_levelup_shots`:14293

## 14318-14439  v0.18.0: walk-in stadium

`_collider_yaw`:14323, `_build_stadium_walls`:14334, `_look`:14362, `_smoke_stadium_eye`:14371, `_stadium_shots`:14409

## 14440-14618  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14464, `_arrow_mesh`:14476, `_build_guidance`:14499, `_guide_target`:14524, `_guidance_tick`:14570, `_draw_hud_arrow`:14596

## 14619-14804  checkpoints

`_build_checkpoints`:14620, `_refresh_checkpoints`:14665, `_check_checkpoints`:14671, `_activate_checkpoint`:14681, `_checkpoint_spawn`:14702, `_spawn_at_checkpoint`:14707, `_draw_checkpoint_icon`:14723, `_smoke_guidance_checkpoints`:14729, `_guide_shots`:14779

## 14805-15083  v0.18.0: Harbor Dome social hub

`_hub_seat`:14863, `_build_hub`:14867

## 15084-15134  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:15085, `_xm_mesh`:15094, `_xm_tree`:15102

## 15135-15458  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:15138, `_gt_surface`:15153, `_xm_grand_tree`:15163, `_lux_mat`:15278, `_lux_part`:15294, `_lux_box`:15297, `_lux_cyl`:15302, `_lux_ball`:15310, `_lux_new`:15318, `_lux_commit`:15323, `_lux_sofa_mesh`:15327, `_lux_chair_mesh`:15357, `_lux_table_mesh`:15377, `_lux_pouf_mesh`:15392, `_lux_batch`:15407, `_hub_christmas`:15423

## 15459-15614  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15460

## 15615-15863  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15618, `_vx_cyl`:15625, `_vx_ball`:15633, `_vx_ring`:15641, `_hub_polish`:15649, `_hub_gate`:15672, `_hub_vip`:15734, `_hub_glass`:15847

## 15864-16078  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15865, `_build_hub_bots`:15890, `_seat_of`:15921, `_bubble`:15931, `_emote`:15987, `_hub_people_tick`:16001

## 16079-16197  seats

`_seat_taken`:16080, `_nearest_seat`:16088, `_seat_label`:16100, `_sit`:16116, `_stand_up`:16160, `_seated_tick`:16179

## 16198-16354  game panel

`_build_game_panel`:16199, `_open_game_panel`:16254, `_refresh_game_panel`:16273, `_play_robot`:16318, `_peer_at`:16332, `_opponent_name`:16339, `_pay`:16347

## 16355-16475  tic-tac-toe

`_ttt_ready`:16358, `_ttt_winner`:16364, `_ttt_bot_move`:16374, `_ttt_tap`:16400, `_ttt_code`:16420, `_ttt_check`:16426, `_ttt_tick`:16449

## 16476-16527  rock paper scissors

`_rps_ready`:16477, `_rps_pick`:16483, `_rps_resolve`:16501, `_rps_tick`:16525

## 16528-16610  online table messages

`_online_game_send`:16529, `_hub_game_msg`:16535

## 16611-16686  comedy show

`_joke_start`:16612, `_joke_tick`:16624, `_speak`:16650, `_play_rimshot`:16659

## 16687-17587  quick chat and emotes

`_build_chat`:16710, `_chat_toggle_to`:16827, `_chat_log_add`:16835, `_chat_area`:16841, `_chat_near_count`:16859, `_chat_tick`:16868, `_toggle_chat`:16917, `_chat_fit`:16932, `_chat_clean`:16938, `_chat_wrap`:16955, `_chat_send_text`:16977, `_typing`:17000, `_say`:17003, `_do_emote`:17019, `_smoke_hub`:17028, `_chat_shots`:17202, `_cafe_shots`:17227, `_shop_shots`:17275, `_car_shots`:17324, `_outfit_shots`:17355, `_hub_shots`:17403, `_sg_on_terrace`:17538, `_people_only`:17541, `_people_only_keep_cars_out`:17545, `_car_barrier`:17557, `_hub_keep_cars_out`:17571

## 17588-17753  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17597, `_feed_add`:17606, `_feed_render`:17612, `_feed_tick`:17640, `_online_event_send`:17649, `_at_pvp_table`:17656, `_game_name`:17663, `_send_lfp`:17666, `_lfp_msg`:17683, `_accept_invite`:17704

## 17754-17995  v0.18.2: nickname and HUD relayout

`_nick_rude`:17766, `_clean_nick`:17781, `_build_nick_panel`:17793, `_open_nick`:17831, `_random_nick`:17840, `_save_nick`:17846, `_close_nick`:17865, `_refresh_nick_button`:17874, `_relayout_hud`:17878, `_smoke_nick`:17915, `_nick_shots`:17947, `_smoke_sites_reachable`:17965

## 17996-18283  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:18022, `_nearest_civic`:18029, `_check_civic`:18043, `_discover_civic`:18056, `_civ_ranges`:18069, `_civ_has`:18083, `_civ_near_cross`:18089, `_build_civic`:18095, `_civic_token`:18221, `_civic_shots`:18238, `_hub_focus`:18260

## 18284-18393  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:18355, `_in_rw_lot`:18358, `_box_batch_rot`:18361, `_multi_collider`:18379

## 18394-18721  circuit geometry

`_cr_point`:18395, `_rw_build_path`:18409, `_rw_dir`:18437, `_rw_bend`:18442, `_ribbon`:18448, `_rw_band`:18468, `_rw_keepout`:18486, `_build_raceway`:18495, `_build_rw_parking`:18529, `_build_rw_pits`:18574, `_build_rw_track`:18611, `_build_rw_trackside`:18652

## 18722-18819  race car rental

`_model_key`:18723, `_race_car_start`:18726, `_tint_ghost`:18764, `_race_car_end`:18777, `_race_keep_cars_out`:18802

## 18820-18834  speed effects

`_eff_max`:18821, `_eff_accel`:18832

## 18835-18885  track helpers

`_rw_seg_progress`:18836, `_rw_track_dist`:18856, `_rw_point_dist`:18867, `_rw_player_progress`:18874, `_rw_target`:18880

## 18886-19122  events

`_rec_stop`:18887, `_rw_place`:18903, `_rw_grid_pos`:18910, `_rw_start`:18915, `_rw_spawn_ai`:18947, `_rw_ai_place`:18971, `_rw_tick`:18982, `_rw_ai_tick`:19035, `_rw_lap_done`:19077, `_rw_finish`:19089, `_rw_fmt`:19120

## 19123-19175  boosters and spikes

`_rw_buy`:19124, `_rw_use_boost`:19142, `_rw_use_spike`:19150, `_rw_drop_spike_at`:19161

## 19176-19233  online races

`_race_msg`:19177, `_join_race`:19199

## 19234-19589  raceway panel, HUD, board

`_build_raceway_ui`:19235, `_rw_layout`:19295, `_rw_open`:19302, `_rw_close`:19308, `_rw_refresh_panel`:19312, `_rw_refresh_board`:19325, `_rw_hud`:19337, `_peer_car_model`:19361, `_smoke_raceway`:19371, `_race_shots`:19552

## 19590-19797  v0.22.0: Call Car

`_call_block_reason`:19596, `_call_spot`:19613, `_call_car`:19644, `_play_horn`:19668, `_smoke_follow_call`:19692, `_follow_shots`:19765

## 19798-20271  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19829, `_walk_speed`:19839, `_place_portal_button`:19845, `_portal_pressed`:19852, `_build_travel`:19860, `_toggle_run`:19965, `_refresh_run`:19969, `_hud_v23_tick`:19977, `_travel_block_reason`:20009, `_travel_open`:20029, `_open_travel`:20035, `_open_worlds`:20041, `_open_case`:20047, `_case_step`:20059, `_case_refresh`:20063, `_case_submit`:20067, `_close_case`:20076, `_sky_go`:20080, `_close_worlds`:20090, `_refresh_worlds`:20094, `_world_go`:20100, `_close_travel`:20107, `_refresh_travel`:20111, `_travel_to`:20119, `_smoke_travel`:20146, `_v23_shots`:20184

## 20272-20345  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:20279, `_qr_button`:20294, `_qr_layout`:20333, `_smoke_qr`:20339

## 20346-20782  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:20366, `_open_crate`:20382, `_build_crate_ui`:20399, `_crate_pick`:20486, `_crate_reveal`:20509, `_crate_draw_car`:20536, `_crate_confetti`:20555, `_crate_sound`:20580, `_crate_drive`:20606, `_feed_add_system`:20636, `_smoke_crate`:20639, `_crate_shots`:20687

## 20783-21809  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20824, `_quick_today`:20829, `_quick_is_done`:20832, `_quick_left`:20835, `_quick_next`:20842, `_quick_fix_target`:20855, `_quick_daily_check`:20869, `_quick_complete`:20883, `_quick_side`:20917, `_build_quick_props`:20935, `_round_shots`:21087, `_mall_shots`:21149, `_range_shots`:21309, `_cafein_shots`:21445, `_comeback_shots`:21543, `_daily_shots`:21622, `_quick_props_refresh`:21664, `_quick_fx`:21668, `_play_coin`:21684, `_smoke_quick`:21701

## 21810-21960  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:21819, `_quest_nearby`:21874, `_open_quests`:21881, `_close_quests`:21888, `_refresh_quests`:21892, `_quest_pick`:21918, `_quest_mode`:21932, `_smoke_quests`:21935

## 21961-21995  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21965, `_my_tag_tick`:21968

## 21996-22310  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:22013, `_fc_torus`:22023, `_fc_pearl`:22031, `_fc_chrome`:22041, `_fc_glass`:22050, `_fc_glow`:22060, `_fc_ghost`:22069, `_fc_holo`:22081, `_fc_mesh`:22091, `_fc_sphere`:22111, `_fc_capsule`:22119, `_fc_cone`:22127, `_build_food_court`:22136, `_food_court_tick`:22290

## 22311-22632  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:22340, `_cm_bench`:22356, `_build_commons`:22369, `_commons_tick`:22591

## 22633-22947  v0.36: the daily puzzle

`_pz_today`:22656, `_pz_new`:22659, `_pz_neighbours`:22704, `_pz_flip`:22714, `_pz_done`:22719, `_pz_tap`:22727, `_pz_win`:22743, `_pz_reset`:22764, `_puzzle_near`:22768, `_open_puzzle`:22773, `_close_puzzle`:22781, `_pz_refresh_sign`:22785, `_build_puzzle_panel`:22793, `_pz_draw`:22824, `_smoke_chat`:22865, `_smoke_feet`:22903, `_smoke_commons`:22924

## 22948-23136  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:23010, `_bio_theta`:23014, `_bio_sec_n`:23019, `_bio_sec_of`:23022, `_bio_pt`:23025, `_bio_lp`:23030, `_bio_la`:23034, `_bio_dir`:23038, `_bio_hex_r`:23041, `_bio_apo`:23046, `_bio_open_angles`:23052, `_bio_si`:23062, `_bm`:23068, `_bsph`:23073, `_blow`:23076, `_bcone`:23087, `_bbox`:23090, `_bp`:23093, `_bq`:23098, `_bio_glass_mat`:23102, `_bio_water_mat`:23115, `_bio_mat`:23127

## 23137-23509  building blocks

`_bio_inst`:23138, `_bio_add`:23144, `_bio_model`:23147, `_bio_nature_mesh`:23153, `_bio_flush`:23187, `_bio_bar`:23222, `_bio_slab`:23235, `_bio_body`:23250, `_bio_cyl_col`:23263, `_bio_hexmesh`:23276, `_bio_hexslab`:23288, `_bio_hexpt`:23294, `_bio_gridshell`:23301, `_bio_rail`:23408, `_bio_rail_arc`:23413, `_bio_disc_deck`:23425, `_bio_ring_deck`:23431, `_bio_helix`:23442, `_bio_pillar`:23462, `_bio_cafe`:23468, `_bio_fence_line`:23482, `_bio_fence_seg`:23487, `_bio_pen`:23497

## 23510-24011  building

`_build_biosphere`:23511, `_build_biosphere_legacy`:23515, `_bio_text`:23677, `_bio_plaque`:23695, `_bio_ticket_hall`:23709, `_on_foot_collision_guard`:23765, `_bio_inside`:23775, `_bio_pass_ok`:23778, `_ticket_near`:23782, `_bio_buy_pass`:23787, `_bio_gates_update`:23803, `_bio_gate_tick`:23829, `_bio_tunnel`:23841, `_bio_grounds`:23894, `_bio_dome`:23940, `_bio_deck_mats`:24008

## 24012-24167  garden planting

`_bio_free`:24013, `_bio_spot`:24030, `_bio_garden`:24038, `_bio_pine`:24079, `_bio_tree`:24082, `_bio_big_tree`:24092, `_bio_rock`:24097, `_bio_pond`:24100, `_bio_particles`:24104, `_bio_mist`:24132, `_bio_mini_dome`:24161

## 24168-24575  the four layouts

`_bio_winter`:24169, `_bio_spring`:24261, `_bio_summer`:24386, `_bio_autumn`:24470

## 24576-24846  animals

`_bio_spawn`:24577, `_bio_load_animal`:24649, `_bio_make_quad`:24670, `_bio_load_bird`:24747, `_bio_make_penguin`:24767, `_bio_make_bird`:24789, `_bio_make_flamingo`:24813, `_bio_make_butterfly`:24834

## 24847-25000  animation, spotting and rewards

`_bio_stuck_check`:24852, `_biosphere_tick`:24870, `_bio_animate`:24901, `_bio_spot_check`:24981, `_bio_spotted`:24993, `_smoke_biosphere`:24997

## 25001-25525  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:25088, `_wear_piece`:25091, `_wear_mat`:25114, `_person_index`:25130, `_dress`:25153, `_smoke_style`:25266, `_style_shots`:25417, `_npc_look`:25489

## 25526-25679  your look: apply, save, share

`_look_clean`:25530, `_look_pack`:25545, `_owns`:25551, `_apply_look`:25556, `_relic_model`:25567, `_fc_mesh_mat`:25632, `_relic_refresh`:25635, `_relic_tick`:25649, `_peer_style`:25660

## 25680-26107  stores and the wardrobe

`_style_today`:25699, `_style_items`:25702, `_style_cat`:25710, `_style_price`:25713, `_style_deal`:25727, `_style_price_base`:25740, `_relic_stock`:25747, `_build_style_panel`:25759, `_open_store`:25799, `_open_wardrobe`:25818, `_style_close`:25821, `_style_finish`:25825, `_sync_old_avatar`:25840, `_style_tabs_for`:25847, `_refresh_style`:25852, `_style_body_rows`:26003, `_style_set_tab`:26020, `_style_step`:26024, `_style_color`:26029, `_style_pick`:26034, `_style_buy`:26069, `_ach_relics_check`:26091, `_style_face_camera`:26096

## 26108-26575  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:26144, `_ga_text`:26150, `_ga_box`:26167, `_build_galleria`:26183, `_ga_inner_tick`:26324, `_ga_shell`:26340, `_ga_inside`:26390, `_bio_cyl_col_on`:26393, `_ga_models`:26405, `_ga_lbox`:26420, `_ga_ltext`:26434, `_ga_store`:26441, `_bio_cafe_on`:26543, `_ga_mannequins`:26551

## 26576-26727  featured outfits and the Sky Run

`_ga_featured_look`:26589, `_build_ga_fun`:26610, `_ga_fun_tick`:26655, `_sky_finish`:26682, `_extra_near`:26701, `_extra_open`:26710, `_store_near`:26719

## 26728-26824  v0.41: THE SKY GARDEN

`_sg_now`:26782, `_sg_progress`:26785, `_sg_time`:26791, `_sg_stock`:26798, `_sg_mut_roll`:26813

## 26825-26962  building

`_sg_box`:26826, `_sg_text`:26832, `_build_sky_garden`:26846, `_sg_seed_spot`:26957, `_sg_codex_spot`:26960

## 26963-27143  plants

`_sg_plant_model`:26964, `_sg_refresh_all`:27069, `_sg_refresh`:27073, `_sky_garden_tick`:27109, `_sg_ready_count`:27128, `_sg_boot_note`:27135

## 27144-27263  interacting

`_sg_near`:27145, `_sg_button_text`:27168, `_sg_value`:27181, `_sg_interact`:27185, `_sg_buy`:27201, `_sg_plant`:27223, `_sg_harvest`:27234

## 27264-27507  the garden screen

`_build_sg_panel`:27265, `_sg_open`:27300, `_sg_close`:27309, `_sg_row`:27313, `_sg_refresh_panel`:27328, `_sg_pick_buy`:27373, `_sg_pick_plant`:27377, `_smoke_car_barriers`:27383, `_smoke_sky_garden`:27424

## 27508-27546  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:27539, `_pass_day`:27542

## 27547-27578  album

`_album_pages`:27548, `_album_claim`:27563

## 27579-27630  season

`_season_index`:27580, `_season_tick`:27583, `_season_xp`:27592, `_season_tier`:27595, `_season_reward`:27598, `_season_claim`:27612

## 27631-27638  Harbor Night

`_harbor_night`:27632

## 27639-27670  check-in calendar

`_cal_tick`:27640

## 27671-27847  the panel

`_build_hp_panel`:27672, `_open_pass`:27707, `_hp_open`:27710, `_hp_close`:27717, `_hp_row`:27721, `_hp_bar`:27736, `_hp_refresh`:27740, `_smoke_pass`:27785

## 27848-28086  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:27852, `_cash_pill_tick`:27860, `_build_lb`:27898, `_open_lb`:27944, `_close_lb`:27952, `_lb_pick`:27956, `_lb_headers`:27961, `_lb_url`:27965, `_lb_me`:27968, `_lb_level`:27973, `_lb_test_run`:27983, `_lb_tick`:27990, `_lb_upload`:27998, `_lb_fetch`:28008, `_lb_got`:28016, `_lb_value`:28029, `_lb_refresh_ui`:28040

## 28087-28715  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:28112, `_market_near`:28191, `_build_gear`:28201, `_gear_piece`:28209, `_pet_m`:28254, `_pet_eyes`:28268, `_build_pet`:28275, `_pet_gild`:28420, `_pet_tint`:28444, `_pet_nose`:28465, `_pet_anim`:28468, `_market_apply`:28479, `_market_tick`:28503, `_build_market_panel`:28528, `_open_market`:28554, `_close_market`:28561, `_refresh_market`:28565, `_market_pick`:28625, `_toggle_board`:28669, `_board_tick`:28679

## 28716-28960  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:28748, `_ds_label`:28767, `_build_display`:28781, `_ds_got`:28861, `_ds_sorted`:28870, `_ds_render_board`:28884, `_ds_render_news`:28910, `_display_tick`:28931

## 28961-29139  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:28978, `_toggle_streamer`:29065, `_streamer_badge_tap`:29081, `_streamer_tick`:29085

## 29140-29176  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:29146, `_car_back`:29153, `_car_park_tick`:29160

## 29177-29273  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:29181, `_bus_eta`:29235, `_bus_displays_tick`:29251

## 29274-29565  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:29292, `_treasure_pick`:29295, `_treasure_spot`:29304, `_treasure_district`:29308, `_treasure_clue`:29320, `_treasure_prop`:29333, `_tp_part`:29336, `_tp_sphere`:29346, `_tp_cyl`:29354, `_treasure_prop_side`:29363, `_build_treasure_props`:29375, `_build_treasure`:29419, `_treasure_dir_char`:29488, `_treasure_tick`:29497, `_treasure_claim`:29551

## 29566-29666  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:29567, `_halo_mat`:29599, `_smoke_treasure`:29624

## 29667-29990  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:29688, `_fm_send`:29691, `_fm_area`:29697, `_fm_glow_mesh`:29713, `_fm_block_reason`:29731, `_fm_start`:29743, `_fm_announce`:29771, `_fm_finish`:29774, `_fm_msg`:29792, `_fm_check_paid`:29843, `_fm_tick`:29861, `_smoke_findme`:29917

## 29991-30101  v0.24.2: road map (for moving people off the road)

`_floor_note`:29997, `_floor_disc`:30011, `_floor_top`:30020, `_ground_at`:30038, `_note_road`:30056, `_on_road`:30063, `_ped_curb`:30073, `_curb_spot`:30083

## 30102-30397  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:30124, `_ex_grid`:30132, `_ex_lamps`:30167, `_ex_umbrella`:30190, `_ex_yards`:30197, `_build_expansion`:30212, `_expand_shots`:30375

## 30398-30592  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:30439, `_v27_near_cross`:30531, `_v27_near_any_road`:30538, `_v27_in_district`:30544, `_sea_tick`:30558, `_sea_tow`:30577

## 30593-31260  Harbor Loop sky train

`_sky_build_path`:30644, `_sky_pos`:30685, `_sky_dir`:30699, `_sky_project`:30704, `_sky_trip_time`:30723, `_sky_trip_dist`:30729, `_sky_now`:30740, `_sky_state`:30743, `_sky_time_at_station`:30758, `_sky_next_arrival`:30765, `_build_skytrain`:30778, `_sky_make_car`:30930, `_sky_skin`:30967, `_sky_place_trains`:30987, `_sky_build_station`:31006, `_sky_near`:31071, `_sky_fmt`:31080, `_sky_enter`:31084, `_sky_leave_platform`:31102, `_sky_board`:31112, `_sky_alight`:31126, `_sky_action`:31140, `_sky_tick`:31157, `_sky_camera`:31197, `_tour_today`:31213, `_tour_stamp`:31216, `_sky_hud`:31239

## 31261-31644  Day and night

`_toggle_weather`:31344, `_refresh_weather_button`:31350, `_game_hour`:31356, `_day_key`:31368, `_night_setup`:31383, `_night_scan_mesh`:31473, `_daynight_tick`:31498, `_daynight_apply`:31508, `_daynight_lights`:31629, `_cycle_day_mode`:31634, `_refresh_time_button`:31641

## 31645-32282  v0.27 smoke test and screenshots

`_smoke_v27`:31646, `_city_shots`:31851

## 32283-32699  v0.27: Harbor International Airport (north of the city)

`_build_airport`:32317, `_ap_plane`:32493, `_ap_truck`:32513, `_ap_baggage_train`:32554, `_ap_loop_pos`:32567, `_ap_loop_len`:32583, `_ap_flight_at`:32589, `_ap_tick`:32613, `_airport_ped_plan`:32636, `_smoke_airport`:32656

## 32700-33213  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:32714, `_nav_spot`:32721, `_nav_idx`:32725, `_nav_pos`:32732, `_nav_blocked`:32736, `_nav_nearest_free`:32746, `_nav_bfs`:32774, `_nav_build`:32818, `_stroller`:32889, `_stroll_place`:32905, `_stroll_next`:32926, `_nav_clear_line`:32960, `_stroll_aim`:32971, `_strollers_tick`:33003, `_smoke_strollers`:33098

## 33214-33374  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:33249, `_dir_fmt`:33252, `_signpost_spot`:33255, `_build_signposts`:33272

## 33375-33471  the Directions panel and chip

`_build_dir_panel`:33376, `_open_dir`:33418, `_dir_close`:33427, `_dir_pick`:33431, `_dir_stop`:33436, `_dir_stop_and_close`:33441, `_dir_tick`:33445

## 33472-34013  v0.44: Grand Central

`_gc_mesh`:33501, `_gc_mat`:33534, `_gc_glass`:33543, `_gb`:33553, `_gb_solid`:33559, `_gb_flush`:33563, `_gc_tree`:33593, `_gc_text`:33598, `_gc_planter`:33613, `_gc_kiosk`:33619, `_goods_color`:33649, `_goods_mat`:33652, `_kiosk_goods`:33656, `_build_grand_central`:33734, `_build_gc_towers`:33902, `_gc_tick`:33997

## 34014-34305  v0.44: filling the empty land

`_loft`:34031, `_fill_clear`:34073, `_build_fill`:34083, `_hg_in_lake`:34131, `_hg_path`:34135, `_floor_note_rot`:34143, `_build_gardens`:34151, `_build_fan_plaza`:34261

## 34306-34340  v0.45: hover car underglow

`_car_underglow`:34309

## 34341-34505  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:34342

## 34506-34537  v0.47: street stalls downtown

`_build_street_stalls`:34510, `_cull_people_in`:34530

## 34538-34636  v0.48: places that open as you level up

`_place_lock_of`:34551, `_place_root`:34557, `_place_unlocked`:34560, `_build_place_signs`:34568, `_places_refresh`:34613, `_places_tick`:34630

## 34637-34681  v0.50: city careers

`_career_rank_name`:34662, `_career_mult`:34665, `_career_block_reason`:34670, `_career_start`:34673, `_career_end`:34678

## 34682-34732  v0.52: careers as clear job loops

`_cid`:34709, `_career_target`:34723, `_career_tick`:34730

## 34733-34740  taxi

`_taxi_meter`:34734

## 34741-34744  paramedic

(no functions)

## 34745-34749  police

`_career_chase_over`:34747

## 34750-34755  firefighter

`_fire_aimed`:34751

## 34756-34765  the step bar

`_career_bar_text`:34759, `_career_hud`:34763

## 34766-34792  cut scenes

`_cs_skip`:34784

## 34793-34797  siren

(no functions)

## 34798-34809  the Careers panel

`_build_career_panel`:34799, `_open_careers`:34802, `_career_close`:34806

## 34810-35233  v0.50: homes

`_home_door_spots`:34850, `_build_homes`:34865, `_home_labels`:34894, `_home_door_near`:34903, `_home_origin`:34912, `_home_slot_near`:34915, `_home_exit_near`:34926, `_home_btn`:34933, `_home_interact`:34946, `_home_buy`:34965, `_home_default_layout`:34979, `_home_enter`:34987, `_home_leave`:35007, `_hm`:35015, `_home_build_room`:35034, `_home_refresh_room`:35143, `_furni_build`:35157

## 35234-35569  decorating

`_build_home_panels`:35235, `_open_homes`:35280, `_home_row_go`:35290, `_home_panel_close`:35310, `_deco_open`:35314, `_deco_pick`:35337, `_smoke_careers_homes`:35360

## 35570-35704  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:35574, `_home_slots`:35582, `_home_ring`:35609, `_furni_cat`:35615, `_home_fix_layout`:35621, `_home_build_layout`:35649

## 35705-36138  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:35768, `_ch_homes`:35774, `_ch_step_text`:35781, `_ch_step_done`:35792, `_ch_target`:35806, `_ch_finish_chapter`:35815, `_chapters_tick`:35837, `_hud_top_stack`:35877, `_build_chapters_ui`:35907, `_chapters_restart_ask`:35949, `_chapters_restart`:35952, `_chapters_text`:35962, `_open_chapters`:35982, `_chapters_close`:35989, `_smoke_chapters`:35993, `_step_sound`:36114

## 36139-36177  v0.51.1: join and leave messages

`_announce_join`:36146, `_announce_already_here`:36165, `_announce_leave`:36173

## 36178-36442  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:36194, `_shot_tick`:36200, `_draw_shot_icon`:36232, `_shot_enter`:36241, `_shot_exit`:36255, `_shot_release_controls`:36267, `_shot_stick_zone`:36274, `_shot_input`:36277, `_smoke_photo`:36349

## 36443-36741  v0.51.3: stream joiners

`_viewer_count`:36463, `_stream_join_check`:36469, `_stream_join_start`:36476, `_sj_streamer`:36493, `_stream_join_tick`:36502, `_stream_join_land`:36526, `_sj_welcome`:36542, `_smoke_stream_join`:36576, `_career_shot`:36659

## 36742-36858  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:36746, `_st_restore`:36784, `_smoke_streamer_clean`:36805, `_world_bio_passport`:36856

