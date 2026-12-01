var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_color(make_color_rgb(18, 38, 28));
draw_rectangle(0, 0, _w, _h, false);

draw_set_color(c_black);
draw_text(_w * 0.5 - 60, 100, "LEVEL MAP");
draw_text(_w * 0.5 - 45, 280, "LEVEL 1");
draw_text(_w * 0.5 - 45, 430, "LEVEL 2");

draw_text(40, 45, "BACK");