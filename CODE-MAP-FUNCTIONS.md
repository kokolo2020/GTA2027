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

## 8961-11881  v0.5.0: original synthesized radio and ambient pedestrians

`_midi`:8962, `_radio_voice`:8965, `_radio_make`:8998, `_radio_set`:9069, `_radio_play`:9091, `_radio_next`:9096, `_radio_talk_line`:9100, `_radio_caption`:9121, `_radio_refresh`:9129, `_process`:9142, `_build_peds`:9193, `_update_peds`:9304, `_update_ped`:9323, `_smoke_test`:9377, `_smoke_chase`:10030, `_smoke_orole`:10063, `_smoke_levels`:10092, `_smoke_bus`:10133, `_smoke_chase_extras`:10218, `_smoke_marina`:10246, `_blocked_at`:10348, `_blocker`:10363, `_on_screen`:10376, `_wait_radio`:10381, `_smoke_radio_peds`:10388, `_smoke_typed_chat`:10458, `_smoke_chat_touch`:10477, `_smoke_cafe`:10498, `_smoke_boutique`:10524, `_smoke_models`:10552, `_smoke_garage_ridge`:10576, `_save_shot`:10952, `_sky_shots`:10962, `_pet_shots`:10991, `_tracker_shots`:11026, `_infected_shots`:11060, `_raid_shots`:11111, `_exotic_shots`:11215, `_legend_shots`:11240, `star_ok_check`:11298, `_boss_shots`:11302, `_paris_shots`:11399, `_people_shots`:11629, `_shots`:11670, `_shot_car`:11864, `_capture_preview`:11874

## 11882-12530  v0.16.0: Skyline District (big downtown), traffic with signals, busier streets

`_downtown_open`:11949, `_downtown_count`:11952, `_nearest_downtown`:11959, `_check_downtown`:11973, `_discover_downtown`:11986, `_box_batch`:12000, `_model_batch`:12020, `_cut_ranges`:12074, `_dt_ranges`:12086, `_dt_has`:12093, `_dt_near_cross`:12099, `_place`:12105, `_signal_pole`:12116, `_cyl_batch`:12135, `_city_signals`:12159, `_ensure_light_mats`:12210, `_city_lamps`:12220, `_build_downtown`:12264, `_dt_block`:12464, `_downtown_token`:12470, `_build_park`:12487, `_build_plaza`:12516

## 12531-12634  old city and Bay details

`_build_city_detail`:12532

## 12635-13044  traffic

`_build_traffic`:12636, `_path_sample`:12731, `_light_look`:12745, `_light_green`:12753, `_traffic_place`:12757, `_traffic_blocked_by`:12769, `_traffic_tick`:12781, `_smoke_downtown`:12887, `_skyline_shot`:12999, `_skyline_shots`:13007

## 13045-13413  v0.17.0: minimap, full map and camera views (Far / Close / In-car)

`_web_perf_setup`:13091, `_web_scale`:13154, `_web_fps_tick`:13164, `_world_to_uv`:13189, `_map_angle`:13192, `_build_minimap`:13200, `_open_map`:13273, `_close_map`:13284, `_mini_point`:13291, `_site_markers`:13295, `_draw_arrow`:13327, `_draw_minimap`:13334, `_draw_full_map`:13381, `_minimap_tick`:13406

## 13414-13694  camera views

`_build_view_controls`:13415, `_sky_grade`:13457, `_cycle_view`:13472, `_apply_view`:13482, `_hide_labels`:13526, `_unfade`:13532, `_bake_map`:13538, `_shot_stats`:13588, `_view_shots`:13591, `_smoke_views`:13632

## 13695-13942  v0.17.0: level-up celebration

`_build_level_fx`:13706, `_draw_level_rays`:13743, `_level_fx_tick`:13753, `_level_sound`:13758, `_fx_material`:13800, `_level_up_fx`:13808, `_smoke_level_fx`:13909, `_levelup_shots`:13918

## 13943-14064  v0.18.0: walk-in stadium

`_collider_yaw`:13948, `_build_stadium_walls`:13959, `_look`:13987, `_smoke_stadium_eye`:13996, `_stadium_shots`:14034

## 14065-14226  v0.18.0: guidance arrows and checkpoints

`_hidden_place`:14089, `_arrow_mesh`:14101, `_build_guidance`:14124, `_guide_target`:14149, `_guidance_tick`:14178, `_draw_hud_arrow`:14204

## 14227-14412  checkpoints

