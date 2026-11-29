var _panel_w = 250;
var _gui_h = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _queue_length = array_length(seed_queue);
var _hover_description = "";
draw_set_color(make_color_rgb(24, 35, 30));
draw_rectangle(0, 0, _panel_w, _gui_h, false);
draw_set_color(c_lime);
draw_line(_panel_w - 2, 0, _panel_w - 2, _gui_h);
draw_set_color(c_white);
draw_text(20, 20, "LEVEL 1");
draw_text(20, 60, "Shots: " + string(ammo));
draw_text(20, 95, "Plants: " + string(instance_number(obj_plt_dnd)));
draw_text(20, 145, "SEED ORDER");
if (_queue_length > 0) {
    var _current_seed = seed_queue[seed_cursor mod _queue_length];
    var _current_name = "Basic";
    var _current_color = c_lime;
    _hover_description = "A balanced seed.";
    if (_current_seed == 1) {
        _current_name = "Nut";
        _current_color = make_color_rgb(230, 190, 90);
        _hover_description = "Heavy seed: drops faster.";
    } else if (_current_seed == 2) {
        _current_name = "Water";
        _current_color = make_color_rgb(110, 190, 255);
        _hover_description = "Light seed: falls more slowly.";
    }
    draw_set_color(_current_color);
    draw_rectangle(20, 180, 90, 250, false);
    draw_set_color(c_white);
    draw_text(105, 195, "CURRENT");
    draw_text(105, 220, _current_name);
    if (point_in_rectangle(_mx, _my, 20, 180, 90, 250)) {
    } else {
        _hover_description = "";
    }
    for (var _row = 0; _row < 6; _row++) {
        var _index = (seed_cursor + _row + 1) mod _queue_length;
        var _card_type = seed_queue[_index];
        var _card_y = 265 + _row * 48;
        var _card_name = "Basic";
        var _card_color = c_lime;
        var _card_description = "A balanced seed.";
        if (_card_type == 1) {
            _card_name = "Nut";
            _card_color = make_color_rgb(230, 190, 90);
            _card_description = "Heavy seed: drops faster.";
        } else if (_card_type == 2) {
            _card_name = "Water";
            _card_color = make_color_rgb(110, 190, 255);
            _card_description = "Light seed: falls more slowly.";
        }
        draw_set_color(_card_color);
        draw_rectangle(24, _card_y, 58, _card_y + 34, false);
        draw_set_color(c_white);
        draw_text(70, _card_y + 8, string(_row + 1) + ". " + _card_name);
        if (point_in_rectangle(_mx, _my, 20, _card_y, 230, _card_y + 38)) {
            _hover_description = _card_description;
        }
    }
}
draw_set_color(c_white);
draw_text(20, _gui_h - 45, _hover_description);