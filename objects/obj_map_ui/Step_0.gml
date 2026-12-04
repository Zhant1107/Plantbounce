if (mouse_check_button_pressed(mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    if (_mx > 480 && _mx < 886 && _my > 250 && _my < 330) {
        if (!instance_exists(obj_screentrns)) {
    var _fade = instance_create_depth(
        0, 0, -10000,
        obj_screentrns
    );

    _fade.target_room = rm_lv_1; 
}
    }
    else if (_mx > 480 && _mx < 886 && _my > 400 && _my < 460) {
        if (!instance_exists(obj_screentrns)) {
    var _fade = instance_create_depth(
        0, 0, -10000,
        obj_screentrns
    );

    _fade.target_room = rm_lv_2; 
}
    }
    if (!instance_exists(obj_screentrns)) {
    var _fade = instance_create_depth(
        0, 0, -10000,
        obj_screentrns
    );

    _fade.target_room = rm_title; 
}
}