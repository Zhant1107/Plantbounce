if (other.trash_hp > 0) {
    other.trash_hp = 0;
    obj_cannon.scores +=10;
    other.state = 1;
    other.image_blend = c_lime;
    obj_cannon.cleared += 1;
    var _dir = point_direction(other.x, other.y, x, y);

repeat (16) {
    if (!place_meeting(x, y, other)) {
        break;
    }
    x += lengthdir_x(1, _dir);
    y += lengthdir_y(1, _dir);
}
} else if (other.state == 1) {
    obj_cannon.scores +=20;
    other.state = 2;
    other.image_blend = c_green;
    var _plant;

if (seed_type == 1) {
    _plant = instance_create_layer( other.x, other.y, "Instances", obj_plt_nut );
    _plant.sprite_index = spr_plt_nut;
} else {
    _plant = instance_create_layer( other.x, other.y, "Instances", obj_plt_dnd );
    _plant.sprite_index = spr_plt_dnd;
}
var _plant_scale = 1.5;
_plant.image_xscale = _plant_scale;
_plant.image_yscale = _plant_scale;
} else if (other.state == 2) {
    var _dir = point_direction(other.x, other.y, x, y);

repeat (16) {
    if (!place_meeting(x, y, other)) {
        break;
    }
    x += lengthdir_x(1, _dir);
    y += lengthdir_y(1, _dir);
}
}