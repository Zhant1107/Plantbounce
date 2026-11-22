var _bounce_dir = point_direction(other.x,other.y, x,y);
direction = _bounce_dir;
speed = max(speed*0.9,8);
x+=lengthdir_x(6,_bounce_dir);
y+=lengthdir_y(6,_bounce_dir);
bounces+=1;
other.image_blend = c_aqua;