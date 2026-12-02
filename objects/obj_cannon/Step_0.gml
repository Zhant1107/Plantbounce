image_angle = clamp(
    point_direction(x, y, mouse_x, mouse_y),
    200,
    340
);
var _seed_type = 0;
if (mouse_check_button_pressed(mb_left)
    && !instance_exists(obj_ball)
    && ammo > 0
    && !game_over) {
    var _queue_length = array_length(seed_queue);
    if (_queue_length > 0) {
        seed_cursor = clamp(seed_cursor, 0, _queue_length - 1);
        _seed_type = seed_queue[seed_cursor];
        seed_cursor = (seed_cursor + 1) mod _queue_length;
    }
    ammo -= 1;
    var _ball = instance_create_layer(x, y, "Instances", obj_ball);
    _ball.direction = image_angle;
    _ball.speed = 1;
    _ball.seed_type = _seed_type;
   if (_seed_type == 1) {
    _ball.sprite_index = spr_ball_nut;
    _ball.gravity = 0.006;
    _ball.spin_speed = 1; 
} else {
    _ball.sprite_index = spr_ball_dnd;
    _ball.gravity = 0.0006;
    _ball.spin_speed = 1;
}

_ball.image_angle = 0;
}
if (ammo <= 0
    && !instance_exists(obj_ball)
    && !level_rewarded) {
    game_over = true;
    var _money_earned = floor(scores / 10);
    global.money += _money_earned;
    level_rewarded = true;
}
if (game_over
    && mouse_check_button_pressed(mb_left)) {
    room_goto(rm_map);
}