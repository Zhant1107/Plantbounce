var _panel_w = 250;
var _total_dirt = instance_number(obj_dirt);
var _plants = instance_number(obj_plt_dnd);

draw_set_color(make_color_rgb(24, 35, 30));
draw_rectangle(0, 0, _panel_w, display_get_gui_height(), false);

draw_set_color(c_lime);
draw_text(24, 24, "PLANTBOUNCE");
draw_line(_panel_w - 2, 0, _panel_w - 2, display_get_gui_height());

draw_set_color(c_white);
draw_text(24, 90, "LEVEL 1");
draw_text(24, 145, "Shots left: " + string(ammo));
draw_text(24, 190, "Trash cleared: " + string(cleared));
draw_text(24, 235, "Plants grown: " + string(_plants) + " / " + string(_total_dirt));