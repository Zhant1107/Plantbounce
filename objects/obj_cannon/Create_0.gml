music_id = noone;

if (!audio_is_playing(thm_plt_bnc)) {
    music_id = audio_play_sound(thm_plt_bnc, 0, true);
    audio_sound_gain(music_id, 0.25, 0);
}
ammo = 12;
cleared = 0;
game_over = false;
won = false;
result_delay = 0;
game_set_speed(60, gamespeed_fps);
seed_queue = [0, 1,0,1,0,1,0,1,0,1,0,1];
seed_cursor = 0;
scores = 0;
if (!variable_global_exists("money")) {
    global.money = 0;
}
combo = 0;
bonus_seeds = 0;
stats_ready = false;
total_dirt = 0;
cleared_percent = 0;
level_rewarded = false;
total_dirt = instance_number(obj_dirt);
global.dirt_cleared_count = 0;
cleared_percent = 0;
stats_ready = false;
total_dirt = 0;
cleared_percent = 0;
global.dirt_cleared_count = 0;