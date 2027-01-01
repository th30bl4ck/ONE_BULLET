if (instance_exists(obj_pause_machanic))
{
    if (obj_pause_machanic.game_pause)
    {
        exit;
    }
}

scr_refresh_wall_tilemap();

if (state == "stuck") {
    speed = 0;
    solid = false;

    if (keyboard_check_pressed(ord("R"))) {
        state = "recall";
    }

    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_player, false, true)) {

                with (obj_player) {
            can_shoot = false;
            bullet_id = noone;
            bullet_pickup_shoot_timer = bullet_pickup_shoot_delay;
        }
        instance_destroy();
    }
}


if (state == "stopped") {
    speed = 0;
    solid = false;

    if (keyboard_check_pressed(ord("R"))) {
        state = "recall";
    }

    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_player, false, true)) {
        with (obj_player) {
            can_shoot = false;
            bullet_id = noone;
            bullet_pickup_shoot_timer = bullet_pickup_shoot_delay;
        }
        instance_destroy();
    }
}


if (state == "fired") {
    // Stop after travelling too far
    var dist_travelled = point_distance(start_x, start_y, x, y);
    if (dist_travelled >= max_distance) {
        speed = 0;
        hspeed = 0;
        vspeed = 0;
        state = "stopped";
    }

    if (state == "fired") {
        if (scr_wall_overlaps_rect(bbox_left, bbox_top, bbox_right, bbox_bottom)) {
            with (obj_bullet_fx) instance_destroy();
            if (!place_meeting(x, y, obj_wall)) {
                scr_bullet_fx_emit(x, y, 6, direction + 180, 150, 2.4, 5, c_yellow, layer);
            }
            speed = 0;
            hspeed = 0;
            vspeed = 0;
            state = "stuck";
        }
    }
}

if (state == "recall") {
    if (!fx_was_recalling) scr_bullet_fx_emit(x, y, 8, direction, 180, 2.6, 12, c_aqua, layer);
    fx_was_recalling = true;
    var target = noone;
    if (instance_exists(owner)) {
        target = owner;
    } else if (variable_global_exists("player") && instance_exists(global.player)) {
        target = global.player;
    }

    if (target != noone) {
        direction = point_direction(x, y, target.x, target.y);
        speed = global.recall_speed;
    }

    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_player, false, true)) {
        scr_bullet_fx_emit(x, y, 12, direction, 180, 2.8, 14, c_aqua, layer);
        with (obj_player) {
            can_shoot = false;
            bullet_id = noone;
            bullet_pickup_shoot_timer = bullet_pickup_shoot_delay;
        }
        instance_destroy();
    }
}

if (global.the_jerk == true) {
    image_xscale = 2;
    image_yscale = 2;
}

image_angle = direction - 90;

if ((state == "fired" || state == "recall") && speed > 0) {
    fx_trail_timer -= max(1, speed * 0.55);
    while (fx_trail_timer <= 0) {
        var trail_colour = state == "recall" ? c_aqua : choose(c_white, c_yellow, c_orange);
        var trail_speed = state == "recall" ? 1.8 : 1.25;
        scr_bullet_fx_emit(x - lengthdir_x(3, direction), y - lengthdir_y(3, direction), 1, direction + 180, 14, trail_speed, 10, trail_colour, layer, true);
        if (state == "recall" && irandom(3) == 0) scr_bullet_fx_emit(x, y, 1, direction + 180, 30, 0.8, 15, c_aqua, layer, true);
        fx_trail_timer += 3.2;
    }
} else {
    fx_trail_timer = 0;
    fx_was_recalling = false;
}


// LIQUID LEAD TRAIL
if (has_liquid_lead && state == "fired") {

    liquid_trail_timer--;

    if (liquid_trail_timer <= 0) {

        instance_create_layer(
            x,
            y,
            "Instances",
            obj_creep_pool
        );

        liquid_trail_timer = liquid_trail_delay;
    }
}
