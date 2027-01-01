function scr_bullet_fx_emit(_x, _y, _count, _dir, _spread, _speed, _life, _colour, _layer, _is_trail = false) {
    if (!layer_exists(_layer)) {
        if (layer_exists("Instances")) {
            _layer = "Instances";
        } else {
            return;
        }
    }

    _count = min(_count, 12);
    for (var i = 0; i < _count; i++) {
        var p = instance_create_layer(_x + random_range(-1, 1), _y + random_range(-1, 1), _layer, obj_bullet_fx);
        p.direction = _dir + random_range(-_spread, _spread);
        p.speed = random_range(_speed * 0.55, _speed);
        p.life_max = _life + irandom(3);
        p.life = p.life_max;
        p.fx_colour = _colour;
        p.fx_radius = choose(1, 1, 2);
        p.is_trail = _is_trail;
    }
}
