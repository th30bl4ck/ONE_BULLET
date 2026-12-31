var should_flash = hit_flash_timer > 0 && (hit_flash_timer mod 4 < 2);
var bounce_amount = 0;
if (move_bounce_active) {
    bounce_amount = sin(move_bounce_phase) * 1.0;
}
var draw_x = x + lengthdir_x(bounce_amount, move_bounce_dir + 90);
var draw_y = y + lengthdir_y(bounce_amount, move_bounce_dir + 90);

if (should_flash) {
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

if (state != "dying" && (combo_count > 0 || combo_ui_end > 0)) {
    var bar_w = 30;
    var bar_h = 5;
    var bar_x = floor(x - bar_w * 0.5);
    var bar_y = floor(bbox_bottom + 4);
    var pct = combo_count > 0 ? clamp(combo_timer / combo_timer_max, 0, 1) : 0;
    var danger = 1 - clamp(pct / 0.32, 0, 1);
    var alpha = combo_count > 0 ? 1 : combo_ui_end;
    var fill_col = merge_colour(merge_colour(make_colour_rgb(58, 235, 174), c_yellow, combo_heat), c_red, danger);

    draw_set_alpha(0.24 * alpha);
    draw_set_colour(c_aqua);
    draw_rectangle(bar_x - 2, bar_y - 2, bar_x + bar_w + 1, bar_y + bar_h + 1, false);
    draw_set_alpha(0.92 * alpha);
    draw_set_colour(make_colour_rgb(15, 20, 28));
    draw_rectangle(bar_x - 1, bar_y - 1, bar_x + bar_w + 1, bar_y + bar_h + 1, false);
    draw_set_colour(make_colour_rgb(31, 42, 50));
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);
    if (pct > 0) {
        draw_set_colour(fill_col);
        draw_rectangle(bar_x + 1, bar_y + 1, bar_x + max(1, floor((bar_w - 2) * pct)), bar_y + bar_h - 1, false);
        draw_set_alpha((combo_ui_bar_flash * 0.65 + danger * 0.12) * alpha);
        draw_set_colour(c_white);
        draw_rectangle(bar_x + 1, bar_y + 1, bar_x + max(1, floor((bar_w - 2) * pct)), bar_y + 2, false);
        if (combo_ui_bar_flash > 0) {
            draw_set_alpha(combo_ui_bar_flash * 0.55 * alpha);
            draw_set_colour(c_yellow);
            draw_rectangle(bar_x - 3, bar_y - 3, bar_x + bar_w + 2, bar_y + bar_h + 2, false);
        }
    }

    var pop = combo_ui_pop;
    var scale = 1 + pop * 0.42;
    var label = "x" + string(combo_count);
    var text_y = bar_y + 7;
    var text_col = merge_colour(c_white, make_colour_rgb(255, 222, 94), combo_heat);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_alpha(alpha);
    draw_set_colour(c_black);
    draw_text_transformed(x + 1, text_y + 1, label, scale, scale, 0);
    draw_set_colour(merge_colour(make_colour_rgb(53, 204, 255), c_yellow, combo_heat));
    draw_text_transformed(x, text_y, label, scale, scale, 0);
    draw_set_colour(text_col);
    draw_text_transformed(x, text_y, label, scale * 0.96, scale * 0.96, 0);

    if (combo_ui_milestone > 0) {
        var age = combo_ui_milestone_age / max(1, room_speed * 0.8);
        var pop_in = min(1, combo_ui_milestone_age / 5);
        var fade = 1 - age;
        var ms_scale = (0.75 + 0.25 * pop_in) * (1 + combo_ui_milestone_power * 0.18);
        var ms_y = bar_y - 19 - round(pop_in * 2);
        var ms_label = string(combo_ui_milestone) + " KILLS!";
        draw_set_alpha(fade);
        draw_set_colour(c_black);
        draw_text_transformed(x + 1, ms_y + 1, ms_label, ms_scale, ms_scale, 0);
        draw_set_colour(merge_colour(c_white, c_yellow, combo_ui_milestone_power));
        draw_text_transformed(x, ms_y, ms_label, ms_scale, ms_scale, 0);
        for (var k = 0; k < 4; k++) {
            var a = k * 90 + combo_ui_milestone_age * 8;
            var rr = 5 + combo_ui_milestone_age * 0.25;
            draw_set_alpha(fade * 0.8);
            draw_set_colour(c_yellow);
            draw_rectangle(x + lengthdir_x(rr, a), ms_y + 4 + lengthdir_y(rr, a), x + lengthdir_x(rr, a) + 1, ms_y + 5 + lengthdir_y(rr, a), false);
        }
    }
    draw_set_alpha(1);
    draw_set_colour(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

