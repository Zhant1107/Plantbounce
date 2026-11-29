// Aim the cannon every frame.
image_angle = point_direction(x, y, mouse_x, mouse_y);

if (!game_over
    && mouse_check_button_pressed(mb_left)
    && !instance_exists(obj_ball)
    && ammo > 0) {

    var _seed_type = 0;
    if (seed_cursor < array_length(seed_queue)) {
        _seed_type = seed_queue[seed_cursor];
        seed_cursor += 1;
    }

    ammo -= 1;
    var _ball = instance_create_layer(x, y, "Instances", obj_ball);
    _ball.direction = image_angle;
    _ball.speed = 16;
    _ball.seed_type = _seed_type;

    switch (_seed_type) {
        case 1:
            _ball.sprite_index = spr_ball_nut;
            break;
        case 2:
            _ball.sprite_index = spr_ball_water;
            break;
        default:
            _ball.sprite_index = spr_ball_dnd;
            break;
    }
}

var _total = instance_number(obj_dirt);
var _grown = 0;
var _dirty = 0;
var _unfinished = 0;

with (obj_dirt) {
    if (state == 2) {
        _grown += 1;
    } else if (trash_hp > 0) {
        _dirty += 1;
    } else {
        _unfinished += 1;
    }
}

if (!game_over) {
    if (_total > 0 && _grown == _total && !instance_exists(obj_ball)) {
        won = true;
        game_over = true;
        result_delay = 90;
    } else if (ammo <= 0
        && !instance_exists(obj_ball)
        && (_dirty > 0 || _unfinished > 0)) {
        won = false;
        game_over = true;
        result_delay = 90;
    }
} else {
    if (result_delay > 0) {
        result_delay -= 1;
    }

    if (keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space)
        || (result_delay <= 0 && mouse_check_button_pressed(mb_left))) {
        room_restart();
    }
}
