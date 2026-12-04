draw_self();
draw_set_color(c_white);
draw_text(20, 125, "Score: " + string(scores));
if (!instance_exists(obj_ball)) {
    var _queue_length = array_length(seed_queue);
    var _next_seed = 0;
    if (_queue_length > 0) {
        _next_seed = seed_queue[seed_cursor mod _queue_length];
    }
    var _n = 250;
    var _shot_speed = 4;
    var _gravity = 0.05;
    if(_next_seed == 1){
        _shot_speed = 8;
        _gravity = 0.20;
        _n = 100;
    }
    
    var _vx = lengthdir_x(_shot_speed, image_angle);
    var _vy = lengthdir_y(_shot_speed, image_angle);
    draw_set_color(c_white);
    for (var _i = 1; _i <= _n; _i++) {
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

    draw_set_alpha(0.8);
    draw_set_color(c_black);
    draw_rectangle(
        _cx - 250, _cy - 170,
        _cx + 250, _cy + 170,
        false
    );
    draw_set_alpha(1);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_lime);
    draw_text(_cx, _cy - 125, "LEVEL COMPLETE");

    draw_set_color(c_white);
    draw_text(_cx, _cy - 70, "Points: " + string(scores));
    draw_text(
        _cx, _cy - 30,
        "Dirt cleared: " + string(global.dirt_cleared_count)
        + " / " + string(total_dirt)
    );
    draw_text(
        _cx, _cy + 10,
        "Cleared: " + string(cleared_percent) + "%"
    );
    draw_text(
        _cx, _cy + 50,
        "Plants: " + string(instance_number(obj_plt_dnd)
        + instance_number(obj_plt_nut))
    );
    draw_text(
        _cx, _cy + 90,
        "Bonus seeds earned: " + string(bonus_seeds)
    );

    draw_set_color(make_color_rgb(180, 220, 180));
    draw_text(_cx, _cy + 135, "Click to return to the map");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    
}