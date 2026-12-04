var _overlap_x = min(bbox_right, other.bbox_right)
    - max(bbox_left, other.bbox_left);
var _overlap_y = min(bbox_bottom, other.bbox_bottom)
    - max(bbox_top, other.bbox_top);
if (_overlap_x < _overlap_y) {
    var _nx = sign(x - other.x);
    if (_nx == 0) {
        _nx = sign(xprevious - other.x);
    }
    if (_nx == 0) {
        _nx = 1;
    }
    if (hspeed * _nx < 0) {
        hspeed = -hspeed * 0.8;
    }
    x += _nx * (_overlap_x + 1);
} else {
    var _ny = sign(y - other.y);
    if (_ny == 0) {
        _ny = sign(yprevious - other.y);
    }
    if (_ny == 0) {
        _ny = -1;
    }
    if (vspeed * _ny < 0) {
        vspeed = -vspeed * 0.8;
    }
    y += _ny * (_overlap_y + 1);
}
if (other.trash_hp > 0) {
    other.trash_hp = 0
        obj_cannon.combo += 1;
    audio_play_sound(break_s, 1, false);
    if (obj_cannon.combo mod 3 == 0) {
        obj_cannon.ammo += 1;
        obj_cannon.bonus_seeds += 1;
            audio_play_sound(bonus_s, 1, false);
    }
    obj_cannon.scores += 10;
    other.state = 1;
    obj_cannon.cleared += 1;
    for (var i = 0; i < 12; i++) {
        var _pixel = instance_create_layer(
            random_range(other.bbox_left, other.bbox_right),
            other.bbox_top - 20,
            "Instances",
            obj_pop_particle
        );

        _pixel.pixel_color = choose(
            make_color_rgb(100, 145, 70),
            make_color_rgb(150, 110, 70),
            make_color_rgb(90, 90, 85)
        );
    }
}
else if (other.state == 1) {
    obj_cannon.scores += 20;
    other.state = 2;

    var _plant;

    if (seed_type == 1) {
        _plant = instance_create_layer(
            other.x,
            other.y,
            "Instances",
            obj_plt_nut
        );
        _plant.sprite_index = spr_plt_nut;
    } else {
        _plant = instance_create_layer(
            other.x,
            other.y,
            "Instances",
            obj_plt_dnd
        );
        _plant.sprite_index = spr_plt_dnd;
    }
    _plant.image_xscale = 1.0;
    _plant.image_yscale = 1.0;
    _plant.x = other.x + 10;
    _plant.y = other.bbox_top;
    _plant.y += other.bbox_top - _plant.bbox_bottom;
    audio_play_sound(plant_s, 1, false);
    for (var i = 0; i < 18; i++) {
        var _pixel = instance_create_layer(
            random_range(other.bbox_left, other.bbox_right),
            other.bbox_top,
            "Instances",
            obj_pop_particle
            
        );
        _pixel.pixel_color = choose(
            make_color_rgb(125, 83, 48),
            make_color_rgb(155, 108, 65),
            make_color_rgb(95, 64, 40)
        );
    }
    instance_destroy();
}