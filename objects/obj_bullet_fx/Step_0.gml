x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);
speed *= 1 - friction;
life--;
if (life <= 0) instance_destroy();
