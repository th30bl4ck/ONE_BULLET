

if (slow_timer > 0) {
    slow_timer--;
    slowed = true;
} else {
    slowed = false;
    slow_multiplier = 1;
}

var current_speed_multiplier = 1;

if (slowed) {
    current_speed_multiplier = slow_multiplier;
}

x += hsp * current_speed_multiplier;
y += vsp * current_speed_multiplier;

hsp *= 0.85;
vsp *= 0.85;

if (hp <= 0) {
    instance_destroy();
}

x += hsp;
y += vsp;

hsp *= 0.85;
vsp *= 0.85;

if (hp <= 0)
{
    instance_destroy();
}

