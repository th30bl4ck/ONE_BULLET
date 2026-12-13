//------------------------------------
// GLOBAL BLOCKS
//------------------------------------
if (global.levelup_active) exit;
if (arena_complete) exit;


//------------------------------------
// WAVE NOT ACTIVE 
//------------------------------------
if (!wave_in_progress)
{
    if (current_wave >= max_waves)
    {
        arena_complete = true;

        if (!coins_spawned)
        {
            var coin_count = global.room_enemy_kills div 10;
            coin_count = max(0, coin_count - global.room_damage_taken);

            if (coin_count > 0)
            {
                scr_coins_spawn(coin_count);
            }

            coins_spawned = true;
        }

        // Unlock the exit to the next room
        with (obj_door_parent)
        {
            unlocked = true;
        }

        exit;
    }

    wave_break_timer++;

    if (wave_break_timer >= wave_break_time)
    {
        wave_break_timer = 0;
        wave_in_progress = true;

        // Enemies per wave scales slightly
        wave_enemy_total = 7 + current_wave * 2;
        wave_enemy_spawned = 0;
        spawn_timer = 0;
    }

    exit;
}


//------------------------------------
// WAVE ACTIVE SPAWN ENEMIES
//------------------------------------
if (wave_enemy_spawned < wave_enemy_total)
{
    spawn_timer++;

    if (spawn_timer >= spawn_delay)
    {
        spawn_timer = 0;

        // Full mix every wave
        var enemy_to_spawn = choose(
            obj_enemy_walker,
            obj_enemy_dasher,
            obj_enemy_shooter,
            obj_enemy_splitter,
            obj_enemy_shielder
        );


        var spawn_pos = { x: 0, y: 0, found: false };
        var area_count = instance_number(obj_enemy_spawner);

        if (area_count > 0)
        {
            var attempts = max(1, floor(spawn_attempts));

            repeat (attempts)
            {
                var area = instance_find(obj_enemy_spawner, irandom(area_count - 1));

                var pad_x = min(16, max(0, (area.bbox_right - area.bbox_left) * 0.5));
                var pad_y = min(16, max(0, (area.bbox_bottom - area.bbox_top) * 0.5));
                var spawn_x = random_range(area.bbox_left + pad_x, area.bbox_right - pad_x);
                var spawn_y = random_range(area.bbox_top + pad_y, area.bbox_bottom - pad_y);

                if (!scr_nav_is_point_walkable(spawn_x, spawn_y))
                    continue;

                if (instance_exists(obj_player)
                    && point_distance(spawn_x, spawn_y, obj_player.x, obj_player.y) < spawn_min_player_distance)
                    continue;

                spawn_pos = { x: spawn_x, y: spawn_y, found: true };
                break;
            }
        }

        if (spawn_pos.found)
        {
            var _portal = instance_create_layer(spawn_pos.x, spawn_pos.y, "Instances", obj_spawn_portal);
            _portal.enemy_to_spawn = enemy_to_spawn;
            
            wave_enemy_spawned++;
        }
        else
        {
            show_debug_message("Enemy spawn failed: no valid position found in an obj_enemy_spawner area.");
        }
    }
}
else
{
    //------------------------------------
    // WAVE COMPLETE MOVE TO NEXT WAVE
    //------------------------------------
    if (instance_number(obj_enemy_walker) == 0 &&
        instance_number(obj_enemy_dasher) == 0 &&
        instance_number(obj_enemy_shooter) == 0 &&
        instance_number(obj_enemy_splitter_kids) == 0 &&
        instance_number(obj_enemy_splitter) == 0 &&
        instance_number(obj_spawn_portal) == 0 &&
        instance_number(obj_enemy_shielder) == 0)
    {
        current_wave++;
        wave_in_progress = false;
    }
}
