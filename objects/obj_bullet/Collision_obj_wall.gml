if (state == "fired") {
    with (obj_bullet_fx) instance_destroy();
    scr_bullet_fx_emit(x, y, 6, direction + 180, 150, 2.4, 5, c_yellow, layer);
    speed = 0;
    hspeed = 0;
    vspeed = 0;
    state = "stuck";
}
