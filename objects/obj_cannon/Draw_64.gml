var _panel_w = 250;
var _gui_h = display_get_gui_height();
var _queue_length = array_length(seed_queue);

draw_set_color(make_color_rgb(24, 35, 30));
draw_rectangle(0, 0, _panel_w, _gui_h, false);

draw_set_color(c_lime);
draw_line(_panel_w - 2, 0, _panel_w - 2, _gui_h);

draw_set_color(c_white);
draw_text(20, 20, "LEVEL 1");
draw_text(20, 60, "Shots: " + string(ammo));
draw_text(20, 95, "Plants: " + string(instance_number(obj_plt_dnd)));
draw_text(20, 145, "SEED ORDER");

var _slots = 12;

for (var i = 0; i < _slots; i++) {
    var _col = i mod 2;
    var _row = floor(i / 2);
    var _left = 20 + _col * 108;
    var _top = 180 + _row * 58;

    if (i < ammo && _queue_length > 0) {
        var _seed_index = (seed_cursor + i) mod _queue_length;
        var _seed = seed_queue[_seed_index];

        var _slot_color = c_lime;
        var _seed_name = "Dandelion";

        if (_seed == 1) {
            _slot_color = make_color_rgb(230, 190, 90);
            _seed_name = "Nut";
        }

        draw_set_color(_slot_color);
        draw_rectangle(_left, _top, _left + 98, _top + 48, false);

        draw_set_color(c_white);
        draw_text(_left + 8, _top + 15, string(i + 1) + ". " + _seed_name);
    } else {
        draw_set_color(make_color_rgb(90, 100, 95));
        draw_rectangle(_left, _top, _left + 98, _top + 48, true);
    }
}