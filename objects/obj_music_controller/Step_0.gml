if (boss_music)
{
    play_music(snd_boss1);
}
else if (in_shop)
{
    play_music(snd_music_shop);
}
else if (instance_number(obj_enemy_parent) > 0)
{
    play_music(snd_music_combat);
}
else
{
    play_music(snd_music_general);
}


// ===============================
// MUTE
// ===============================

if (global.sound_muted)
{
    audio_master_gain(0);
}
else
{
    audio_master_gain(global.master_volume);
}


// ===============================
// BOSS DEATH MUSIC1
// ===============================

if (boss_death_music)
{
    boss_death_timer++;

    var progress = clamp(
        boss_death_timer / boss_death_duration,
        0,
        1
    );

    // Increasing distortion
    boss_distortion.mix = lerp(0, 1, progress);
    boss_distortion.factor = lerp(2, 35, progress);
    boss_distortion.resolution = lerp(16, 4, progress);

    // Increasing pitch warble
    var warble_amount = lerp(0.01, 0.18, progress);
    var warble = sin(boss_death_timer * 18) * warble_amount;

    if (current_music_instance != noone)
    {
        audio_sound_pitch(current_music_instance, 1 + warble);
    }

    // End boss music after 7 seconds
    if (boss_death_timer >= boss_death_duration)
    {
        if (current_music_instance != noone)
        {
            audio_stop_sound(current_music_instance);
        }

        current_music_instance = noone;
        current_music = noone;

        boss_death_music = false;
        boss_death_timer = 0;

        boss_distortion.mix = 0;

        // Begin neutral music fade
        neutral_fade_in = true;
        neutral_fade_timer = 0;
    }

    exit;
}


// NEUTRAL MUSIC FADE IN
if (neutral_fade_in)
{
    neutral_fade_timer++;

    if (current_music_instance == noone)
    {
        current_music_instance = audio_play_sound_on(
            music_emitter,
            snd_music_general,
            1,
            true
        );

        current_music = snd_music_general;

        audio_sound_gain(current_music_instance, 0, 0);
    }

    var fade_progress = clamp(
        neutral_fade_timer / neutral_fade_duration,
        0,
        1
    );

   audio_sound_gain(
    current_music_instance,
    fade_progress * global.music_volume,
    0
    );

    if (fade_progress >= 1)
    {
        neutral_fade_in = false;
        neutral_fade_timer = 0;
    }

    exit;
}

// ===============================
// 1 HP MUSIC BOOST
// ===============================


var music_gain = global.music_volume;

if (variable_global_exists("player_health"))
{
    if (is_struct(global.player_health))
    {
        if (global.player_health.current == 1)
        {
            music_gain *= 1.5;
        }
    }
}

if (current_music_instance != noone)
{
    audio_sound_gain(current_music_instance, music_gain, 0);
}