`_build_checkpoints`:14228, `_refresh_checkpoints`:14273, `_check_checkpoints`:14279, `_activate_checkpoint`:14289, `_checkpoint_spawn`:14310, `_spawn_at_checkpoint`:14315, `_draw_checkpoint_icon`:14331, `_smoke_guidance_checkpoints`:14337, `_guide_shots`:14387

## 14413-14691  v0.18.0: Harbor Dome social hub

`_hub_seat`:14471, `_build_hub`:14475

## 14692-14742  v0.56.2: Christmas in the Harbor Dome (snow, giant tree, lights, snowmen, presents)

`_xm_mat`:14693, `_xm_mesh`:14702, `_xm_tree`:14710

## 14743-15066  v0.56.5: one grand Christmas tree and luxury furniture

`_xm_multi`:14746, `_gt_surface`:14761, `_xm_grand_tree`:14771, `_lux_mat`:14886, `_lux_part`:14902, `_lux_box`:14905, `_lux_cyl`:14910, `_lux_ball`:14918, `_lux_new`:14926, `_lux_commit`:14931, `_lux_sofa_mesh`:14935, `_lux_chair_mesh`:14965, `_lux_table_mesh`:14985, `_lux_pouf_mesh`:15000, `_lux_batch`:15015, `_hub_christmas`:15031

## 15067-15222  v0.56.3: geodesic frame and warm glow so the Harbor Dome looks like a glass biosphere from outside

`_hub_geodesic`:15068

## 15223-15471  v0.56.4: grand entrance, VIP Lounge and a richer plaza for the Harbor Dome

`_vx_box`:15226, `_vx_cyl`:15233, `_vx_ball`:15241, `_vx_ring`:15249, `_hub_polish`:15257, `_hub_gate`:15280, `_hub_vip`:15342, `_hub_glass`:15455

## 15472-15686  people: sitting pose, bots, bubbles, emotes

`_sit_pose`:15473, `_build_hub_bots`:15498, `_seat_of`:15529, `_bubble`:15539, `_emote`:15595, `_hub_people_tick`:15609

## 15687-15805  seats

`_seat_taken`:15688, `_nearest_seat`:15696, `_seat_label`:15708, `_sit`:15724, `_stand_up`:15768, `_seated_tick`:15787

## 15806-15962  game panel

`_build_game_panel`:15807, `_open_game_panel`:15862, `_refresh_game_panel`:15881, `_play_robot`:15926, `_peer_at`:15940, `_opponent_name`:15947, `_pay`:15955

## 15963-16083  tic-tac-toe

`_ttt_ready`:15966, `_ttt_winner`:15972, `_ttt_bot_move`:15982, `_ttt_tap`:16008, `_ttt_code`:16028, `_ttt_check`:16034, `_ttt_tick`:16057

## 16084-16135  rock paper scissors

`_rps_ready`:16085, `_rps_pick`:16091, `_rps_resolve`:16109, `_rps_tick`:16133

## 16136-16218  online table messages

`_online_game_send`:16137, `_hub_game_msg`:16143

## 16219-16294  comedy show

`_joke_start`:16220, `_joke_tick`:16232, `_speak`:16258, `_play_rimshot`:16267

## 16295-17194  quick chat and emotes

`_build_chat`:16317, `_chat_toggle_to`:16434, `_chat_log_add`:16442, `_chat_area`:16448, `_chat_near_count`:16466, `_chat_tick`:16475, `_toggle_chat`:16524, `_chat_fit`:16539, `_chat_clean`:16545, `_chat_wrap`:16562, `_chat_send_text`:16584, `_typing`:16607, `_say`:16610, `_do_emote`:16626, `_smoke_hub`:16635, `_chat_shots`:16809, `_cafe_shots`:16834, `_shop_shots`:16882, `_car_shots`:16931, `_outfit_shots`:16962, `_hub_shots`:17010, `_sg_on_terrace`:17145, `_people_only`:17148, `_people_only_keep_cars_out`:17152, `_car_barrier`:17164, `_hub_keep_cars_out`:17178

## 17195-17360  v0.18.1: main chat feed and "looking for players" invites

`_build_feed`:17204, `_feed_add`:17213, `_feed_render`:17219, `_feed_tick`:17247, `_online_event_send`:17256, `_at_pvp_table`:17263, `_game_name`:17270, `_send_lfp`:17273, `_lfp_msg`:17290, `_accept_invite`:17311

## 17361-17602  v0.18.2: nickname and HUD relayout

