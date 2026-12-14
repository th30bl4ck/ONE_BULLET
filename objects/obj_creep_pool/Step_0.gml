life--;

damage_timer++;

if (damage_timer >= damage_tick) {

    damage_timer = 0;

    var pool_x = x;
    var pool_y = y;
    var pool_radius = radius;
    var pool_damage = damage;
    var pool_slow = slow_amount;

    with (obj_enemy_parent) {

        if (point_distance(x, y, pool_x, pool_y) <= pool_radius) {

            hp -= pool_damage;

            slowed = true;
            slow_timer = 15;
            slow_multiplier = pool_slow;
        }
    }
}

if (life <= 0) {
    instance_destroy();
}