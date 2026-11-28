// Replace obj_ball Collision with obj_dirt
if (other.trash_hp > 0) {
    // Clean trash.
    other.trash_hp = 0;
    other.state = 1;
    other.image_blend = c_lime;

    obj_cannon.cleared += 1;

    var dir = point_direction(other.x, other.y, x, y);
    direction = dir;
    speed = max(speed * 0.75, 6);
    x += lengthdir_x(8, dir);
    y += lengthdir_y(8, dir);
} else if (other.state == 1) {
    other.state = 2;
    other.image_blend = c_green;
    instance_create_layer(other.x, other.y - 18, "Instances", obj_plt_dnd);
    obj_cannon.ammo += 1;
    var dir = point_direction(other.x, other.y, x, y);
    direction = dir;
    speed = max(speed * 0.75, 6);
} else if (other.state == 2) {
    var dir = point_direction(other.x, other.y, x, y);
    direction = dir;
    speed = max(speed * 0.55, 4);
    x += lengthdir_x(8, dir);
    y += lengthdir_y(8, dir);
    other.image_angle += 12;
}