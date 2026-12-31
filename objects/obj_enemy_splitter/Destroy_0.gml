instance_create_layer(x, y, layer, obj_death_animation_plitter);
dead = true;

// Play death sound
var sound_instance = audio_play_sound(snd_splitter_die, 1, false);
audio_sound_gain(sound_instance, global.sfx_volume, 0);

// Destroy enemy
instance_destroy();

// ======================
// DESTROY PATH
// ======================
path_end();
path_delete(path);