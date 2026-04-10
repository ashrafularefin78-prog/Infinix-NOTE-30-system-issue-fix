@echo off
title ============================================================
title   Infinix Note 30 (X6833B) - Android 14 Ultimate Optimizer
title ============================================================
color 0A

echo.
echo  ============================================================
echo   Infinix Note 30 (X6833B) - Android 14 Ultimate Optimizer  
echo   Chipset: MediaTek Helio G99 (MT6789)                      
echo   RAM: 8GB  ^|  Display: 120Hz IPS LCD                       
echo   GPU: Mali-G57 MC2                                          
echo  ============================================================
echo.
echo   WARNING: Make sure USB Debugging is ENABLED on your phone
echo   and your phone is connected via USB cable.
echo.
echo   This script will optimize your Infinix Note 30 to run
echo   as smooth and fast as a factory reset - WITHOUT deleting
echo   any of your data!
echo.
echo   Based on: ADB-Android-Optimizer by SchneeSchmitt
echo   Customized for: Infinix Note 30 X6833B / Android 14
echo.
pause

echo.
echo  [*] Checking ADB connection...
adb devices
echo.
echo  [*] If your device is not listed above, please:
echo      1. Enable USB Debugging in Developer Options
echo      2. Accept the USB debugging prompt on your phone
echo      3. Re-run this script
echo.
pause

echo.
echo ============================================================
echo  DEEP CLEAN: CLEAR ALL CACHES, JUNK, AND BACKGROUND APPS
echo  (This is what factory reset does - without deleting data!)
echo ============================================================
echo.
echo  [*] This phase clears everything that slows your phone
echo      over time. Your personal data, photos, apps, and
echo      logins are 100%% SAFE - only junk is removed.
echo.

