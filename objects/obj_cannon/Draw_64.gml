draw_set_colour(c_white);
draw_text(20,20,"Shots left:" + string(ammo));
if (!instance_exists(obj_ball)) {
    draw_circle(dotx, doty, 3, false);
}
draw_set_colour(c_white);
draw_text(20, 20, "Shots left:" + string(ammo));
draw_set_color(c_white);
draw_text(20, 75, "Next seeds:");