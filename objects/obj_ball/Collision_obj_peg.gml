var _bounce_dir = point_direction(other.x, other.y, x, y);
direction = _bounce_dir;
speed = clamp(speed * 0.92, 8, 16);
x += lengthdir_x(7, _bounce_dir);
y += lengthdir_y(7, _bounce_dir);
bounces += 1;
other.image_blend = c_aqua;
if (bounces > 0 && bounces % 5 == 0) {
    obj_cannon.ammo += 1;
}