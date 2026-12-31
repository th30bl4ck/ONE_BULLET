var should_flash = hit_flash_timer > 0 && (hit_flash_timer mod 4 < 2);
var bounce_amount = 0;
if (move_bounce_active) {
    bounce_amount = sin(move_bounce_phase) * 1.0;
}
var draw_x = x + lengthdir_x(bounce_amount, move_bounce_dir + 90);
var draw_y = y + lengthdir_y(bounce_amount, move_bounce_dir + 90);

if (should_flash) {
    // Tint the sprite red and lower alpha to make the hit state obvious
    draw_sprite_ext(sprite_index, image_index, draw_x, draw_y, image_xscale, image_yscale, image_angle, c_red, 0.5);
} else if (dash_flash_timer > 0) {
    draw_sprite_ext(sprite_index, image_index, draw_x, draw_y, image_xscale, image_yscale, image_angle, c_white, 0.88);
} else {
    draw_sprite_ext(sprite_index, image_index, draw_x, draw_y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
if (dash_cd_timer > 0) {
    var w = 32;
    var pct = 1 - (dash_cd_timer / dash_cooldown);
    draw_rectangle_colour(x-16, y-24, x-16 + w*pct, y-20, c_white, c_white, c_white, c_white, false);
}

if (state != "dying" && combo_count > 1) {

    var bar_w = 24;
    var bar_h = 4;

    var bar_x = x - bar_w / 2;
    var bar_y = bbox_bottom + 4; 

    var pct = combo_timer / combo_timer_max;

    // Background
    draw_set_alpha(0.5);
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

    // Heat-based color
    var col = merge_colour(c_yellow, c_red, combo_heat);

    draw_set_alpha(1);
    draw_set_colour(col);
    draw_rectangle(
        bar_x,
        bar_y,
        bar_x + (bar_w * pct),
        bar_y + bar_h,
        false
    );

    // Combo number under bar
    draw_text(x, bar_y + 6, "x" + string(combo_count));
}