`_nick_rude`:17373, `_clean_nick`:17388, `_build_nick_panel`:17400, `_open_nick`:17438, `_random_nick`:17447, `_save_nick`:17453, `_close_nick`:17472, `_refresh_nick_button`:17481, `_relayout_hud`:17485, `_smoke_nick`:17522, `_nick_shots`:17554, `_smoke_sites_reachable`:17572

## 17603-17890  v0.19.0: Civic Center (bigger starting area: police, hospital, school, hotels, mall, park)

`_civic_count`:17629, `_nearest_civic`:17636, `_check_civic`:17650, `_discover_civic`:17663, `_civ_ranges`:17676, `_civ_has`:17690, `_civ_near_cross`:17696, `_build_civic`:17702, `_civic_token`:17828, `_civic_shots`:17845, `_hub_focus`:17867

## 17891-18000  v0.21.0: Harbor Raceway (real circuit, pit lane, inside parking, boosters, spikes)

`_in_raceway`:17962, `_in_rw_lot`:17965, `_box_batch_rot`:17968, `_multi_collider`:17986

## 18001-18328  circuit geometry

`_cr_point`:18002, `_rw_build_path`:18016, `_rw_dir`:18044, `_rw_bend`:18049, `_ribbon`:18055, `_rw_band`:18075, `_rw_keepout`:18093, `_build_raceway`:18102, `_build_rw_parking`:18136, `_build_rw_pits`:18181, `_build_rw_track`:18218, `_build_rw_trackside`:18259

## 18329-18426  race car rental

`_model_key`:18330, `_race_car_start`:18333, `_tint_ghost`:18371, `_race_car_end`:18384, `_race_keep_cars_out`:18409

## 18427-18441  speed effects

`_eff_max`:18428, `_eff_accel`:18439

## 18442-18492  track helpers

`_rw_seg_progress`:18443, `_rw_track_dist`:18463, `_rw_point_dist`:18474, `_rw_player_progress`:18481, `_rw_target`:18487

## 18493-18729  events

`_rec_stop`:18494, `_rw_place`:18510, `_rw_grid_pos`:18517, `_rw_start`:18522, `_rw_spawn_ai`:18554, `_rw_ai_place`:18578, `_rw_tick`:18589, `_rw_ai_tick`:18642, `_rw_lap_done`:18684, `_rw_finish`:18696, `_rw_fmt`:18727

## 18730-18782  boosters and spikes

`_rw_buy`:18731, `_rw_use_boost`:18749, `_rw_use_spike`:18757, `_rw_drop_spike_at`:18768

## 18783-18840  online races

`_race_msg`:18784, `_join_race`:18806

## 18841-19196  raceway panel, HUD, board

`_build_raceway_ui`:18842, `_rw_layout`:18902, `_rw_open`:18909, `_rw_close`:18915, `_rw_refresh_panel`:18919, `_rw_refresh_board`:18932, `_rw_hud`:18944, `_peer_car_model`:18968, `_smoke_raceway`:18978, `_race_shots`:19159

## 19197-19404  v0.22.0: Call Car

`_call_block_reason`:19203, `_call_spot`:19220, `_call_car`:19251, `_play_horn`:19275, `_smoke_follow_call`:19299, `_follow_shots`:19372

## 19405-19878  v0.23: RUN toggle and fast travel between districts

`_board_blocked`:19436, `_walk_speed`:19446, `_place_portal_button`:19452, `_portal_pressed`:19459, `_build_travel`:19467, `_toggle_run`:19572, `_refresh_run`:19576, `_hud_v23_tick`:19584, `_travel_block_reason`:19616, `_travel_open`:19636, `_open_travel`:19642, `_open_worlds`:19648, `_open_case`:19654, `_case_step`:19666, `_case_refresh`:19670, `_case_submit`:19674, `_close_case`:19683, `_sky_go`:19687, `_close_worlds`:19697, `_refresh_worlds`:19701, `_world_go`:19707, `_close_travel`:19714, `_refresh_travel`:19718, `_travel_to`:19726, `_smoke_travel`:19753, `_v23_shots`:19791

## 19879-19952  v0.24: "Scan to play" QR code (opens the browser version and turns Online on)

`_build_qr`:19886, `_qr_button`:19901, `_qr_layout`:19940, `_smoke_qr`:19946

## 19953-20389  v0.24: starter crate (new players) / welcome-back crate (one time for existing saves)

