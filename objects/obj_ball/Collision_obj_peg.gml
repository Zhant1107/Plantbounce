var dir = point_direction(other.x, other.y, x, y);
direction = dir;
speed = max(speed * 0.88, 7);
x += lengthdir_x(8, dir);
y += lengthdir_y(8, dir);
other.image_blend = c_aqua;
other.image_xscale = 1.15;
other.image_yscale = 1.15;
