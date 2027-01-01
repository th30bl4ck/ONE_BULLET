if (!variable_global_exists("xp_attract_range")) {
    global.xp_attract_range = 32;
}

attract_range = global.xp_attract_range;


attract_range = global.xp_attract_range;   // how close the player must be
attract_speed = 2;    // how fast it moves toward the player

image_xscale = 0.5;
image_yscale = 0.5;
combo_bonus = false;
combo_bonus_phase = irandom(359);
