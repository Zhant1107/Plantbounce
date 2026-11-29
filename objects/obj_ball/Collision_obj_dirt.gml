// Ball collision with a dirt patch.
if (other.trash_hp > 0) {
    // First hit cleans the patch.
    other.trash_hp = 0;
    other.state = 1;
    other.image_blend = c_lime;
    other.image_angle = 0;
    obj_cannon.cleared += 1;

    var _dir = point_direction(other.x, other.y, x, y);
    direction = _dir;
    speed = max(speed * 0.75, 6);
    x += lengthdir_x(8, _dir);
    y += lengthdir_y(8, _dir);

} else if (other.state == 1) {
    // Second hit grows the plant. Use the existing plant sprite until
    // separate nut/water plant sprites are added to the project.
    other.state = 2;
    other.image_blend = c_green;
    other.image_angle = 0;

    var _plant = instance_create_layer(other.x, other.y, "Instances", obj_plt_dnd);
    _plant.sprite_index = spr_plt_dnd;

    var _target_width = sprite_get_width(sprite_index) * abs(image_xscale);
    var _plant_width = sprite_get_width(_plant.sprite_index);
    var _scale = _target_width / max(1, _plant_width);
    _plant.image_xscale = _scale;
    _plant.image_yscale = _scale;
    _plant.image_angle = 0;

    // Assumes centered origins for the dirt and plant sprites.
    var _dirt_top = other.y
        - sprite_get_height(other.sprite_index) * abs(other.image_yscale) * 0.5;
    var _plant_half_height = sprite_get_height(_plant.sprite_index) * _scale * 0.5;
    _plant.x = other.x;
    _plant.y = _dirt_top - _plant_half_height;

    obj_cannon.ammo += 1;

    var _dir = point_direction(other.x, other.y, x, y);
    direction = _dir;
    speed = max(speed * 0.75, 6);
    x += lengthdir_x(8, _dir);
    y += lengthdir_y(8, _dir);

} else if (other.state == 2) {
    // Bounce off grown dirt without rotating it.
    var _dir = point_direction(other.x, other.y, x, y);
    direction = _dir;
    speed = max(speed * 0.55, 4);
    x += lengthdir_x(8, _dir);
    y += lengthdir_y(8, _dir);
}
