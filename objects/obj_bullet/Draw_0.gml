var pulse = 0.5 + 0.5 * sin(fx_glow_phase + current_time * 0.012);
var glow = state == "recall" ? 0.48 : 0.28;
draw_set_alpha(glow + pulse * 0.08);
draw_circle_colour(x, y, 5 + pulse, c_yellow, c_orange, false);
draw_set_alpha(0.7);
draw_circle_colour(x, y, 2.5, c_white, c_yellow, false);
draw_set_alpha(1);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
