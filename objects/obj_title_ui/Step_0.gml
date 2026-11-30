if (mouse_check_button_pressed(mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    if (_mx > 480 && _mx < 886 && _my > 380 && _my < 470) {
        room_goto(rm_map);
    }
}