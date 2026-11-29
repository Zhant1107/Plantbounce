ammo = 12;
score = 0;
cleared = 0;
game_over = false;
won = false;
result_delay = 0;
seed_queue = [0, 1, 2, 0, 1, 0, 2, 1, 0, 2, 0, 1];
seed_cursor = 1;
if (!game_over) {
    image_angle = point_direction(x, y, mouse_x, mouse_y);

    if (mouse_check_button_pressed(mb_left)
        && !instance_exists(obj_ball)
        && ammo > 0) {
        ammo -= 1;

        var _ball = instance_create_layer(x, y, "Instances", obj_ball);
        _ball.direction = image_angle;
        _ball.speed = 14;
    }
}

var _remaining_trash = 0;
var _unfinished = 0;
var _dirt_count = instance_number(obj_dirt);
var _grown_count = 0;

with (obj_dirt) {
    if (trash_hp > 0) {
        _remaining_trash += 1;
    } else if (state == 1) {
        _unfinished += 1;
    } else if (state == 2) {
        _grown_count += 1;
    }

    if (trash_hp <= 0 && state == 0) {
        state = 1;
        image_blend = c_lime;
    }
}

if (!game_over) {
    if (_dirt_count > 0 && _grown_count == _dirt_count) {
        won = true;
        game_over = true;
        result_delay = 150;
    } else if (ammo <= 0
        && !instance_exists(obj_ball)
        && (_remaining_trash > 0 || _unfinished > 0)) {
        won = false;
        game_over = true;
        result_delay = 150;
    }
}

if (game_over) {
    if (result_delay > 0) {
        result_delay -= 1;
    }

    if (keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space)
        || (result_delay <= 0 && mouse_check_button_pressed(mb_left))) {
        room_restart();
    }
}