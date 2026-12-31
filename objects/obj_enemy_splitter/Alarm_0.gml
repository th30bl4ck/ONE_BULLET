// Only make noise if alive
if (!dead)
{
   var sound_instance = audio_play_sound(snd_splitter_walk, 1, false);
audio_sound_gain(sound_instance, global.sfx_volume, 0);

    // Restart timer
    alarm[0] = room_speed * 0.75;
}