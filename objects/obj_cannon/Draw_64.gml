draw_set_colour(c_white);
draw_text(20,20,"Shots left:" + string(ammo));
if(instance_exists(obj_ball)){
    draw_text(20,45,"Combo:" + string(obj_ball.bounces)+"/2");
}