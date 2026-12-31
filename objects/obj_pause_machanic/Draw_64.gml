


// ONLY DRAW THE PAUSE MENU WHEN PAUSED
if (game_pause)
{
    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    var cx = gui_w / 2;
    var cy = gui_h / 2;


    // DARKEN THE GAME
    draw_set_alpha(0.75);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gui_w, gui_h, false);

    draw_set_alpha(1);
    draw_set_color(c_white);


   // PAUSE BACKGROUND
draw_sprite_ext(
    spr_pause_background,
    0,
    cx,
    cy+90,
   10,
    10,
    0,
    c_white,
    1
);


    // MAIN MENU BUTTONS
    if (pause_page == "main")
    {
        // RESUME
        draw_sprite_ext(
            spr_pause_resume,
            0,
            cx,
            cy - 130,
            4,
            4,
            0,
            c_white,
            1
        );

        // SETTINGS
        draw_sprite_ext(
            spr_pause_settings,
            0,
            cx,
            cy,
            4,
            4,
            0,
            c_white,
            1
        );

        // QUIT
        draw_sprite_ext(
            spr_pause_quit,
            0,
            cx,
            cy + 130,
            4,
            4,
            0,
            c_white,
            1
        );
    }


    // SETTINGS PAGE
    if (pause_page == "settings")
    {
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(cx, cy - 200, "SETTINGS");


        // MASTER VOLUME
        draw_text(cx, cy - 170, "MASTER VOLUME");

        var master_col;

        if (master_volume >= 0.66)
        {
            master_col = merge_color(
                make_color_rgb(40, 220, 90),
                make_color_rgb(255, 140, 0),
                (1 - master_volume) / 0.34
            );
        }
        else if (master_volume >= 0.33)
        {
            master_col = merge_color(
                make_color_rgb(255, 140, 0),
                c_red,
                (0.66 - master_volume) / 0.33
            );
        }
        else
        {
            master_col = merge_color(
                c_red,
                c_black,
                (0.33 - master_volume) / 0.33
            );
        }

        draw_set_color(c_gray);
        draw_roundrect(cx - 200, cy - 140, cx + 200, cy - 130, false);

        draw_set_color(master_col);
        draw_roundrect(
            cx - 200,
            cy - 140,
            cx - 200 + master_volume * 400,
            cy - 130,
            false
        );

        draw_set_color(make_color_rgb(255, 140, 0));
        draw_circle(cx - 200 + master_volume * 400, cy - 135, 9, false);


        // MUSIC VOLUME
        draw_set_color(c_white);
        draw_text(cx, cy - 80, "MUSIC VOLUME");

        var music_col;

        if (music_volume >= 0.66)
        {
            music_col = merge_color(
                make_color_rgb(40, 220, 90),
                make_color_rgb(255, 140, 0),
                (1 - music_volume) / 0.34
            );
        }
        else if (music_volume >= 0.33)
        {
            music_col = merge_color(
                make_color_rgb(255, 140, 0),
                c_red,
                (0.66 - music_volume) / 0.33
            );
        }
        else
        {
            music_col = merge_color(
                c_red,
                c_black,
                (0.33 - music_volume) / 0.33
            );
        }

        draw_set_color(c_gray);
        draw_roundrect(cx - 200, cy - 50, cx + 200, cy - 40, false);

        draw_set_color(music_col);
        draw_roundrect(
            cx - 200,
            cy - 50,
            cx - 200 + music_volume * 400,
            cy - 40,
            false
        );

        draw_set_color(make_color_rgb(255, 140, 0));
        draw_circle(cx - 200 + music_volume * 400, cy - 45, 9, false);


        // SFX VOLUME
        draw_set_color(c_white);
        draw_text(cx, cy + 10, "SFX VOLUME");

        var sfx_col;

        if (sfx_volume >= 0.66)
        {
            sfx_col = merge_color(
                make_color_rgb(40, 220, 90),
                make_color_rgb(255, 140, 0),
                (1 - sfx_volume) / 0.34
            );
        }
        else if (sfx_volume >= 0.33)
        {
            sfx_col = merge_color(
                make_color_rgb(255, 140, 0),
                c_red,
                (0.66 - sfx_volume) / 0.33
            );
        }
        else
        {
            sfx_col = merge_color(
                c_red,
                c_black,
                (0.33 - sfx_volume) / 0.33
            );
        }

        draw_set_color(c_gray);
        draw_roundrect(cx - 200, cy + 40, cx + 200, cy + 50, false);

        draw_set_color(sfx_col);
        draw_roundrect(
            cx - 200,
            cy + 40,
            cx - 200 + sfx_volume * 400,
            cy + 50,
            false
        );

        draw_set_color(make_color_rgb(255, 140, 0));
        draw_circle(cx - 200 + sfx_volume * 400, cy + 45, 9, false);


        // SAVE BUTTON
// SAVE BUTTON SPRITE
draw_sprite_ext(
    spr_pause_save_button,
    0,
    cx,
    cy + 130,
    4,
    4,
    0,
    c_white,
    1
);

// SAVE CHANGES TEXT
draw_set_color(make_color_rgb(0, 80, 35));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(cx, cy + 130, "SAVE CHANGES", 0.65, 0.65, 0);



        // UNSAVED CHANGES WARNING
        if (!settings_saved)
        {
            draw_set_color(c_yellow);
            draw_text(cx, cy + 190, "UNSAVED CHANGES");
        }


        // EXIT WARNING
        if (exit_warning)
        {
            draw_set_color(c_black);
            draw_rectangle(
                cx - 190,
                cy - 20,
                cx + 190,
                cy + 120,
                false
            );

            draw_set_color(c_white);
            draw_text(cx, cy, "DISCARD UNSAVED CHANGES?");

            draw_text(cx - 80, cy + 70, "DISCARD");
            draw_text(cx + 80, cy + 70, "KEEP EDITING");
        }
    }


    // RESET DRAW SETTINGS
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
