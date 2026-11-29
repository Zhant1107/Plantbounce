draw_self();

// Aim preview. Check for the ball object, not its sprite asset.
var _rad = sprite_get_width(spr_ball_dnd) * 0.5;
if (!instance_exists(obj_ball)) {
    var _speed = 16;
    var _gravity = 0.20;
    var _vx = lengthdir_x(_speed, image_angle);
    var _vy = lengthdir_y(_speed, image_angle);

    for (var _i = 1; _i <= 20; _i += 1) {
        var _t = _i * 2;
        var _px = x + _vx * _t;
        var _py = y + _vy * _t + 0.5 * _gravity * _t * _t;
        if (collision_circle(_px, _py, _rad, obj_dirt, true, true)
            || collision_circle(_px, _py, _rad, obj_peg, true, true)) {
            break;
        }
        draw_circle(_px, _py, 3, false);
    }
}

// Upcoming seed order (queue is zero-indexed).
draw_set_color(c_white);
draw_text(20, 75, "Next seeds:");
var _shown = 0;
for (var _q = seed_cursor;
     _q < array_length(seed_queue) && _shown < 5;
     _q += 1) {
    var _seed = seed_queue[_q];
    var _color = c_maroon;
    if (_seed == 1) _color = c_blue;
    if (_seed == 2) _color = c_lime;

    var _draw_x = 35 + _shown * 32;
    draw_set_color(_color);
    draw_circle(_draw_x, 110, 10, false);
    draw_set_color(c_white);
    draw_text(_draw_x - 3, 125, string(_shown + 1));
    _shown += 1;
}
draw_set_color(c_white);
