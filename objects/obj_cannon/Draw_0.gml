draw_self();
if(!instance_exists(obj_ball)){
    var spd = 16;
    var grav = 0.20;
     var vx = lengthdir_x(spd, image_angle);
    var vy = lengthdir_y(spd, image_angle);
    for(var i =1; i<= 20; i++){
        var t = i*2;
        var dotx = x+vx*t;
        var doty = y +vy*t+0.5*grav*t*t;
        draw_circle(dotx,doty,3,false);
    }
}