function scr_combo_kill_feedback(_p) {
    if (!instance_exists(_p)) return;
    _p.combo_ui_pop = min(1.45, 0.72 + _p.combo_heat * 0.45);
    _p.combo_ui_flash = 1;
    _p.combo_ui_bar = 1;
    _p.combo_ui_bar_flash = 1;

    if ((_p.combo_count mod 5) == 0) {
        _p.combo_ui_milestone = _p.combo_count;
        _p.combo_ui_milestone_age = 0;
        _p.combo_ui_milestone_power = clamp(_p.combo_count / 20, 0.25, 1);
    }
}
