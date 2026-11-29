if (other.trash_hp > 0) {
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
    speed = max(speed * 0.75, 6);} else if (other.state == 1) {
    other.state = 2;
    other.image_blend = c_green;

    var _plant = instance_create_layer(
        other.x,
        other.y,
        "Instances",
        obj_plt_dnd
    );
    switch (seed_type) {
        case 1:
            _plant.sprite_index = spr_plant_flower;
            break;
        case 2:
            _plant.sprite_index = spr_plant_tree;
            break;
        default:
            _plant.sprite_index = spr_plant_basic;
            break;
    }
    var _target_width = sprite_get_width(spr_ball_dnd);
    var _plant_width = sprite_get_width(_plant.sprite_index);
    var _scale = _target_width / max(1, _plant_width);
    _plant.image_xscale = _scale;
    _plant.image_yscale = _scale;
    _plant.image_angle = 0;
    var _dirt_top = other.y
        - sprite_get_height(other.sprite_index) * abs(other.image_yscale) * 0.5;
    var _plant_half_height =
        sprite_get_height(_plant.sprite_index) * _scale * 0.5;
    _plant.x = other.x;
    _plant.y = _dirt_top - _plant_half_height;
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
}