`_crate_roll`:19973, `_open_crate`:19989, `_build_crate_ui`:20006, `_crate_pick`:20093, `_crate_reveal`:20116, `_crate_draw_car`:20143, `_crate_confetti`:20162, `_crate_sound`:20187, `_crate_drive`:20213, `_feed_add_system`:20243, `_smoke_crate`:20246, `_crate_shots`:20294

## 20390-20881  v0.25: quick quests (short pick-ups, paid on the spot, next one starts at once)

`_quick_pay`:20431, `_quick_today`:20436, `_quick_is_done`:20439, `_quick_left`:20442, `_quick_next`:20449, `_quick_fix_target`:20462, `_quick_daily_check`:20476, `_quick_complete`:20490, `_quick_side`:20524, `_build_quick_props`:20542, `_daily_shots`:20694, `_quick_props_refresh`:20736, `_quick_fx`:20740, `_play_coin`:20756, `_smoke_quick`:20773

## 20882-21032  v0.24.1: Quests list (nearby quick quests, pick any one)

`_build_quest_list`:20891, `_quest_nearby`:20946, `_open_quests`:20953, `_close_quests`:20960, `_refresh_quests`:20964, `_quest_pick`:20990, `_quest_mode`:21004, `_smoke_quests`:21007

## 21033-21067  v0.24.1: your own name tag above your head (or above your car)

`_my_name`:21037, `_my_tag_tick`:21040

## 21068-21382  v0.33.6: Harbor Food Court (three street stands with crowds, old city)

`_fc_part`:21085, `_fc_torus`:21095, `_fc_pearl`:21103, `_fc_chrome`:21113, `_fc_glass`:21122, `_fc_glow`:21132, `_fc_ghost`:21141, `_fc_holo`:21153, `_fc_mesh`:21163, `_fc_sphere`:21183, `_fc_capsule`:21191, `_fc_cone`:21199, `_build_food_court`:21208, `_food_court_tick`:21362

## 21383-21704  v0.36: Harbor Commons, a modern park in the empty field by Bay Road

`_cm_person`:21412, `_cm_bench`:21428, `_build_commons`:21441, `_commons_tick`:21663

## 21705-22019  v0.36: the daily puzzle

`_pz_today`:21728, `_pz_new`:21731, `_pz_neighbours`:21776, `_pz_flip`:21786, `_pz_done`:21791, `_pz_tap`:21799, `_pz_win`:21815, `_pz_reset`:21836, `_puzzle_near`:21840, `_open_puzzle`:21845, `_close_puzzle`:21853, `_pz_refresh_sign`:21857, `_build_puzzle_panel`:21865, `_pz_draw`:21896, `_smoke_chat`:21937, `_smoke_feet`:21975, `_smoke_commons`:21996

## 22020-22208  v0.37 - v0.39: THE BIOSPHERE

`_bio_dome_c`:22082, `_bio_theta`:22086, `_bio_sec_n`:22091, `_bio_sec_of`:22094, `_bio_pt`:22097, `_bio_lp`:22102, `_bio_la`:22106, `_bio_dir`:22110, `_bio_hex_r`:22113, `_bio_apo`:22118, `_bio_open_angles`:22124, `_bio_si`:22134, `_bm`:22140, `_bsph`:22145, `_blow`:22148, `_bcone`:22159, `_bbox`:22162, `_bp`:22165, `_bq`:22170, `_bio_glass_mat`:22174, `_bio_water_mat`:22187, `_bio_mat`:22199

## 22209-22581  building blocks

`_bio_inst`:22210, `_bio_add`:22216, `_bio_model`:22219, `_bio_nature_mesh`:22225, `_bio_flush`:22259, `_bio_bar`:22294, `_bio_slab`:22307, `_bio_body`:22322, `_bio_cyl_col`:22335, `_bio_hexmesh`:22348, `_bio_hexslab`:22360, `_bio_hexpt`:22366, `_bio_gridshell`:22373, `_bio_rail`:22480, `_bio_rail_arc`:22485, `_bio_disc_deck`:22497, `_bio_ring_deck`:22503, `_bio_helix`:22514, `_bio_pillar`:22534, `_bio_cafe`:22540, `_bio_fence_line`:22554, `_bio_fence_seg`:22559, `_bio_pen`:22569

## 22582-23083  building

