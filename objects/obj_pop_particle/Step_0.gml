vy += gravity_per_step;

x += vx;
y += vy;

vx *= 0.98;

life -= 1;

if (life <= 0) {
    instance_destroy();
}