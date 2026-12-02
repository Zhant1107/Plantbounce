var _dx = x - other.x;
var _dy = y - other.y;
var _distance = sqrt(_dx * _dx + _dy * _dy);
if (_distance < 0.001) {
    _dx = -hspeed;
    _dy = -vspeed;
    _distance = sqrt(_dx * _dx + _dy * _dy);

    if (_distance < 0.001) {
        _dx = 1;
        _dy = 0;
        _distance = 1;
    }
}
var _nx = _dx / _distance;
var _ny = _dy / _distance;
var _dot = hspeed * _nx + vspeed * _ny;
var _hit_peg = (_dot < 0);
if (_hit_peg) {
    hspeed -= 2 * _dot * _nx;
    vspeed -= 2 * _dot * _ny;
}
for (var i = 0; i < 64; i++) {
    if (!place_meeting(x, y, other)) {
        break;
}
    x += _nx;
    y += _ny;
}
if (_hit_peg && variable_instance_exists(other, "hp")) {
    other.hp -= 1;
    if (other.hp <= 0) {
        instance_destroy(other);
    } else {
        other.image_blend = c_red;
    }
} else if (_hit_peg) {
    other.image_blend = c_aqua;
}