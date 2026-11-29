draw_self();
var rad = sprite_get_width(spr_ball_dnd)/2;
if (!instance_exists(obj_ball)) {
    var _shown = 0;
var _queue_length = array_length(seed_queue);

for (var _i = seed_cursor;
     _i < _queue_length && _shown < 5;
     _i += 1) {
    var _type = seed_queue[_i];
    var _color = c_maroon;

    switch (_type) {
        case 1:
            _color = c_blue;
            break;
        case 2:
            _color = c_lime;
            break;
    }

    var _x = 35 + _shown * 32;
    draw_set_color(_color);
    draw_circle(_x, 110, 10, false);

    draw_set_color(c_white);
    draw_text(_x - 3, 125, string(_shown + 1));

    _shown += 1;
}
    }
    draw_set_color(c_white);
draw_text(20, 75, "Next seeds:");

draw_self();

if (!instance_exists(obj_ball)) {
    var _shown = 0;
    var _queue_length = array_length(seed_queue);

    for (var _i = seed_cursor;
         _i < _queue_length && _shown < 5;
         _i += 1) {
        var _type = seed_queue[_i];
        var _color = c_maroon;

        switch (_type) {
            case 1:
                _color = c_blue;
                break;

            case 2:
                _color = c_lime;
                break;
        }

        var _x = 35 + _shown * 32;
        draw_set_color(_color);
        draw_circle(_x, 110, 10, false);

        draw_set_color(c_white);
        draw_text(_x - 3, 125, string(_shown + 1));
        _shown += 1;
    }
}

draw_set_color(c_white);
draw_text(20, 20, "Shots left: " + string(ammo));
draw_text(20, 75, "Next seeds:");

draw_set_color(c_white);
draw_set_color(c_white);
draw_text(20, 20, "Shots left: " + string(ammo));
draw_text(20, 75, "Next seeds:");