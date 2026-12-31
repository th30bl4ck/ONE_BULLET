if (!variable_global_exists("alexs_arsanal")) global.alexs_arsanal = false;
if (!variable_global_exists("bullet_pierce")) global.bullet_pierce = false;

var bullet_moving = other.state == "fired" || other.state == "recall";

if (bullet_moving)
{
    // One impact burst per actual enemy collision, including piercing hits.
    var hit_dir = other.direction;
    scr_bullet_fx_emit(other.x, other.y, 7, hit_dir + 180, 150, 2.3, 11, c_orange, other.layer);
    scr_bullet_fx_emit(other.x, other.y, 2, hit_dir + 180, 55, 3.1, 9, c_white, other.layer);
    hp -= global.bullet_damage;

    if (global.alexs_arsanal)
    {
        instance_create_layer(other.x, other.y, other.layer, obj_explosion);
    }

    if (!global.bullet_pierce)
    {
        with (obj_player)
        {
            bullet_id = noone;
            bullet_pickup_shoot_timer = bullet_pickup_shoot_delay;
            can_shoot = false;
        }

        instance_destroy(other);
    }

    if (hp <= 0)
    {
        instance_destroy();
    }
}

flash_red = 6;
