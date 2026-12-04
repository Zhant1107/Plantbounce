age += 1;

if (seed_type == 0) {
    image_angle = sin(age * 0.1) * 10;
} else if (seed_type == 1 && vspeed > 0) {
    image_angle += 5;
}
if(x <= 256 || x >= room_width - 16){
    hspeed =-hspeed * 0.85;
    x = clamp(x,257,room_width - 17);
}
if(y <= 16){
    vspeed = -vspeed *0.85;
    y = 17;
}
if(y>room_height+32){
    instance_destroy();
}