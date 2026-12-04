draw_set_color(pixel_color);

draw_rectangle(
    round(x),
    round(y),
    round(x) + pixel_size - 1,
    round(y) + pixel_size - 1,
    false
);

draw_set_color(c_white);