`_build_biosphere`:22583, `_build_biosphere_legacy`:22587, `_bio_text`:22749, `_bio_plaque`:22767, `_bio_ticket_hall`:22781, `_on_foot_collision_guard`:22837, `_bio_inside`:22847, `_bio_pass_ok`:22850, `_ticket_near`:22854, `_bio_buy_pass`:22859, `_bio_gates_update`:22875, `_bio_gate_tick`:22901, `_bio_tunnel`:22913, `_bio_grounds`:22966, `_bio_dome`:23012, `_bio_deck_mats`:23080

## 23084-23239  garden planting

`_bio_free`:23085, `_bio_spot`:23102, `_bio_garden`:23110, `_bio_pine`:23151, `_bio_tree`:23154, `_bio_big_tree`:23164, `_bio_rock`:23169, `_bio_pond`:23172, `_bio_particles`:23176, `_bio_mist`:23204, `_bio_mini_dome`:23233

## 23240-23647  the four layouts

`_bio_winter`:23241, `_bio_spring`:23333, `_bio_summer`:23458, `_bio_autumn`:23542

## 23648-23918  animals

`_bio_spawn`:23649, `_bio_load_animal`:23721, `_bio_make_quad`:23742, `_bio_load_bird`:23819, `_bio_make_penguin`:23839, `_bio_make_bird`:23861, `_bio_make_flamingo`:23885, `_bio_make_butterfly`:23906

## 23919-24058  animation, spotting and rewards

`_bio_stuck_check`:23924, `_biosphere_tick`:23942, `_bio_animate`:23959, `_bio_spot_check`:24039, `_bio_spotted`:24051, `_smoke_biosphere`:24055

## 24059-24583  v0.40: STYLE - hair, faces, builds, clothes, accessories and relics

`_lk`:24146, `_wear_piece`:24149, `_wear_mat`:24172, `_person_index`:24188, `_dress`:24211, `_smoke_style`:24324, `_style_shots`:24475, `_npc_look`:24547

## 24584-24737  your look: apply, save, share

`_look_clean`:24588, `_look_pack`:24603, `_owns`:24609, `_apply_look`:24614, `_relic_model`:24625, `_fc_mesh_mat`:24690, `_relic_refresh`:24693, `_relic_tick`:24707, `_peer_style`:24718

## 24738-25165  stores and the wardrobe

`_style_today`:24757, `_style_items`:24760, `_style_cat`:24768, `_style_price`:24771, `_style_deal`:24785, `_style_price_base`:24798, `_relic_stock`:24805, `_build_style_panel`:24817, `_open_store`:24857, `_open_wardrobe`:24876, `_style_close`:24879, `_style_finish`:24883, `_sync_old_avatar`:24898, `_style_tabs_for`:24905, `_refresh_style`:24910, `_style_body_rows`:25061, `_style_set_tab`:25078, `_style_step`:25082, `_style_color`:25087, `_style_pick`:25092, `_style_buy`:25127, `_ach_relics_check`:25149, `_style_face_camera`:25154

## 25166-25633  HARBOR GALLERIA: the shopping mall

`_ga_walkable`:25202, `_ga_text`:25208, `_ga_box`:25225, `_build_galleria`:25241, `_ga_inner_tick`:25382, `_ga_shell`:25398, `_ga_inside`:25448, `_bio_cyl_col_on`:25451, `_ga_models`:25463, `_ga_lbox`:25478, `_ga_ltext`:25492, `_ga_store`:25499, `_bio_cafe_on`:25601, `_ga_mannequins`:25609

## 25634-25785  featured outfits and the Sky Run

`_ga_featured_look`:25647, `_build_ga_fun`:25668, `_ga_fun_tick`:25713, `_sky_finish`:25740, `_extra_near`:25759, `_extra_open`:25768, `_store_near`:25777

## 25786-25882  v0.41: THE SKY GARDEN

`_sg_now`:25840, `_sg_progress`:25843, `_sg_time`:25849, `_sg_stock`:25856, `_sg_mut_roll`:25871

## 25883-26020  building

`_sg_box`:25884, `_sg_text`:25890, `_build_sky_garden`:25904, `_sg_seed_spot`:26015, `_sg_codex_spot`:26018

## 26021-26201  plants

`_sg_plant_model`:26022, `_sg_refresh_all`:26127, `_sg_refresh`:26131, `_sky_garden_tick`:26167, `_sg_ready_count`:26186, `_sg_boot_note`:26193

## 26202-26321  interacting

`_sg_near`:26203, `_sg_button_text`:26226, `_sg_value`:26239, `_sg_interact`:26243, `_sg_buy`:26259, `_sg_plant`:26281, `_sg_harvest`:26292

