if (mouse_check_button_pressed(mb_left)
    || keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_space)) {
if (!instance_exists(obj_screentrns)) {
    var _fade = instance_create_depth( 0, 0, -10000, obj_screentrns);
    _fade.target_room = rm_map;
    _fade.fading_out = true;
        audio_play_sound(interact_s, 1, false);
}
}