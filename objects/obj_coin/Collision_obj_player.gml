if (!variable_global_exists("coins")) {
    global.coins = 0;
}

global.coins += 1;
var coin_sound = audio_play_sound(snd_coinz, 1, false);

audio_sound_gain(coin_sound, global.sfx_volume, 0);
instance_destroy();
