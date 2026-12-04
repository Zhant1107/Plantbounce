var _overlap_x = min(bbox_right, other.bbox_right)
    - max(bbox_left, other.bbox_left);
var _overlap_y = min(bbox_bottom, other.bbox_bottom)
    - max(bbox_top, other.bbox_top);
var _hit_peg = false;
if (_overlap_x < _overlap_y) {
    var _nx = sign(x - other.x);

    if (_nx == 0) {
        _nx = sign(xprevious - other.x);
    }
    if (_nx == 0) {
        _nx = 1;
    }
    x += _nx * (_overlap_x + 1);

    if (hspeed * _nx < 0) {
        hspeed = -hspeed * 0.85;
        _hit_peg = true;
    }
} else {
    var _ny = sign(y - other.y);

    if (_ny == 0) {
        _ny = sign(yprevious - other.y);
    }
    if (_ny == 0) {
        _ny = -1;
    }

    y += _ny * (_overlap_y + 1);

    if (vspeed * _ny < 0) {
        vspeed = -vspeed * 0.85;
        _hit_peg = true;
    }
}
if (_hit_peg) {
    other.image_xscale = 1.3;
    other.image_yscale = 1.3;
    audio_play_sound(bounce_s, 1, false);
if (variable_instance_exists(other, "hp")) {
        other.hp -= 1;

        if (other.hp <= 0) {
            instance_destroy(other);
        } else {
            other.image_blend = c_red;
        }
    } else {
        other.image_blend = c_aqua;
    }
}