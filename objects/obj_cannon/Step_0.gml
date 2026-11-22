image_angle = point_direction(x,y,mouse_x,mouse_y);
if(mouse_check_button_pressed(mb_left) && !instance_exists(obj_ball)&& ammo > 0){
        ammo--;
        var _ball = instance_create_layer(x,y,"Instances",obj_ball);
    _ball.direction = image_angle;
    _ball.speed = 16;
}
var _plants=0;
with(obj_dirt){
    if(state == 2)
        _plants++;
}
if(_plants == instance_number(obj_dirt) && !instance_exists(obj_ball))
    room_restart();
if(_plants < instance_number(obj_dirt) && !instance_exists(obj_ball) && ammo <= 0)
    room_restart();
