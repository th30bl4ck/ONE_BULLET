if (instance_exists(obj_player))
{
    var dist = point_distance(x, y, obj_player.x, obj_player.y);

    if (dist < 300)
    {
        // Convert distance to volume
        var vol = 1 - (dist / 300);

        // Clamp between 0 and 1
        vol = clamp(vol, 0, 1);

        // Play enemy grunt with both distance and SFX volume
        var snd = audio_play_sound(snd_enemy_grunt, 1, false);

        audio_sound_gain(snd, vol * global.sfx_volume, 0);
    }
}

alarm[0] = irandom_range(room_speed, room_speed * 3);