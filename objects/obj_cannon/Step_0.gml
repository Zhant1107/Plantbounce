image_angle = point_direction(x, y, mouse_x, mouse_y);

if (mouse_check_button_pressed(mb_left)
    && !instance_exists(obj_ball)
    && ammo > 0) {
    ammo -= 1;
    var ball = instance_create_layer(x, y, "Instances", obj_ball);
    ball.direction = image_angle;
    ball.speed = 16;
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