## 26322-26565  the garden screen

`_build_sg_panel`:26323, `_sg_open`:26358, `_sg_close`:26367, `_sg_row`:26371, `_sg_refresh_panel`:26386, `_sg_pick_buy`:26431, `_sg_pick_plant`:26435, `_smoke_car_barriers`:26441, `_smoke_sky_garden`:26482

## 26566-26604  v0.43: HARBOR ALBUM, the free SEASON PASS, HARBOR NIGHT and the CHECK-IN calendar

`_pass_now`:26597, `_pass_day`:26600

## 26605-26636  album

`_album_pages`:26606, `_album_claim`:26621

## 26637-26688  season

`_season_index`:26638, `_season_tick`:26641, `_season_xp`:26650, `_season_tier`:26653, `_season_reward`:26656, `_season_claim`:26670

## 26689-26696  Harbor Night

`_harbor_night`:26690

## 26697-26728  check-in calendar

`_cal_tick`:26698

## 26729-26905  the panel

`_build_hp_panel`:26730, `_open_pass`:26765, `_hp_open`:26768, `_hp_close`:26775, `_hp_row`:26779, `_hp_bar`:26794, `_hp_refresh`:26798, `_smoke_pass`:26843

## 26906-27144  v0.34: your money on screen, and a global leaderboard (Supabase table "leaderboard")

`_money`:26910, `_cash_pill_tick`:26918, `_build_lb`:26956, `_open_lb`:27002, `_close_lb`:27010, `_lb_pick`:27014, `_lb_headers`:27019, `_lb_url`:27023, `_lb_me`:27026, `_lb_level`:27031, `_lb_test_run`:27041, `_lb_tick`:27048, `_lb_upload`:27056, `_lb_fetch`:27066, `_lb_got`:27074, `_lb_value`:27087, `_lb_refresh_ui`:27098

## 27145-27708  v0.34: Neon Market (gear for your avatar, pets from level 20) and the hoverboard

`_build_market`:27170, `_market_near`:27249, `_build_gear`:27259, `_gear_piece`:27267, `_pet_m`:27312, `_pet_eyes`:27326, `_build_pet`:27333, `_pet_nose`:27471, `_pet_anim`:27474, `_market_apply`:27485, `_market_tick`:27509, `_build_market_panel`:27534, `_open_market`:27560, `_close_market`:27567, `_refresh_market`:27571, `_market_pick`:27624, `_toggle_board`:27662, `_board_tick`:27672

## 27709-27953  v0.34.2: Harbor Live, a plaza of giant screens (leaderboards and city news)

`_ds_screen`:27741, `_ds_label`:27760, `_build_display`:27774, `_ds_got`:27854, `_ds_sorted`:27863, `_ds_render_board`:27877, `_ds_render_news`:27903, `_display_tick`:27924

## 27954-28132  v0.34.3: streamer mode (a clean, viewer-friendly screen for livestreams)

`_build_streamer`:27971, `_toggle_streamer`:28058, `_streamer_badge_tap`:28074, `_streamer_tick`:28078

## 28133-28169  v0.34.5: a parked car drives itself home after 2 minutes

`_car_away`:28139, `_car_back`:28146, `_car_park_tick`:28153

## 28170-28266  v0.34.7: modern bus shelters with live displays, and city buses in traffic

`_bus_shelter`:28174, `_bus_eta`:28228, `_bus_displays_tick`:28244

## 28267-28558  v0.24.1: treasure hunt (a new chest every 5 minutes, same for everyone online)

`_treasure_now`:28285, `_treasure_pick`:28288, `_treasure_spot`:28297, `_treasure_district`:28301, `_treasure_clue`:28313, `_treasure_prop`:28326, `_tp_part`:28329, `_tp_sphere`:28339, `_tp_cyl`:28347, `_treasure_prop_side`:28356, `_build_treasure_props`:28368, `_build_treasure`:28412, `_treasure_dir_char`:28481, `_treasure_tick`:28490, `_treasure_claim`:28544

## 28559-28659  v0.24.1: glowing ring under real players (NPC walkers have none)

`_player_ring`:28560, `_halo_mat`:28592, `_smoke_treasure`:28617

## 28660-28983  v0.24.1: FIND ME! (online hide-and-seek with prize money)

