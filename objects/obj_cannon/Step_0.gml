image_angle = point_direction(x, y, mouse_x, mouse_y);
if (mouse_check_button_pressed(mb_left)
    && !instance_exists(obj_ball)
    && ammo > 0) {
var _seed_type = seed_queue[seed_cursor];

seed_cursor += 1;
if (seed_cursor >= array_length(seed_queue)) {
    seed_cursor = 0;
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
var total = instance_number(obj_dirt);
var grown = 0;
var dirty = 0;

with (obj_dirt) {
    if (state == 2) grown += 1;
    if (trash_hp > 0) dirty += 1;
}

if (total > 0 && grown == total && !instance_exists(obj_ball)) {
    show_message("You restored the habitat!");
    room_restart();
}

if (ammo <= 0 && !instance_exists(obj_ball) && (dirty > 0 || grown < total)) {
    show_message("Out of shots! Try again.");
    room_restart();
}