var a = clamp(life / life_max, 0, 1);
draw_set_alpha(a * 0.28);
draw_circle_colour(x, y, fx_radius + 2, fx_colour, fx_colour, false);
draw_set_alpha(a);
draw_set_color(fx_colour);
draw_rectangle(x - fx_radius, y - fx_radius, x + fx_radius, y + fx_radius, false);
draw_set_color(c_white);
draw_set_alpha(1);
