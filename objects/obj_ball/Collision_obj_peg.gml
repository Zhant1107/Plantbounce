var _dx = x - other.x;
var _dy = y - other.y;
if (abs(_dx) + abs(_dy) < 0.01) {
    _dx = lengthdir_x(1, direction);
    _dy = lengthdir_y(1, direction);
}
var _normal = point_direction(0, 0, _dx, _dy);
var _vx = hspeed;
var _vy = vspeed;
var _dot = _vx * dcos(_normal) + _vy * dsin(_normal);
hspeed -= 2 * _dot * dcos(_normal);
vspeed -= 2 * _dot * dsin(_normal);
while (place_meeting(x, y, other)) {
    x += lengthdir_x(1, _normal);
    y += lengthdir_y(1, _normal);
}
speed = max(speed * 0.88, 7);
other.image_blend = c_aqua;
other.image_xscale = 1.15;
other.image_yscale = 1.15;