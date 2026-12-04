var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_color(make_color_rgb(18, 38, 28));
draw_sprite_stretched(spr_title_bkg ,0, 0, 0, _w, _h);

draw_set_color(c_lime);
draw_text(_w * 0.5 - 130, _h * 0.25, "PLANTBOUNCE");draw_set_color(c_white);
draw_text(display_get_gui_width() / 2 - 100,
          display_get_gui_height() * 0.75,
          "Click or press Enter to continue");