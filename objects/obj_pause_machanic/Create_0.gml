
if (instance_number(obj_pause_machanic) > 1)
{
    instance_destroy();
    exit;
}

game_pause = false;

pause_page = "main";

menu_selection = 0;

settings_saved = true;

exit_warning = false;

resume_countdown = 0;

// CURRENT VOLUME SETTINGS
master_volume = variable_global_exists("master_volume") ? global.master_volume : 1;
music_volume = variable_global_exists("music_volume") ? global.music_volume : 1;
sfx_volume = variable_global_exists("sfx_volume") ? global.sfx_volume : 1;

// SAVED VOLUME SETTINGS
saved_master_volume = master_volume;
saved_music_volume = music_volume;
saved_sfx_volume = sfx_volume;

// Mouse interaction
mouse_x_gui = 0;
mouse_y_gui = 0;

button_hover = -1;