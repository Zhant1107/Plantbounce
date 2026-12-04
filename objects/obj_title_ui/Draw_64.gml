var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_color(make_color_rgb(18, 38, 28));
draw_sprite_stretched(Sprite11 ,0, 0, 0, _w, _h);

draw_set_color(c_lime);
draw_text(_w * 0.5 - 130, _h * 0.25, "PLANTBOUNCE");

draw_set_color(c_black);
draw_rectangle(_w * 0.5 - 200, _h * 0.5, _w * 0.5 + 200, _h * 0.5 + 80, false);
draw_text(_w * 0.5 - 35, _h * 0.5 + 30, "PLAY");