if (_dot < 0) {
    hspeed -= 2 * _dot * _nx;
    vspeed -= 2 * _dot * _ny;

    if (other.object_index == obj_peg_breakable) {
        other.hp -= 1;

        if (other.hp <= 0) {
            for (var i = 0; i < 64; i++) {
                if (!place_meeting(x, y, other)) {
                    break;
                }

                x += _nx;
                y += _ny;
            }

            instance_destroy(other);
        } else {
            other.image_blend = c_red;
        }
    } else {
        other.image_blend = c_aqua;
    }
}