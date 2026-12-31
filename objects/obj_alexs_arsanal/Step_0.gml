if (!instance_exists(obj_player)) {
    show_hint = false;
    exit;
}

show_hint = point_distance(x, y, obj_player.x, obj_player.y) < 24;

if (show_hint && keyboard_check_pressed(ord("E"))) {
    if (scr_shop(item_cost)) {
        global.alexs_arsanal = true;
       var sound_instance = audio_play_sound(snd_buy, 1, false);
audio_sound_gain(sound_instance, global.sfx_volume, 0);
		instance_destroy();
    }
}