if (combo_bonus) {
    var pulse = 0.5 + 0.5 * sin(combo_bonus_phase);
    draw_set_alpha(0.18 + pulse * 0.16);
    draw_set_colour(make_colour_rgb(72, 231, 255));
    draw_circle(x, y, 5 + pulse, false);
    draw_set_alpha(0.85);
    draw_set_colour(c_white);
    draw_circle(x, y, 3, false);
    draw_set_alpha(1);
    draw_set_colour(make_colour_rgb(93, 242, 255));
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_set_colour(c_white);
} else {
    draw_self();
}
