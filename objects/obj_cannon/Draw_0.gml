draw_self();
draw_set_color(c_white);
draw_text(20, 125, "Score: " + string(scores));
if (!instance_exists(obj_ball)) {
    var _queue_length = array_length(seed_queue);
    var _next_seed = 0;
    if (_queue_length > 0) {
        _next_seed = seed_queue[seed_cursor mod _queue_length];
    }
    var _shot_speed = 10;
    var _gravity = 0.10;
    image_angle = sin(current_time * 0.10) * 20;
    if (_next_seed == 1) {
        _gravity = 0.20;
        image_angle -= hspeed * 1.5;
    }
    var _vx = lengthdir_x(_shot_speed, image_angle);
    var _vy = lengthdir_y(_shot_speed, image_angle);
    draw_set_color(c_white);
    for (var _i = 1; _i <= 120; _i++) {
        var _time = _i * 0.5;
        var _dotx = x + _vx * _time;
        var _doty = y + _vy * _time
            + 0.5 * _gravity * _time * _time;

        if (collision_circle(_dotx, _doty, 8, obj_dirt, true, true)
            || collision_circle(_dotx, _doty, 8, obj_peg, true, true)) {
            break;
        }
        draw_circle(_dotx, _doty, 3, false);
    }
}
draw_text(20, 115, "Score: " + string(scores));
draw_text(20, 130, "Money: " + string(global.money));

if (game_over) {
    var _cx = display_get_gui_width() * 0.5;
    var _cy = display_get_gui_height() * 0.5;

    draw_set_color(c_red);
    draw_text(_cx - 70, _cy, "OUT OF SHOTS");

    draw_set_color(c_white);
    draw_text(_cx - 110, _cy + 35,
        "Click to return to the map");
}