

// GET GUI SIZE AND CENTRE
var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var cx = gui_w / 2;
var cy = gui_h / 2;


// GET MOUSE POSITION
mouse_x_gui = device_mouse_x_to_gui(0);
mouse_y_gui = device_mouse_y_to_gui(0);


// ESCAPE KEY
if (keyboard_check_pressed(vk_escape))
{
    if (!game_pause)
    {
        game_pause = true;
        pause_page = "main";
        exit_warning = false;
    }
    else if (pause_page == "settings")
    {
        if (!settings_saved)
        {
            exit_warning = true;
        }
        else
        {
            pause_page = "main";
        }
    }
    else
    {
        game_pause = false;
    }
}


// STOP IF GAME IS NOT PAUSED
if (!game_pause)
{
    exit;
}



// MAIN MENU
if (pause_page == "main")
{
    button_hover = -1;

    // BUTTON POSITIONS
    var resume_y = cy - 130;
    var settings_y = cy;
    var quit_y = cy + 130;

   // BUTTON HITBOX SIZES - SCALE 4
var resume_hw = sprite_get_width(spr_pause_resume) * 2;
var resume_hh = sprite_get_height(spr_pause_resume) * 2;

var settings_hw = sprite_get_width(spr_pause_settings) * 2;
var settings_hh = sprite_get_height(spr_pause_settings) * 2;

var quit_hw = sprite_get_width(spr_pause_quit) * 2;
var quit_hh = sprite_get_height(spr_pause_quit) * 2;
    
    // RESUME
    if (point_in_rectangle(
        mouse_x_gui, mouse_y_gui,
        cx - resume_hw, resume_y - resume_hh,
        cx + resume_hw, resume_y + resume_hh
    ))
    {
        button_hover = 0;
    }

    // SETTINGS
    if (point_in_rectangle(
        mouse_x_gui, mouse_y_gui,
        cx - settings_hw, settings_y - settings_hh,
        cx + settings_hw, settings_y + settings_hh
    ))
    {
        button_hover = 1;
    }

    // QUIT
    if (point_in_rectangle(
        mouse_x_gui, mouse_y_gui,
        cx - quit_hw, quit_y - quit_hh,
        cx + quit_hw, quit_y + quit_hh
    ))
    {
        button_hover = 2;
    }

    // CLICK BUTTON
    if (mouse_check_button_pressed(mb_left))
    {
        switch (button_hover)
        {
            case 0:
                game_pause = false;
                break;

            case 1:
                pause_page = "settings";
                settings_saved = true;
                exit_warning = false;
                break;

            case 2:
               game_pause = false;
            case 2:
    // END GAMEPLAY SESSION
    with (obj_player)
    {
        instance_destroy();
    }

    with (obj_music_controller)
    {
        instance_destroy();
    }

    with (obj_pause_machanic)
    {
        instance_destroy();
    }

    room_goto(main_menu);
    break;
        }
    }
}

// SETTINGS MENU
if (pause_page == "settings" && !exit_warning)
{
    // MASTER SLIDER
    if (mouse_check_button(mb_left)
    && mouse_y_gui > cy - 150
    && mouse_y_gui < cy - 120)
    {
        master_volume = clamp(
            (mouse_x_gui - (cx - 200)) / 400,
            0, 1
        );

        settings_saved = false;
    }

    // MUSIC SLIDER
    if (mouse_check_button(mb_left)
    && mouse_y_gui > cy - 60
    && mouse_y_gui < cy - 30)
    {
        music_volume = clamp(
            (mouse_x_gui - (cx - 200)) / 400,
            0, 1
        );

        settings_saved = false;
    }

    // SFX SLIDER
    if (mouse_check_button(mb_left)
    && mouse_y_gui > cy + 30
    && mouse_y_gui < cy + 60)
    {
        sfx_volume = clamp(
            (mouse_x_gui - (cx - 200)) / 400,
            0, 1
        );

        settings_saved = false;
    }

    // SAVE BUTTON - 2X SIZE
if (mouse_check_button_pressed(mb_left)
&& point_in_rectangle(
    mouse_x_gui, mouse_y_gui,
    cx - 200, cy + 70,
cx + 200, cy + 190
))
    {
        global.master_volume = master_volume;
        global.music_volume = music_volume;
        global.sfx_volume = sfx_volume;

        saved_master_volume = master_volume;
        saved_music_volume = music_volume;
        saved_sfx_volume = sfx_volume;

        // APPLY MASTER VOLUME
        if (variable_global_exists("muted") && global.muted)
        {
            audio_master_gain(0);
        }
        else
        {
            audio_master_gain(global.master_volume);
        }

        // APPLY MUSIC VOLUME
        var music_controller = instance_find(obj_music_controller, 0);

        if (music_controller != noone)
        {
            music_controller.music_bus.gain = global.music_volume;
        }

        settings_saved = true;
    }
}


// UNSAVED CHANGES WARNING
if (exit_warning)
{
    // DISCARD BUTTON
    if (mouse_check_button_pressed(mb_left)
    && point_in_rectangle(
        mouse_x_gui, mouse_y_gui,
        cx - 150, cy + 40,
        cx - 10, cy + 100
    ))
    {
        master_volume = saved_master_volume;
        music_volume = saved_music_volume;
        sfx_volume = saved_sfx_volume;

        exit_warning = false;
        pause_page = "main";
    }

    // KEEP EDITING BUTTON
    if (mouse_check_button_pressed(mb_left)
    && point_in_rectangle(
        mouse_x_gui, mouse_y_gui,
        cx + 10, cy + 40,
        cx + 150, cy + 100
    ))
    {
        exit_warning = false;
    }
}

// HALF SIZE OF EACH DISPLAYED BUTTON
var resume_hw = sprite_get_width(spr_pause_resume) * 2;
var resume_hh = sprite_get_height(spr_pause_resume) * 2;

var settings_hw = sprite_get_width(spr_pause_settings) * 2;
var settings_hh = sprite_get_height(spr_pause_settings) * 2;

var quit_hw = sprite_get_width(spr_pause_quit) * 2;
var quit_hh = sprite_get_height(spr_pause_quit) * 2;