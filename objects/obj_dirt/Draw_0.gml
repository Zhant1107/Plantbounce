draw_self();

if (trash_hp > 0) {
    draw_sprite(spr_trsh, 0, x, y - 8);
} else if (state == 1) {
    draw_set_alpha(0.45);
    draw_set_color(c_lime);
    draw_circle(x, y - 4, 20, true);
    draw_set_alpha(1);
}