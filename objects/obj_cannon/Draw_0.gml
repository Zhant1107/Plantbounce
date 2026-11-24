draw_self();
var rad = sprite_get_width(spr_ball)/2;
if(!instance_exists(spr_ball)){
    var spd = 16;
    var grav = 0.20;
     var vx = lengthdir_x(spd, image_angle);
    var vy = lengthdir_y(spd, image_angle);
    for(var i =1; i<= 20; i++){
        var t = i*2;
        var dotx = x+vx*t;
        var doty = y +vy*t+0.5*grav*t*t;
        if(collision_circle(dotx,doty,rad, obj_dirt, true, true) || collision_circle(dotx,doty,rad,obj_peg, true, true) || collision_circle(dotx,doty,rad, obj_trsh, true, true)){
           break;
        }
        draw_circle(dotx,doty,3,false);
    }
}