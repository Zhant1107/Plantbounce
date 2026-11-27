var _bounce_dir = point_direction(other.x, other.y, x, y);
direction = _bounce_dir;
speed = max(speed * 0.9, 8);
x += lengthdir_x(6, _bounce_dir);
y += lengthdir_y(6, _bounce_dir);
bounces++;
if (bounces mod 5 == 0) {
    obj_cannon.ammo++;
    bounces /= 5;
}
other.trash_hp--;
if (other.trash_hp <= 0) {
    instance_destroy(other);
} else {
    other.image_blend = c_lime;
}