`_fm_now`:28681, `_fm_send`:28684, `_fm_area`:28690, `_fm_glow_mesh`:28706, `_fm_block_reason`:28724, `_fm_start`:28736, `_fm_announce`:28764, `_fm_finish`:28767, `_fm_msg`:28785, `_fm_check_paid`:28836, `_fm_tick`:28854, `_smoke_findme`:28910

## 28984-29094  v0.24.2: road map (for moving people off the road)

`_floor_note`:28990, `_floor_disc`:29004, `_floor_top`:29013, `_ground_at`:29031, `_note_road`:29049, `_on_road`:29056, `_ped_curb`:29066, `_curb_spot`:29076

## 29095-29390  v0.26: Sunset Beach (east island) and Westside (west of the Civic Center)

`_ex_house`:29117, `_ex_grid`:29125, `_ex_lamps`:29160, `_ex_umbrella`:29183, `_ex_yards`:29190, `_build_expansion`:29205, `_expand_shots`:29368

## 29391-29585  v0.27: one connected city, Harbor Loop sky train, day and night

`_build_connect`:29432, `_v27_near_cross`:29524, `_v27_near_any_road`:29531, `_v27_in_district`:29537, `_sea_tick`:29551, `_sea_tow`:29570

## 29586-30253  Harbor Loop sky train

`_sky_build_path`:29637, `_sky_pos`:29678, `_sky_dir`:29692, `_sky_project`:29697, `_sky_trip_time`:29716, `_sky_trip_dist`:29722, `_sky_now`:29733, `_sky_state`:29736, `_sky_time_at_station`:29751, `_sky_next_arrival`:29758, `_build_skytrain`:29771, `_sky_make_car`:29923, `_sky_skin`:29960, `_sky_place_trains`:29980, `_sky_build_station`:29999, `_sky_near`:30064, `_sky_fmt`:30073, `_sky_enter`:30077, `_sky_leave_platform`:30095, `_sky_board`:30105, `_sky_alight`:30119, `_sky_action`:30133, `_sky_tick`:30150, `_sky_camera`:30190, `_tour_today`:30206, `_tour_stamp`:30209, `_sky_hud`:30232

## 30254-30637  Day and night

`_toggle_weather`:30337, `_refresh_weather_button`:30343, `_game_hour`:30349, `_day_key`:30361, `_night_setup`:30376, `_night_scan_mesh`:30466, `_daynight_tick`:30491, `_daynight_apply`:30501, `_daynight_lights`:30622, `_cycle_day_mode`:30627, `_refresh_time_button`:30634

## 30638-31275  v0.27 smoke test and screenshots

`_smoke_v27`:30639, `_city_shots`:30844

## 31276-31692  v0.27: Harbor International Airport (north of the city)

`_build_airport`:31310, `_ap_plane`:31486, `_ap_truck`:31506, `_ap_baggage_train`:31547, `_ap_loop_pos`:31560, `_ap_loop_len`:31576, `_ap_flight_at`:31582, `_ap_tick`:31606, `_airport_ped_plan`:31629, `_smoke_airport`:31649

## 31693-32206  v0.44: people who walk around (Galleria, Biosphere, plazas)

`_nav_area`:31707, `_nav_spot`:31714, `_nav_idx`:31718, `_nav_pos`:31725, `_nav_blocked`:31729, `_nav_nearest_free`:31739, `_nav_bfs`:31767, `_nav_build`:31811, `_stroller`:31882, `_stroll_place`:31898, `_stroll_next`:31919, `_nav_clear_line`:31953, `_stroll_aim`:31964, `_strollers_tick`:31996, `_smoke_strollers`:32091

## 32207-32367  v0.44: directions (signposts at junctions, Directions menu)

`_dir_pos`:32242, `_dir_fmt`:32245, `_signpost_spot`:32248, `_build_signposts`:32265

## 32368-32464  the Directions panel and chip

`_build_dir_panel`:32369, `_open_dir`:32411, `_dir_close`:32420, `_dir_pick`:32424, `_dir_stop`:32429, `_dir_stop_and_close`:32434, `_dir_tick`:32438

## 32465-33006  v0.44: Grand Central

`_gc_mesh`:32494, `_gc_mat`:32527, `_gc_glass`:32536, `_gb`:32546, `_gb_solid`:32552, `_gb_flush`:32556, `_gc_tree`:32586, `_gc_text`:32591, `_gc_planter`:32606, `_gc_kiosk`:32612, `_goods_color`:32642, `_goods_mat`:32645, `_kiosk_goods`:32649, `_build_grand_central`:32727, `_build_gc_towers`:32895, `_gc_tick`:32990