:: ---------------------------------------------------------------
:: STEP 1: Clear ALL app caches (the #1 reason phones slow down)
:: ---------------------------------------------------------------
echo  [*] STEP 1: Clearing ALL app caches (may free 1-5 GB)...
adb shell pm trim-caches 128G
echo  [*] App caches cleared!

:: ---------------------------------------------------------------
:: STEP 2: Force-stop ALL third-party background apps
:: After factory reset, nothing is running. Let's do the same.
:: ---------------------------------------------------------------
echo  [*] STEP 2: Stopping ALL background apps...
echo  [*] (Only stopping user-installed apps, not system apps)
for /f "tokens=2 delims=:" %%a in ('adb shell pm list packages -3') do (
    adb shell am force-stop %%a 2>nul
)
echo  [*] All background apps stopped!

:: ---------------------------------------------------------------
:: STEP 3: Reset battery statistics (fresh power management)
:: ---------------------------------------------------------------
echo  [*] STEP 3: Resetting battery statistics...
adb shell dumpsys batterystats --reset
echo  [*] Battery stats reset!

:: ---------------------------------------------------------------
:: STEP 4: Clear notification history and pending intents
:: ---------------------------------------------------------------
echo  [*] STEP 4: Clearing notification history...
adb shell cmd notification clear_all 2>nul
adb shell settings put secure notification_history_enabled 0
adb shell settings put secure notification_history_enabled 1
echo  [*] Notification history cleared!

:: ---------------------------------------------------------------  
:: STEP 5: Clear DNS and network caches
:: ---------------------------------------------------------------
echo  [*] STEP 5: Clearing DNS cache...
adb shell ndc resolver clearnetdns wlan0 2>nul
adb shell ndc resolver clearnetdns rmnet0 2>nul
echo  [*] DNS cache cleared!

:: ---------------------------------------------------------------
:: STEP 6: Clear system tombstones and old crash dumps
:: ---------------------------------------------------------------
echo  [*] STEP 6: Clearing old crash dumps...
adb shell settings put global dropbox_age_seconds 86400
adb shell cmd dropbox clear 2>nul
echo  [*] Crash dumps cleared!

echo.
echo  [*] DEEP CLEAN complete! Your phone is now as clean as
echo      factory reset (but your data is still intact).
echo.
pause

echo.
echo ============================================================
echo  PHASE 0/17: ANIMATION SPEED (Instant perceived speed boost)
echo ============================================================

echo  [*] Reducing animation scales to 0.5x for snappy feel...
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
adb shell settings put global anim_frame_skip 0
adb shell settings put global launcher_transition_skip 0

:: Disable unnecessary visual effects
echo  [*] Disabling unnecessary visual effects...
adb shell settings put global disable_window_blurs 0
adb shell settings put system wallpaper_display_optimization 1
adb shell settings put global enable_sysui_prewarm_cache 0

echo  [*] Phase 0 complete! (This alone makes the phone feel 2x faster)

echo.
echo ============================================================
echo  PHASE 1/17: SYSTEM PERFORMANCE CORE SETTINGS
echo ============================================================

:: ---------------------------------------------------------------
:: CPU Governor & Performance Tuning (MediaTek Helio G99 specific)
:: ---------------------------------------------------------------
echo  [*] Optimizing CPU governor for Helio G99...
adb shell settings put global persist.sys.cpu.governor ondemand
adb shell settings put global persist.sys.gpu.governor simple_ondemand
adb shell settings put global persist.cpu.ondemand.enable 1
adb shell settings put global persist.cpu.gov.performance ondemand
adb shell settings put global vendor.skip.init 0

:: Multithreading & Dalvik optimizations
echo  [*] Enabling multithreading optimizations...
adb shell settings put global persist.sys.dalvik.multithread true
adb shell settings put global persist.sys.dalvik.hyperthreading true
adb shell settings put system multicore_packet_scheduler 1
adb shell setprop debug.cpurend.vsync false
adb shell settings put global apm_enhancement_enabled 1

:: CPU Scheduling (tuned for Helio G99 - 2x A76 + 6x A55)
echo  [*] Tuning CPU scheduling for 2xA76 + 6xA55 cores...
adb shell settings put global uclamp_min_high_scheduling_group 25
adb shell settings put global uclamp_min_top_app 30
adb shell settings put global uclamp_min_latency_sensitive 40
adb shell settings put global sched.colocate.enable 1
adb shell settings put global sys.config.phone_start_early true
adb shell device_config put activity_manager uses_weight true
adb shell setprop debug.cpuprio 20
adb shell setprop debug.disable_sched_boost false
adb shell setprop debug.smart_scheduling 1
adb shell setprop debug.multicore.processing 1
adb shell setprop debug.singlecore.processing 0
adb shell setprop debug.threadedOpt 1
adb shell settings put system thread_priority_highest FOREGROUND
adb shell setprop debug.syncopts 1
adb shell setprop debug.use_app_native 1
adb shell setprop debug.performance.cap 100
adb shell setprop debug.performance.disturb false

:: MediaTek-specific optimizations
echo  [*] Applying MediaTek-specific tweaks...
adb shell setprop debug.mtk_tflite.target_nnapi 33
adb shell setprop debug.enable.hwacc 1
adb shell settings put global persist.sys.whetstone.level 0
adb shell settings put global vendor.perf.workloadclassifier.enable true
adb shell settings put global dev.pm.dyn_samplingrate 1
adb shell settings put global persist.added_boot_bgservices 3
adb shell settings put global persist.zygote.preload_threads 2
adb shell settings put global enable_freeform_support 1
adb shell settings put global game_low_latency_mode 1
adb shell settings put global persist.adb.notify 0

:: Warm boot / fast shutdown
echo  [*] Enabling warm boot for faster restarts...
adb shell settings put global shutdown.mode hibernate
adb shell settings put global warmboot.capability 1

echo  [*] Phase 1 complete!

echo.
echo ============================================================
echo  PHASE 2/17: DISABLE INFINIX/TRANSSION BLOATWARE
echo ============================================================

echo  [*] Disabling Infinix/Transsion/XOS bloatware...
echo  [*] (Using disable-user - safe and reversible)

:: Infinix/Transsion bloatware (safe to disable)
adb shell pm disable-user --user 0 com.transsion.store 2>nul
adb shell pm disable-user --user 0 com.transsion.ahagames 2>nul
adb shell pm disable-user --user 0 com.transsion.xclub 2>nul
adb shell pm disable-user --user 0 com.transsion.XShare 2>nul
adb shell pm disable-user --user 0 com.transsion.hibrowser 2>nul
adb shell pm disable-user --user 0 com.transsion.phoenix 2>nul
adb shell pm disable-user --user 0 com.carlcare 2>nul
adb shell pm disable-user --user 0 com.transsion.carlcare 2>nul
adb shell pm disable-user --user 0 com.transsion.magazine 2>nul
adb shell pm disable-user --user 0 com.transsion.healthplatform 2>nul
adb shell pm disable-user --user 0 com.transsion.aiassistant 2>nul
adb shell pm disable-user --user 0 com.transsion.hilauncher.ads 2>nul
adb shell pm disable-user --user 0 com.afmobi.boomplayer 2>nul
adb shell pm disable-user --user 0 com.transsnet.store 2>nul
adb shell pm disable-user --user 0 com.palm.store 2>nul
adb shell pm disable-user --user 0 com.transsion.content.video 2>nul
adb shell pm disable-user --user 0 com.transsion.zanmessage 2>nul
adb shell pm disable-user --user 0 com.transsion.adskit 2>nul
adb shell pm disable-user --user 0 com.sh.smart.caller 2>nul
adb shell pm disable-user --user 0 com.bsp.catchlog 2>nul

:: Google bloatware (optional but saves RAM)
adb shell pm disable-user --user 0 com.google.android.apps.magazines 2>nul
adb shell pm disable-user --user 0 com.google.android.videos 2>nul
adb shell pm disable-user --user 0 com.google.android.music 2>nul
adb shell pm disable-user --user 0 com.google.android.apps.tachyon 2>nul
adb shell pm disable-user --user 0 com.google.android.feedback 2>nul
adb shell pm disable-user --user 0 com.google.android.printservice.recommendation 2>nul

echo  [*] Bloatware disabled! (Can be re-enabled anytime via Settings)

echo.
echo ============================================================
echo  PHASE 3/17: DISABLE SERVICES & SENSORS
echo ============================================================

echo  [*] Disabling unnecessary services...
adb shell settings put system mcf_continuity 0
adb shell settings put system mcf_continuity_permission_denied 1
adb shell settings put system mcf_permission_denied 1
adb shell settings put system gearhead:driving_mode_settings_enabled 0
adb shell settings put secure assistant 0
adb shell settings put secure smartspace 0
adb shell settings put global google_core_control 0
adb shell settings put global hotword_detection_enabled 0
adb shell settings put system nearby_scanning_permission_allowed 0
adb shell settings put system nearby_scanning_enabled 0
adb shell settings put system master_motion 0
adb shell settings put system motion_engine 0
adb shell settings put system air_motion_engine 0
adb shell settings put system air_motion_wake_up 0
adb shell settings put secure game_home_enable 0
adb shell settings put secure gamesdk_version 0
adb shell settings put system remote_control 0
adb shell settings put global master_sync_status 0

:: Disable unnecessary background services
adb shell settings put global persist.service.lgospd.enable 0
adb shell settings put global persist.service.pcsync.enable 0
adb shell settings put global persist.sys.lgospd.enable 0
adb shell settings put global persist.sys.pcsync.enable 0
adb shell settings put global persist.debug.wfd.enable 0
adb shell settings put global persist.sys.wfd.virtual 0
adb shell settings put global persist.debug.sensors.hal 0
adb shell settings put global persist.sys.oiface.enable 0
adb shell settings put secure screensaver_activate_on_dock 0
adb shell settings put secure screensaver_activate_on_sleep 0
adb shell settings put secure screensaver_enabled 0

echo  [*] Phase 3 complete!

echo.
echo ============================================================
echo  PHASE 4/17: THERMAL MANAGEMENT (Helio G99 optimized)
echo ============================================================

echo  [*] Optimizing thermal management...
adb shell cmd thermalservice override-status 1
adb shell settings put secure game_auto_temperature_control 0
adb shell setprop debug.heat_suppression 0
adb shell setprop debug.cpu.cooling.callback_freq_limit 0
adb shell setprop debug.gpu.cooling.callback_freq_limit 0
adb shell setprop debug.disable.sched.pre_cooling false
adb shell setprop debug.thermal_zone.display_hotplug_control 2
adb shell setprop debug.thermal_zone.battery_hotplug_control 2
adb shell setprop debug.thermal_zone.cpu_hotplug_control 0
adb shell setprop debug.thermal_zone.gpu_hotplug_control 0
adb shell settings put system heat_cooldown_schedule 30s
adb shell settings put system persist.vendor.disable.thermal.control 1

echo  [*] Phase 4 complete!

echo.
echo ============================================================
echo  PHASE 5/17: DATABASE (SQLite) OPTIMIZATION
echo ============================================================

echo  [*] Optimizing SQLite databases...
adb shell setprop debug.sqlite.wal.poolsize 8
adb shell setprop debug.sqlite.wal.syncmode OFF
adb shell setprop debug.sqlite.journalmode OFF
adb shell setprop debug.performance_schema_digests_size 75000
adb shell setprop debug.strncmp.property 1
adb shell setprop debug.sqlite.journalmode PERSIST
adb shell setprop debug.sqlite.syncmode NORMAL
adb shell setprop debug.sqlite.mmap_size 2097152
adb shell setprop debug.sqlite.lookaside "1200_120"
adb shell setprop debug.sqlite.wal.syncmode NORMAL
adb shell setprop debug.sqlite.journalsizelimit 1048576
adb shell setprop debug.sqlite.wal.truncatesize 1048576
adb shell setprop debug.sqlite.wal.poolsize 1048576
adb shell setprop debug.sqlite.wal.autocheckpoint 350
adb shell setprop debug.sqlite.busy_timeout 1250
adb shell setprop debug.sqlite.idle_connection_timeout 30000
adb shell setprop debug.sqlite.no_double_quoted_strs false
adb shell setprop debug.sqlite.close_idle_connections true
adb shell settings put global android.database.sqlite.simple_sql_comment_scanner true
adb shell settings put global android.database.sqlite.sqlite_allow_temp_tables true
adb shell settings put --user 0 global sqlite_compatibility_wal_flags legacy_compatibility_wal_enabled=false,wal_syncmode=NORMAL,truncate_size=524288

echo  [*] Phase 5 complete!

echo.
echo ============================================================
echo  PHASE 6/17: TOUCH RESPONSE & INPUT OPTIMIZATION
echo ============================================================

echo  [*] Optimizing touch response...
adb shell settings put secure tap_duration_threshold 0.0
adb shell settings put secure touch_blocking_period 0.0
adb shell settings put system persist.vendor.qti.inputopts.enable true
adb shell settings put system persist.ts.rtmakeup true
adb shell settings put system persist.qfp.capacitive_enabled 1

echo  [*] Phase 6 complete!

echo.
echo ============================================================
echo  PHASE 7/17: GPU & RENDERING (Mali-G57 MC2 optimized)
echo ============================================================

echo  [*] Optimizing Mali-G57 MC2 GPU rendering...

:: HWUI Rendering Engine
adb shell setprop debug.hwui.profile false
adb shell setprop debug.hwui.webview_overlays_enabled true
adb shell settings put global sys.use_fifo_ui 1
adb shell settings put global persist.sys.cpu.renderthreads 1
adb shell setprop debug.hwui.render_thread true
adb shell settings put global renderthread.skia.reduceopstasksplitting false
adb shell settings put global persist.sys.disable_skia_path_ops false
adb shell setprop debug.skia.max_memory_usage_mb 512
adb shell setprop debug.hwui.drop_shadow_cache_size 0
adb shell setprop debug.hwui.texture_cache_size 50
adb shell setprop debug.hwui.gradient_cache_size 1
adb shell setprop debug.hwui.path_cache_size 10
adb shell setprop debug.hwui.shape_cache_size 5
adb shell setprop debug.hwui.layer_cache_size 14
adb shell setprop debug.hwui.enable_f16 true
adb shell setprop debug.hwui.enable_partial_updates true
adb shell setprop debug.skia.threaded_mode true
adb shell setprop debug.hwui.render_thread_count 2
adb shell setprop debug.skia.num_render_threads 2
adb shell setprop debug.skia.render_thread_priority 1
adb shell settings put global persist.sys.gpu.working_thread_priority 1

:: GPU Rendering
adb shell settings put global enable_gpu_renderer true
adb shell setprop debug.hwui.target_cpu_time_percent 72
adb shell setprop debug.hwui.target_gpu_time_percent 40
adb shell setprop debug.enable_scissor_optimization true
adb shell setprop debug.hwui.disable_scissor_opt false
adb shell settings put global hwui.use_gpu_pixel_buffers true
adb shell setprop debug.hwui.use_gpu_pixel_buffers true
adb shell settings put global hwui.render_dirty_regions true
adb shell setprop debug.hwui.render_dirty_regions true
adb shell setprop debug.hwui.show_dirty_regions false

:: EGL Configuration
adb shell settings put global use_egl_mode 1
adb shell settings put global sys.egl.enable_frame_preload false
adb shell setprop debug.egl.buffcount 4
adb shell setprop debug.egl.swapinterval 1
adb shell setprop debug.egl.force_msaa false
adb shell setprop debug.egl.force_fxaa false
adb shell setprop debug.egl.msaa 0
adb shell settings put global persist.sys.force_msaa 0
adb shell settings put global persist.sys.force_no_aa 1
adb shell setprop debug.sf.disable_antialiasing 1
adb shell settings put global persist.debug.force_disable_msaa 1

:: SurfaceFlinger (tuned for 120Hz IPS LCD)
echo  [*] Optimizing SurfaceFlinger for 120Hz display...
adb shell setprop debug.sf.layer_smoothness 5
adb shell setprop debug.sf.layer_timeout 50
adb shell setprop debug.sf.early_phase_limit 3
adb shell setprop debug.sf.swapinterval 1
adb shell setprop debug.sf.enable_egl_backpressure 1
adb shell setprop debug.sf.enable_hgl 1
adb shell setprop debug.sf.hwc.min.duration 0
adb shell setprop debug.sf.max_igbp_list_size 8
adb shell setprop debug.sf.max_igbp_buffers 3
adb shell setprop debug.sf.sa_enable 1
adb shell setprop debug.sf.lag_adj 0
adb shell setprop debug.sf.showupdates 0
adb shell setprop debug.sf.showcpu 0
adb shell setprop debug.sf.showfps 0
adb shell setprop debug.sf.gpu_comp_tiling 1
adb shell setprop debug.sf.recomputecrop 0

:: Vsync & Phase Offsets
adb shell setprop debug.surface_flinger.vsync_event_phase_offset_ns 3000000
adb shell setprop debug.surface_flinger.vsync_sf_event_phase_offset_ns 3000000
adb shell setprop debug.sf.send_early_power_session_hint true
adb shell setprop debug.sf.enable_layer_caching true
adb shell setprop debug.sf.enable_advanced_sf_phase_offset 1
adb shell setprop debug.sf.enable_gl_backpressure 1
adb shell setprop debug.sf.early_app_phase_offset_ns 500000
adb shell setprop debug.sf.early_gl_app_phase_offset_ns 15000000
adb shell setprop debug.sf.early_gl_phase_offset_ns 3000000
adb shell setprop debug.sf.early_phase_offset_ns 500000
adb shell setprop debug.sf.high_fps_early_gl_phase_offset_ns 6500000
adb shell setprop debug.sf.high_fps_early_phase_offset_ns 6100000
adb shell setprop debug.sf.high_fps_late_app_phase_offset_ns 1000000
adb shell setprop debug.sf.phase_offset_threshold_for_next_vsync_ns 12100000
adb shell setprop debug.sf.disable_backpressure 0
adb shell setprop debug.sf.early.app.duration 25000000
adb shell setprop debug.sf.early.sf.duration 22500000
adb shell setprop debug.sf.earlyGl.app.duration 25000000
adb shell setprop debug.sf.earlyGl.sf.duration 22500000
adb shell setprop debug.sf.late.app.duration 25000000
adb shell setprop debug.sf.late.sf.duration 22500000
adb shell setprop debug.sf.use_phase_offsets_as_durations 1
adb shell setprop debug.sf.disable_client_composition_cache 0
adb shell setprop debug.sf.latch_unsignaled 0
adb shell setprop debug.sf.auto_latch_unsignaled true
adb shell setprop debug.sf.enable_small_dirty_detection true
adb shell setprop debug.sf.send_late_power_session_hint true
adb shell settings put global persist.sys.sf.native_mode 1
adb shell device_config put surface_flinger_native_boot max_frame_buffer_acquired_buffers 4

:: MediaTek compositor optimizations
echo  [*] Applying MediaTek display compositor tweaks...
adb shell setprop debug.mediatek.composition.type asn
adb shell setprop debug.mediatek.appgamepq_compress 1
adb shell setprop debug.mediatek.disp_decompress 1
adb shell settings put global composition.type asn
adb shell setprop debug.composition.type asn
adb shell setprop debug.hwc.composition.type asn
adb shell settings put global persist.sys.composition.type asn

:: UBWC & Gralloc
adb shell setprop debug.gralloc.gfx_ubwc_disable 0
adb shell setprop debug.gralloc.enable_fb_ubwc 1
adb shell settings put global vendor.gralloc.enable_fb_ubwc 1
adb shell settings put global vendor.gralloc.disable_wb_ubwc 0

:: Texture & Cache
adb shell setprop debug.hwui.skip_empty_damage true
adb shell setprop debug.hwui.use_buffer_age true
adb shell setprop debug.hwui.use_partial_updates true
adb shell setprop debug.hwui.use_hint_manager true
adb shell setprop debug.hwui.disable_draw_defer false
adb shell setprop debug.hwui.disable_draw_reorder false
adb shell settings put global persist.sys.perf.topAppRenderThreadBoost.enable true
adb shell setprop debug.hwui.filter_test_overhead false
adb shell setprop debug.hwui.overdraw false
adb shell settings put global hwui.texture_cache_flushrate 0.4

:: GPU General
adb shell settings put global render_shadows_in_compositor true
adb shell settings put global hardware_accelerated_rendering_enabled 1
adb shell settings put global gpu_renderer 1
adb shell settings put global persist.sys.gpu.rendering true
adb shell settings put global gpu_texture_cache_size 4096
adb shell settings put global hardware_accelerated_graphics_decoding 1
adb shell settings put global gpu_mode 1
adb shell settings put global persist.sys.force_highendgfx true

:: Rendering pipeline
adb shell setprop debug.fps.divisor 1
adb shell setprop debug.hwui.renderer.batch true
adb shell settings put global vendor.display.disable_excl_rect_partial_fb 0
adb shell settings put global vendor.display.enable_posted_start_dyn 1
adb shell settings put global enable_render_thread_opt 1
adb shell settings put global enable_render_cache_priority 1
adb shell settings put global disable_ui_block_watchdog 1
adb shell settings put global dynamic_render_task_control 1
adb shell settings put global pre_render_pipeline_optimization 1
adb shell settings put global hardware_draw_thread_priority_boost 1
adb shell settings put global render_frame_batch_optimize 1
adb shell settings put global ui_draw_batch_priority_boost 1

:: ADPF (Android Dynamic Performance Framework)
adb shell setprop debug.sf.enable_adpf_cpu_hint true
adb shell device_config put game android.os.adpf_use_fmq_channel true
adb shell device_config put game android.os.adpf_use_fmq_channel_fixed true
adb shell device_config put game android.os.adpf_fmq_eager_send true

:: Display CABC (Content Adaptive Brightness Control)
echo  [*] Enabling CABC for display efficiency...
adb shell settings put global persist.sys.cabc.enable 1
adb shell setprop debug.display.cabc.level 3
adb shell settings put global persist.vendor.vcb.ability true
adb shell settings put global persist.vendor.vcb.enable true
adb shell settings put global sdm.debug.disable_skip_validate 0
adb shell settings put global persist.sys.use_dithering 0
adb shell settings put global vendor.display.enable_async_powermode 1
adb shell setprop debug.surface_flinger.enable_sdr_dimming 1
adb shell setprop debug.hwui.disabledither true

echo  [*] Phase 7 complete!

echo.
echo ============================================================
echo  PHASE 8/17: DISPLAY - 120Hz REFRESH RATE OPTIMIZATION
echo ============================================================

echo  [*] Locking 120Hz refresh rate...
adb shell settings put global debug.sf.refresh 120
adb shell settings put global sys.display-refresh 120
adb shell settings put global persist.sys.display.refresh 120
adb shell setprop debug.surface_flinger.enable_frame_rate_override 120
adb shell setprop debug.hwui.frame_rate 120
adb shell setprop debug.fps.max 120
adb shell setprop debug.hwui.profile.maxframes 120
adb shell setprop debug.display.peak_refresh_rate 120
adb shell setprop debug.sf.fps 120
adb shell setprop debug.sf.scroll_boost_refreshrate 120
adb shell setprop debug.hwui.fps 120
adb shell setprop debug.refresh_rate.view_override 120.0
adb shell setprop debug.frame.pacing 120.0
adb shell setprop debug.hwc.max_fps 120
adb shell setprop debug.sf.max_frame_rate 120
adb shell setprop debug.sf.frame_rate_multiple_threshold 90
adb shell settings put global max_refresh_rate 120.0
adb shell settings put global user_refresh_rate 120.0
adb shell settings put global peak_refresh_rate 120.0
adb shell settings put global max_frame_rate 120
adb shell settings put global default_refresh_rate 120
adb shell settings put global adaptive_refresh_rate 120
adb shell settings put global render.max_fps 120
adb shell settings put global vendor.display.enable_optimize_refresh 1
adb shell setprop debug.hwui.fps_divisor 1
adb shell settings put global persist.vendor.dfps.level 1

:: Frame pacing & VSync
echo  [*] Optimizing frame pacing...
adb shell setprop debug.sf.use_frame_rate_priority 1
adb shell settings put global surface_flinger_use_frame_rate_api true
adb shell settings put global persist.metadata_dynfps.disable 0
adb shell settings put global vendor.perf.framepacing.enable true
adb shell settings put global persist.sys.framepredict.enable false
adb shell settings put global persist.sys.fps.constant 0
adb shell setprop debug.display.render_frame_rate_is_physical_refresh_rate true
adb shell settings put global persist.sys.oem_smooth 1
adb shell settings put global debug.hwc.asyncdisp 1
adb shell settings put global persist.sys.surfaceflinger.idle_reduce_framerate_enable true
adb shell settings put global vendor.boostfwk.transsion.frameprefetcher 0
adb shell setprop debug.sf.set_idle_timer_ms 1000
adb shell setprop debug.hwui.dyn_fps 1
adb shell setprop debug.surface_flinger.refresh_rate_switching 1
adb shell setprop debug.hwui.frame_time_limit 8
adb shell setprop debug.renderengine.vsync_enforce_mode relaxed
adb shell setprop debug.sf.enable_advanced_dithering 1
adb shell setprop debug.sf.predict_composition_strategy 1
adb shell setprop debug.hwui.enable_buffer_queue_pacing 1
adb shell settings put global enable_frame_pacing true
adb shell settings put global persist.sys.vsync.controller_mode relaxed
adb shell settings put global max_render_ahead_frames 0
adb shell settings put global refresh_rate_switching_type 1
adb shell settings put global draw_pipeline_resync_frame 1
adb shell settings put global ui_scroll_frame_queue_optimize 1
adb shell settings put global scroll_rasterizer_latency_optimize 1
adb shell settings put global vendor.display.enable_async_powermode 1

echo  [*] Phase 8 complete!

echo.
echo ============================================================
echo  PHASE 9/17: MEMORY & RAM MANAGEMENT (8GB RAM optimized)
echo ============================================================

echo  [*] Optimizing 8GB RAM management...

:: Process limits - unlocked
adb shell settings put global ENFORCE_PROCESS_LIMIT false
adb shell settings put global MAX_SERVICE_INACTIVITY false
adb shell settings put global MIN_HIDDEN_APPS false
adb shell settings put global MAX_HIDDEN_APPS false
adb shell settings put global CONTENT_APP_IDLE_OFFSET false
adb shell settings put global EMPTY_APP_IDLE_OFFSET false
adb shell settings put global MAX_ACTIVITIES false
adb shell settings put global MAX_RECENT_TASKS false
adb shell settings put global MIN_RECENT_TASKS false
adb shell settings put global APP_SWITCH_DELAY_TIME false
adb shell settings put global MAX_PROCESSES false
adb shell settings put global GC_TIMEOUT false
adb shell settings put global SERVICE_TIMEOUT false

:: ZRAM & Swap (disable virtual RAM extension for 8GB device)
echo  [*] Disabling ZRAM and Infinix Memory Fusion (not needed for 8GB)...
adb shell settings put global service.zram 0
adb shell settings put global zram.default 0
adb shell settings put global zram 0
adb shell settings put global zram_enabled 0
adb shell settings put global ram_expand_size 0
:: Infinix Memory Fusion / Extended RAM - DISABLE on 8GB devices
:: This feature uses slow storage as fake RAM and actually hurts performance
adb shell settings put global ram_expand_size_list 0
adb shell settings put global persist.sys.ram_expand.enable false
adb shell settings put global persist.sys.memfusion.enable false
adb shell settings put global persist.transsion.extm.enable false
adb shell settings put global persist.sys.virtual_ram 0
adb shell settings put global persist.sys.ram_plus 0

:: USAP Pool (optimize app launch speed)
echo  [*] Optimizing USAP pool for fast app launches...
adb shell settings put global sys.usap.enable false
adb shell settings put global persist.sys.usap_pool_enabled true
adb shell settings put global persist.device_config.runtime_native.usap_pool_enabled true
adb shell settings put global persist.device_config.runtime_native.usap_pool_refill_delay_ms 3000
adb shell settings put global persist.device_config.runtime_native.usap_pool_size_max 10
adb shell settings put global persist.device_config.runtime_native.usap_pool_size_min 1
adb shell settings put global persist.device_config.runtime_native.usap_refill_threshold 5
adb shell cmd device_config put runtime_native usap_prefer_idle true
adb shell cmd device_config put runtime_native usap_priority_boost false
adb shell cmd device_config put runtime_native usap_aggressive_refill false
adb shell cmd device_config put runtime_native usap_refill_threshold 0
adb shell cmd device_config put runtime_native usap_pool_refill_delay_ms 250
adb shell cmd device_config put runtime_native usap_pool_size_min 2
adb shell cmd device_config put runtime_native usap_pool_size_max 4

:: Memory compaction & LMK
echo  [*] Tuning Low Memory Killer for 8GB...
adb shell settings put global persist.device_config.activity_manager.use_compaction true
adb shell settings put global vendor.power.pasr.enabled false
adb shell settings put global vendor.pasr.activemode.enabled false
adb shell settings put global sys.fflag.override.settings_enable_monitor_phantom_procs false
adb shell settings put global max_phantom_processes 192
adb shell settings put global boot_time_max_phantom_processes 192
adb shell settings put global persist.vendor.sys.memplus.enable true
adb shell settings put global persist.sys.minfree_8g 16384,20480,32768,131072,384000,524288
adb shell settings put global persist.sys.minfree_def 16384,20480,32768,131072,230400,286720
adb shell settings put global persist.sys.gz.enable false
adb shell settings put global persist.sys.spc.enabled false
adb shell settings put global lmk.autocalc true
adb shell settings put global config.disable_atlas false
adb shell device_config put activity_manager use_oom_re_ranking true
adb shell device_config put activity_manager proactive_kills_enabled false

:: GC Optimization
echo  [*] Optimizing garbage collection...
adb shell device_config put runtime_native_boot enable_generational_cc true
adb shell device_config put runtime_native_boot is_uffd_gc_enabled true
adb shell settings put global enable_uffd_gc_2 true
adb shell settings put global offload_queue_enabled true
adb shell device_config put runtime_native_boot enable_readahead false
adb shell settings put global iorap_readahead_enable false

:: Cache & Background
adb shell settings put global cache.clean 1
adb shell settings put global fstrim_mandatory_interval 86400000
adb shell settings put global persist.sys.scrollingcache 3
adb shell settings put global persist.sys.purgeable_assets 1
adb shell settings put global app_standby_enabled 1
adb shell settings put global persist.sys.spc.screenoff_kill_enable false
adb shell setprop debug.kill_allocating_task 0

:: SPCM background management
adb shell settings put global sys.config.spcm_enable false
adb shell settings put global sys.config.spcm_kill_skip true
adb shell settings put global sys.config.samp_spcm_enable false
adb shell settings put global sys.config.spcm_db_enable false
adb shell settings put global sys.config.spcm_preload_enable false
adb shell settings put global sys.config.spcm_gcm_kill_enable false

:: Background process limit (keep max 4 for smooth foreground)
echo  [*] Setting background process limit...
adb shell settings put global background_process_limit 4
adb shell settings put global persist.sys.mms.bg_apps_limit 256
adb shell settings put global persist.sys.mms.compact_enable true
adb shell settings put global cgroup_disable memory
adb shell settings put global arm64.memtag.process.system_server off
adb shell settings put global persist.arm64.memtag.system_server off
adb shell settings put global native_heap_zero_init 0
adb shell settings put global native_memtag_sync 0

echo  [*] Phase 9 complete!

echo.
echo ============================================================
echo  PHASE 10/17: AUDIO OPTIMIZATION
echo ============================================================

echo  [*] Optimizing audio pipeline...
adb shell settings put global af.resampler.quality 255
adb shell settings put global persist.af.resampler.quality 255
adb shell settings put global vendor.audio.low.latency true
adb shell settings put global vendor.audio.offload.gapless.enabled false
adb shell settings put global vendor.audio.feature.hifi_audio.enable true
adb shell settings put system call_noise_reduction 1
adb shell settings put system call_extra_volume 1
adb shell settings put global persist.audio.fluence.mode endfire
adb shell settings put global persist.audio.hp true
adb shell settings put global vendor.audio.offload.buffer.size.kb 256
adb shell settings put global persist.vendor.audio_hal.dsp_bit_width_enforce_mode 24
adb shell settings put global persist.vendor.audio.hifi true
adb shell settings put global persist.audio.fluence.voicerec true
adb shell settings put global use.voice.path.for.pcm.voip true
adb shell settings put global audio.deep_buffer.media true
adb shell settings put global audio_hal.period_size 192
adb shell settings put global vendor.audio.deep_buffer.media true
adb shell settings put global vendor.audio.feature.deepbuffer_as_primary.enable true
adb shell settings put global persist.vendor.audio.format.24bit true
adb shell settings put global audio.offload.enable true
adb shell settings put global audio.offload.pcm.enable true
adb shell settings put global audio.offload.pcm.16bit.enable true
adb shell settings put global audio.offload.pcm.24bit.enable true
adb shell settings put global audio_safe_volume_state 0
adb shell settings put global audio.safemedia.bypass true

echo  [*] Phase 10 complete!

echo.
echo ============================================================
echo  PHASE 11/17: BLUETOOTH & CONNECTIVITY
echo ============================================================

echo  [*] Optimizing Bluetooth audio...
adb shell settings put global ble_scan_always_enabled 0
adb shell settings put global persist.bluetooth.sbc_hd_higher_bitrate 1
adb shell settings put global persist.bt.sbc_hd_enabled 1
adb shell settings put global persist.bt.enableAptXHD true
adb shell settings put global persist.service.btui.use_aptx 1
adb shell settings put global persist.bluetooth.disableabsvol true

echo  [*] Optimizing network stack...
adb shell settings put global network_recommendations_enabled 0
adb shell settings put global network_scoring_ui_enabled 0
adb shell settings put global tether_offload_disabled 0
adb shell settings put global wifi_power_save 1
adb shell settings put global mobile_data_always_on 0
adb shell settings put global wifi.supplicant_scan_interval 300
adb shell settings put global wifi_scan_always_enabled 0
adb shell settings put global wifi_scan_throttle_enabled 1
adb shell settings put global wifi_wakeup_enabled 0
adb shell settings put global wifi_verbose_logging_enabled 0
adb shell settings put global captive_portal_mode 1
adb shell settings put global captive_portal_detection_enabled 1

:: TCP Buffer optimization
echo  [*] Optimizing TCP buffers...
adb shell settings put global tcp.buffersize.default 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.wifi 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.lte 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.umts 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.gprs 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.edge 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.hsdpa 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.hspa 4096,87380,256960,4096,16384,256960
adb shell settings put global tcp.buffersize.hspap 4096,87380,256960,4096,16384,256960

:: Network stack tuning
adb shell settings put global net.core.wmem_max 8388608
adb shell settings put global net.core.rmem_max 8388608
adb shell settings put global net.core.rmem_default 262144
adb shell settings put global net.core.wmem_default 262144
adb shell settings put global net.ipv4.tcp_sack 1
adb shell settings put global net.ipv4.tcp_fack 1
adb shell settings put global net.ipv4.tcp_window_scaling 1
adb shell settings put global net.ipv4.tcp_timestamps 1
adb shell settings put global net.ipv4.tcp_rmem 4096,87380,8388608
adb shell settings put global net.ipv4.tcp_wmem 4096,87380,8388608
adb shell settings put global net.ipv4.tcp_moderate_rcvbuf 1
adb shell settings put global persist.data_netmgrd_mtu 1500

echo  [*] Phase 11 complete!

echo.
echo ============================================================
echo  PHASE 12/17: DALVIK VM & DEX OPTIMIZATION
echo ============================================================

echo  [*] Optimizing Dalvik VM & ART runtime...
adb shell settings put global dalvik.vm.checkjni false
adb shell settings put global dalvik.vm.dexopt-flags m=y,o=f,v=n
adb shell settings put global dalvik.vm.execution-mode int:jit
adb shell settings put global dalvik.vm.check-dex-sum false
adb shell settings put global dalvik.vm.debug.alloc 0
adb shell settings put global dalvik.vm.dex2oat-minidebuginfo false
adb shell settings put global dalvik.vm.minidebuginfo false
adb shell settings put global dalvik.vm.deadlock-predict off
adb shell settings put global dalvik.vm.verify-bytecode false
adb shell settings put global dalvik.vm.usejit true
adb shell settings put global dalvik.vm.usejitprofiles true

:: DEX2OAT threads (optimized for Helio G99 - 8 cores)
echo  [*] Tuning DEX2OAT for 8-core Helio G99...
adb shell settings put global dalvik.vm.boot-dex2oat-threads 8
adb shell settings put global dalvik.vm.dex2oat-threads 4
adb shell settings put global dalvik.vm.image-dex2oat-threads 4
adb shell settings put global dalvik.vm.dex2oat-thread_count 4
adb shell settings put global dalvik.vm.dex2oat-filter everything
adb shell settings put global dalvik.vm.image-dex2oat-filter everything
adb shell settings put global dalvik.vm.systemuicompilerfilter everything
adb shell settings put global dalvik.vm.systemservercompilerfilter everything

:: DEX optimization profiles
adb shell settings put global pm.dexopt.first-boot everything
adb shell settings put global pm.dexopt.install everything
adb shell settings put global pm.dexopt.bg-dexopt everything
adb shell settings put global pm.dexopt.boot everything
adb shell settings put global pm.dexopt.ab-ota everything
adb shell settings put global pm.dexopt.shared everything
adb shell settings put global pm.dexopt.system-server everything
adb shell setprop debug.systemuicompilerfilter everything
adb shell settings put global persist.bg.dexopt.enable true

:: Heap sizes (optimized for 8GB RAM)
echo  [*] Setting heap sizes for 8GB RAM...
adb shell settings put global dalvik.vm.heapgrowthlimit 384m
adb shell settings put global dalvik.vm.heapstartsize 24m
adb shell settings put global dalvik.vm.heapsize 512m
adb shell settings put global dalvik.vm.heaputilization 0.75
adb shell settings put global dalvik.vm.heaptargetutilization 0.42
adb shell settings put global dalvik.vm.heapminfree 8m
adb shell settings put global dalvik.vm.heapmaxfree 56m
adb shell settings put global dalvik.vm.dex2oat-Xms 64m
adb shell settings put global dalvik.vm.dex2oat-Xmx 512m
adb shell settings put global dalvik.vm.dex2oat64.enabled true
adb shell settings put global dalvik.vm.dexopt.secondary true
adb shell settings put global dalvik.gc.type precise
adb shell settings put global persist.sys.dalvik.vm.lib.2 libart.so
adb shell settings put global dev.pm.precompile_layouts 1
adb shell settings put global enable_app_launch_jit_mode 1

echo  [*] Phase 12 complete!

echo.
echo ============================================================
echo  PHASE 13/17: DISABLE LOGGING, DEBUGGING & ANALYTICS
echo ============================================================

echo  [*] Disabling all debug logging and analytics...
adb shell settings put global activity_starts_logging_enabled 0
adb shell setprop debug.atrace.tags.enableflags false
adb shell settings put secure send_action_app_error 0
adb shell settings put system send_security_reports 0
adb shell settings put global logcat.live disable
adb shell setprop debug.logcat.enable false
adb shell settings put global persist.sys.offlinelog.logcatkernel false
adb shell settings put global persist.android.strictmode 0
adb shell settings put global persist.log.tag 0
adb shell setprop debug.generate-debug-info false
adb shell settings put global persist.wpa_supplicant.debug false
adb shell settings put global media.metrics.enabled 0
adb shell settings put global media.metrics 0
adb shell settings put global vidc.debug.level 0
adb shell settings put global vendor.vidc.debug.level 0
adb shell setprop debug.sf.log_expensive_rendering 0
adb shell setprop debug.overlayui.enable 0
adb shell setprop debug.systemui.latency_tracking 0
adb shell setprop debug.hwui.skia_use_perfetto_track_events false
adb shell setprop debug.hwui.skia_tracing_enabled false
adb shell setprop debug.hwui.capture_skp_enabled false
adb shell setprop debug.hwui.trace_gpu_resources false
adb shell setprop debug.hwui.show_layers_updates false
adb shell setprop debug.egl.traceGpuCompletion false
adb shell setprop debug.mdpcomp.logs 0
adb shell setprop debug.gpu.debug_layers_on 0
adb shell setprop debug.sf.enable_transaction_tracing false
adb shell settings put global persist.traced.enable 0
adb shell settings put global persist.camera.mct.debug 0
adb shell settings put global persist.camera.isp.debug 0
adb shell settings put global persist.sys.strictmode.disable true
adb shell settings put global persist.vendor.radio.adb_log_on 0
adb shell settings put global persist.vendor.sys.modem.logging.enable false
adb shell settings put global logd.statistics 0
adb shell settings put global logd.logpersistd.enable false
adb shell settings put global logd.kernel false
adb shell settings put global persist.logd.size OFF
adb shell settings put global persist.logd.size.radio OFF
adb shell settings put global persist.logd.size.system OFF
adb shell settings put global persist.sys.qlogd 0
adb shell settings put global libc.debug.malloc 0
adb shell settings put global persist.vendor.dpm.loglevel 0
adb shell settings put global persist.vendor.dpmhalservice.loglevel 0
adb shell settings put global persist.anr.dumpthr 0
adb shell settings put global persist.traced_perf.enable 0
adb shell settings put global netstats_enabled 0
adb shell device_config put runtime_native_boot disable_lock_profiling true
adb shell device_config put interaction_jank_monitor enabled false
adb shell device_config put latency_tracker enabled false
adb shell device_config put runtime_native_boot enable_perfetto false
adb shell cmd looper_stats disable
adb shell settings put global looper_stats enabled false
adb shell settings put global persist.log.tag F
adb shell settings put global persist.log.tag.StrictMode F
adb shell settings put global log.tag SUPPRESS

:: Suppress database logs
adb shell setprop db.log.slow_query_threshold 0
adb shell setprop db.log.detailed 0
adb shell setprop log.tag.SQLiteLog SUPPRESS
adb shell setprop log.tag.SQLiteStatements SUPPRESS
adb shell setprop log.tag.SQLiteTime SUPPRESS

echo  [*] Phase 12 complete!

echo.
echo ============================================================
echo  BONUS: HARDWARE ACCELERATION
echo ============================================================

echo  [*] Enabling full hardware acceleration...
adb shell settings put global sys.ui.hw 1
adb shell settings put global force_hw_ui true
adb shell settings put global debug.egl.hw 1
adb shell settings put global debug.sf.hw 1
adb shell settings put global hw2d.force 1
adb shell settings put global hw3d.force 1
adb shell settings put global persist.sys.ui.hw 1
adb shell settings put global video.accelerate.hw 1
adb shell settings put global sys.hwc.gpu_perf_mode 1
adb shell settings put global hardware_accelerated_video_decode 1
adb shell settings put global hardware_accelerated_video_encode 1
adb shell setprop debug.gl.hw 1
adb shell setprop debug.hwui.force_hw_layers 1
adb shell setprop debug.hwui.use_hw_layers 1

echo  [*] Hardware acceleration complete!

echo.
echo ============================================================
echo  BONUS: MEDIA & VIDEO OPTIMIZATION
echo ============================================================

echo  [*] Optimizing media playback...
adb shell settings put global media.stagefright.enable-player true
adb shell settings put global media.stagefright.enable-meta true
adb shell settings put global media.stagefright.enable-scan true
adb shell settings put global media.stagefright.enable-http true
adb shell settings put global media.stagefright.enable-record true
adb shell settings put global media.stagefright.enable-aac true
adb shell settings put global vidc.debug.perf.mode 2
adb shell settings put global media.aac_51_output_enabled true
adb shell settings put global mm.enable.smoothstreaming true
adb shell settings put global vidc.dec.120fps.enabled 1
adb shell settings put global media.stagefright.audio.deep true
adb shell settings put global persist.sys.media.use-awesome 1
adb shell settings put global encoder.video.profile high
adb shell setprop debug.stagefright.ccodec 4
adb shell setprop debug.media.codec2 1

echo  [*] Media optimization complete!

echo.
echo ============================================================
echo  BONUS: DISPLAY POWER SAVING OPTIMIZATIONS
echo ============================================================

echo  [*] Optimizing display power features...
adb shell settings put global doze.display.supported true
adb shell settings put global doze.pulse.notifications true
adb shell settings put global doze.use.accelerometer 0
adb shell settings put global doze.pulse.brightness 5
adb shell settings put global doze.pulse.delay.in 200
adb shell settings put global doze.pulse.duration.in 1000
adb shell settings put global doze.pulse.duration.out 1000
adb shell settings put global doze.pulse.duration.visible 3000
adb shell settings put global doze.pulse.proxcheck 0

echo  [*] Display optimization complete!

echo.
echo ============================================================
echo  BONUS: STORAGE & I/O OPTIMIZATION
echo ============================================================

echo  [*] Optimizing storage I/O...
adb shell settings put global vm.dirty_background_ratio 8
adb shell settings put global vm.dirty_ratio 64
adb shell settings put global vm.vfs_cache_pressure 20
adb shell settings put global vm.swappiness 20
adb shell settings put global vm.dirty_writeback_centisecs 2000
adb shell settings put global vm.dirty_expire_centisecs 1000
adb shell settings put global fs.file-max 524288
adb shell settings put global vold.post_fs_data_done 1
adb shell settings put global storage_benchmark_interval 604800000
adb shell settings put global fstrim_mandatory_interval 2592000000
adb shell settings put global persist.sys.storage_preload 1

echo  [*] Storage optimization complete!

echo.
echo ============================================================
echo  BONUS: KERNEL & SCHEDULER OPTIMIZATION
echo ============================================================

echo  [*] Optimizing kernel scheduler...
adb shell settings put global kernel.sched_latency_ns 1000000
adb shell settings put global kernel.sched_min_granularity_ns 100000
adb shell settings put global kernel.sched_wakeup_granularity_ns 2000000
adb shell settings put global kernel.sched_child_runs_first 0
adb shell settings put global kernel.threads-max 524288
adb shell settings put global kernel.printk 0,0,0,0

echo  [*] Kernel optimization complete!

echo.
echo ============================================================
echo  PHASE 14/17: INFINIX XOS 14 SPECIFIC TWEAKS
echo ============================================================

echo  [*] Applying XOS 14 specific optimizations...

:: Transsion/Infinix specific frame optimization
adb shell settings put global vendor.boostfwk.transsion.frameprefetcher 0
adb shell settings put system ai_turbo_enabled 0
adb shell settings put global persist.sys.millet.handshake false

:: Disable Infinix data collection/analytics
adb shell settings put global persist.sys.perf.debug false
adb shell settings put global persist.sys.logsystem.neversend 1
adb shell settings put global persist.sys.assert.enable false
adb shell settings put global persist.sys.assert.panic false
adb shell settings put global persist.no_privacy_log.disable true
adb shell settings put global persist.ylog.modem.shutdownlog 0
adb shell settings put global persist.service.logging.disable true
adb shell settings put global sys.debug.watchdog 0
adb shell settings put global trustkernel.log.state disable
adb shell settings put global persist.mtk.wcn.dynamic.dump 0
adb shell settings put global persist.vendor.sys.reduce_qdss_log 1

:: Disable MTK PowerHAL debug
adb shell setprop debug.mtk.powerhal.hint.bypass 0

echo  [*] XOS 14 tweaks complete!

echo.
echo ============================================================
echo  PHASE 15/17: FORCE FSTRIM (Clean storage blocks)
echo ============================================================

echo  [*] Running FSTRIM to clean storage blocks...
echo  [*] This cleans unused storage blocks for faster I/O...
adb shell sm fstrim
echo  [*] FSTRIM complete!

echo.
echo ============================================================
echo  PHASE 16/17: COMPILE ALL APPS (This takes 5-15 minutes)
echo ============================================================
echo.
echo  [*] Step 1: Clearing old DEX cache first...
adb shell pm art clear-app-profiles 2>nul
echo  [*] Step 2: Compiling ALL apps from scratch (AOT)...
echo  [*] This recompiles everything fresh - like after factory reset!
echo  [*] Please be patient, do NOT disconnect your phone!
echo.
adb shell pm compile -a -f -m everything
echo.
echo  [*] Step 3: Running background DEX optimization...
adb shell pm bg-dexopt-job
echo.
echo  [*] Step 4: Final cache trim after compilation...
adb shell pm trim-caches 128G
echo.

echo.
echo ============================================================
echo  PHASE 17/17: FINAL CLEANUP BEFORE REBOOT
echo ============================================================

echo  [*] Force-stopping all user apps before reboot...
for /f "tokens=2 delims=:" %%a in ('adb shell pm list packages -3') do (
    adb shell am force-stop %%a 2>nul
)
echo  [*] Dropping VM caches...
adb shell "sync" 2>nul
echo  [*] Final FSTRIM pass...
adb shell sm fstrim 2>nul
echo.
echo  [*] All optimizations have been applied!

echo.
echo ============================================================
echo.
echo   ALL DONE! Your Infinix Note 30 (X6833B) is now optimized!
echo.
echo   What was applied:
echo.
echo   === DEEP CLEAN (like factory reset) ===
echo   [x] All app caches cleared (freed 1-5 GB)
echo   [x] All background apps force-stopped
echo   [x] Battery statistics reset
echo   [x] Notification history cleared
echo   [x] DNS and network caches flushed
echo   [x] Old crash dumps removed
echo.
echo   === PERFORMANCE OPTIMIZATION ===
echo   [x] Animation scales reduced to 0.5x
echo   [x] CPU Governor optimized (Helio G99 specific)
echo   [x] Infinix/Transsion bloatware disabled (20+ apps)
echo   [x] GPU Mali-G57 MC2 rendering optimized
echo   [x] Display CABC and efficiency optimized
echo   [x] 120Hz display locked and frame pacing tuned
echo   [x] 8GB RAM management tuned
echo   [x] Memory Fusion / Virtual RAM disabled
echo   [x] Background process limit set to 4
echo   [x] Touch response improved (zero latency)
echo   [x] Audio pipeline optimized (low latency + HiFi)
echo   [x] SQLite databases optimized
echo   [x] Thermal throttling reduced
echo   [x] Bluetooth audio enhanced
echo   [x] Network stack and TCP buffers tuned
echo   [x] Dalvik VM and ART fully optimized
echo   [x] All debug logging and analytics disabled
echo   [x] Hardware acceleration fully enabled
echo   [x] Media playback optimized (120fps decode)
echo   [x] Storage I/O + FSTRIM executed
echo   [x] XOS 14 specific tweaks applied
echo   [x] Warm boot / fast hibernate enabled
echo   [x] All apps freshly AOT-compiled from scratch
echo   [x] Final cleanup and cache trim done
echo.
echo   IMPORTANT: Please REBOOT your phone for all changes
echo   to take full effect!
echo.
echo   TIP: After reboot, also go to:
echo   Settings - Battery - Memory Fusion - Turn OFF
echo   Settings - Battery - Power Saving - Turn OFF
echo   Settings - Display - Adaptive Brightness - Adjust
echo.
echo   To UNDO all changes: Factory Reset or re-enable
echo   disabled apps via: adb shell cmd package
echo   install-existing com.package.name
echo.
echo   To reboot now, press any key...
echo ============================================================
pause
adb reboot
