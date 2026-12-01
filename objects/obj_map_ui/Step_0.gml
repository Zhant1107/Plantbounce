if (mouse_check_button_pressed(mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    if (_mx > 480 && _mx < 886 && _my > 250 && _my < 330) {
        room_goto(Room1);
    }

    if (_mx > 30 && _mx < 180 && _my > 30 && _my < 90) {
        room_goto(rm_title);
    }
    if (_mx > 480 && _mx < 886
    && _my > 250 && _my < 330) {
    room_goto(rm_level_1);
}
if (_mx > 480 && _mx < 886
    && _my > 350 && _my < 430) {
    room_goto(rm_level_2);
}
}