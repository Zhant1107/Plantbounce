vy += fall_speed;
x += vx;
y += vy;

life -= 1;
if (life <= 0) {
    instance_destroy();
}