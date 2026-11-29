var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_color(make_color_rgb(18, 38, 28));
draw_rectangle(0, 0, _w, _h, false);

draw_set_color(c_white);
draw_text(_w * 0.5 - 60, 100, "LEVEL MAP");
draw_rectangle(_w * 0.5 - 200, 250, _w * 0.5 + 200, 330, false);
draw_text(_w * 0.5 - 45, 280, "LEVEL 1");

draw_text(40, 45, "BACK");