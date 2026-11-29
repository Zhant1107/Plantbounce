draw_self();

var rad = sprite_get_width(spr_ball_dnd) / 2;

if (!instance_exists(obj_ball)) {
    var spd = 16;
    var grav = 0.20;
    var vx = lengthdir_x(spd, image_angle);
    var vy = lengthdir_y(spd, image_angle);

    for (var i = 1; i <= 20; i += 1) {
        var t = i * 2;
        var dotx = x + vx * t;
        var doty = y + vy * t + 0.5 * grav * t * t;

        if (collision_circle(dotx, doty, rad, obj_dirt, true, true)
            || collision_circle(dotx, doty, rad, obj_peg, true, true)) {
            break;
        }

        draw_circle(dotx, doty, 3, false);
    }
}

draw_set_color(c_white);
draw_text(20, 75, "Next seeds:");

var _shown = 0;

for (var _i = seed_cursor;
     _i < array_length(seed_queue) && _shown < 5;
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

draw_set_color(c_white);
