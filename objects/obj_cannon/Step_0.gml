if (!stats_ready) {
    total_dirt = instance_number(obj_dirt);
    stats_ready = true;
}
image_angle = clamp(
    point_direction(x, y, mouse_x, mouse_y),
    160,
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
    _ball.speed = 4;
    _ball.seed_type = _seed_type;
   if (_seed_type == 1) {
    _ball.speed = 8;
    _ball.sprite_index = spr_ball_nut;
    _ball.gravity = 0.20;
    _ball.spin_speed = 1; 
} else {
    _ball.sprite_index = spr_ball_dnd;
    _ball.gravity = 0.05;
    _ball.spin_speed = 1;
}

_ball.image_angle = 0;
    var _queue_length = array_length(seed_queue);

if (_queue_length > 0) {
    var _preview_index = seed_cursor mod _queue_length;
    var _preview_seed = seed_queue[_preview_index];

    if (_preview_seed == 1) {
        sprite_index = spr_cannon_nut;
    } else {
        sprite_index = spr_cannon_dnd;
    }
}
}
if (ammo <= 0 && !instance_exists(obj_ball) && !level_rewarded) {
    game_over = true;
    var _money_earned = floor(scores / 10);
global.dirt_cleared_count = 0;

with (obj_dirt) {
    if (state >= 1) {
        global.dirt_cleared_count += 1;
    }
}

total_dirt = instance_number(obj_dirt);

if (total_dirt > 0) {
    cleared_percent = floor(
        global.dirt_cleared_count * 100 / total_dirt
    );
} else {
    cleared_percent = 0;
}

game_over = true;
    level_rewarded = true;
}
if (ammo <= 0 && !instance_exists(obj_ball) && !level_rewarded) {
    global.dirt_cleared_count = 0;
    with (obj_dirt) {
        if (state >= 1) {
            global.dirt_cleared_count += 1;
        }
    }
    if (total_dirt <= 0) {
        total_dirt = instance_number(obj_dirt);
    }
    if (total_dirt > 0) {
        cleared_percent = floor(
            global.dirt_cleared_count * 100 / total_dirt
        );
    } else {
        cleared_percent = 0;
    }
    var _money_earned = floor(scores / 10);
    global.money += _money_earned;
    game_over = true;
    level_rewarded = true;
}
if (game_over && mouse_check_button_pressed(mb_left)) {
    if (!instance_exists(obj_screentrns)) {
        audio_stop_sound(music_id);
        var _fade = instance_create_depth(
            0, 0, -10000,
            obj_screentrns
        );
        _fade.target_room = rm_map;if (variable_instance_exists(id, "music_id")
    && music_id != noone
    && audio_is_playing(music_id)) {
    audio_stop_sound(music_id);
    music_id = noone;
}
    }
}