if (show_hint && keyboard_check_pressed(ord("E")))
{
    if (scr_shop(item_cost))
    {
        audio_play_sound(snd_buy, 1, false, global.sfx_volume);

        global.exorsizm = true;

        instance_destroy();
    }
}