## 33007-33298  v0.44: filling the empty land

`_loft`:33024, `_fill_clear`:33066, `_build_fill`:33076, `_hg_in_lake`:33124, `_hg_path`:33128, `_floor_note_rot`:33136, `_build_gardens`:33144, `_build_fan_plaza`:33254

## 33299-33333  v0.45: hover car underglow

`_car_underglow`:33302

## 33334-33498  v0.46: what is inside the Grand Central shops

`_gc_shop_inside`:33335

## 33499-33530  v0.47: street stalls downtown

`_build_street_stalls`:33503, `_cull_people_in`:33523

## 33531-33629  v0.48: places that open as you level up

`_place_lock_of`:33544, `_place_root`:33550, `_place_unlocked`:33553, `_build_place_signs`:33561, `_places_refresh`:33606, `_places_tick`:33623

## 33630-33674  v0.50: city careers

`_career_rank_name`:33655, `_career_mult`:33658, `_career_block_reason`:33663, `_career_start`:33666, `_career_end`:33671

## 33675-33725  v0.52: careers as clear job loops

`_cid`:33702, `_career_target`:33716, `_career_tick`:33723

## 33726-33733  taxi

`_taxi_meter`:33727

## 33734-33737  paramedic

(no functions)

## 33738-33742  police

`_career_chase_over`:33740

## 33743-33748  firefighter

`_fire_aimed`:33744

## 33749-33758  the step bar

`_career_bar_text`:33752, `_career_hud`:33756

## 33759-33785  cut scenes

`_cs_skip`:33777

## 33786-33790  siren

(no functions)

## 33791-33802  the Careers panel

`_build_career_panel`:33792, `_open_careers`:33795, `_career_close`:33799

## 33803-34226  v0.50: homes

`_home_door_spots`:33843, `_build_homes`:33858, `_home_labels`:33887, `_home_door_near`:33896, `_home_origin`:33905, `_home_slot_near`:33908, `_home_exit_near`:33919, `_home_btn`:33926, `_home_interact`:33939, `_home_buy`:33958, `_home_default_layout`:33972, `_home_enter`:33980, `_home_leave`:34000, `_hm`:34008, `_home_build_room`:34027, `_home_refresh_room`:34136, `_furni_build`:34150

## 34227-34562  decorating

`_build_home_panels`:34228, `_open_homes`:34273, `_home_row_go`:34283, `_home_panel_close`:34303, `_deco_open`:34307, `_deco_pick`:34330, `_smoke_careers_homes`:34353

## 34563-34697  v0.51: home layout (living room, bedroom, bathroom)

`_home_zones`:34567, `_home_slots`:34575, `_home_ring`:34602, `_furni_cat`:34608, `_home_fix_layout`:34614, `_home_build_layout`:34642

## 34698-35131  v0.51: Chapters (a guided story across the whole map)

`_ch_jobs`:34761, `_ch_homes`:34767, `_ch_step_text`:34774, `_ch_step_done`:34785, `_ch_target`:34799, `_ch_finish_chapter`:34808, `_chapters_tick`:34830, `_hud_top_stack`:34870, `_build_chapters_ui`:34900, `_chapters_restart_ask`:34942, `_chapters_restart`:34945, `_chapters_text`:34955, `_open_chapters`:34975, `_chapters_close`:34982, `_smoke_chapters`:34986, `_step_sound`:35107

## 35132-35170  v0.51.1: join and leave messages

`_announce_join`:35139, `_announce_already_here`:35158, `_announce_leave`:35166

## 35171-35435  v0.51.2: Photo mode (clean screenshots)

`_ui3d`:35187, `_shot_tick`:35193, `_draw_shot_icon`:35225, `_shot_enter`:35234, `_shot_exit`:35248, `_shot_release_controls`:35260, `_shot_stick_zone`:35267, `_shot_input`:35270, `_smoke_photo`:35342

## 35436-35734  v0.51.3: stream joiners

`_viewer_count`:35456, `_stream_join_check`:35462, `_stream_join_start`:35469, `_sj_streamer`:35486, `_stream_join_tick`:35495, `_stream_join_land`:35519, `_sj_welcome`:35535, `_smoke_stream_join`:35569, `_career_shot`:35652

## 35735-35851  v0.52.1: streamer mode shows only what the stream needs

`_st_hide_tick`:35739, `_st_restore`:35777, `_smoke_streamer_clean`:35798, `_world_bio_passport`:35849

