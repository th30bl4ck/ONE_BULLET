persistent = true;
if (instance_number(obj_music_controller) > 1)
{
    instance_destroy();
    exit;
}
current_music = noone;
current_music_instance = noone;



neutral_fade_in = false;
neutral_fade_timer = 0;
neutral_fade_duration = room_speed * 3;


in_shop = false;
boss_music = false;
boss_death_music = false;

if (!variable_global_exists("sound_muted"))
{
    global.sound_muted = false;
};

function play_music(_music)
{
    if (current_music == _music && current_music_instance != noone)
    {
        return;
    }

    if (current_music_instance != noone)
    {
        audio_stop_sound(current_music_instance);
    }

    current_music_instance = audio_play_sound_on(
        music_emitter,
        _music,
        1,
        true
    );

    current_music = _music;
}


// Default audio settings
if (!variable_global_exists("master_volume"))
    global.master_volume = 1;

if (!variable_global_exists("music_volume"))
    global.music_volume = 1;

if (!variable_global_exists("sfx_volume"))
    global.sfx_volume = 1;


function play_boss_death_music()
{
    if (current_music_instance != noone)
    {
        audio_stop_sound(current_music_instance);
    }

    // Start with clean distortion
    boss_distortion.factor = 2;
    boss_distortion.resolution = 16;
    boss_distortion.mix = 0;

    var boss_length = audio_sound_length(snd_boss1);
    audio_sound_gain(current_music_instance, 00.1, 0);
    var death_start = max(0, boss_length - 7);

    current_music_instance = audio_play_sound_on(
        music_emitter,
        snd_boss1,
        1,
        false,
        death_start
    );

    current_music = snd_boss1;

    boss_death_timer = 0;
    boss_death_music = true;
}

// Dedicated music audio bus
music_emitter = audio_emitter_create();
music_bus = audio_bus_create();

audio_emitter_bus(music_emitter, music_bus);

music_bus.gain = variable_global_exists("music_volume")
    ? global.music_volume
    : 1;

// Distortion effect
boss_distortion = audio_effect_create(AudioEffectType.Bitcrusher);

boss_distortion.gain = 1.2;
boss_distortion.factor = 2;
boss_distortion.resolution = 16;
boss_distortion.mix = 0;

music_bus.effects[0] = boss_distortion;

// Death music timing
boss_death_timer = 0;
boss_death_duration = room_speed * 7;