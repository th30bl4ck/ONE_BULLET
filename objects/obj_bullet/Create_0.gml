state = "fired"; 
speed = 10;
if (!variable_global_exists("recall_speed")) {
    global.recall_speed = 6;
}
image_angle = direction; 
owner = other; 
solid = false; 

image_angle = direction - 90;

start_x = x;
start_y = y;
max_distance = 300;

scr_refresh_wall_tilemap();
var sound_instance = audio_play_sound(snd_fire_bullet, 1, false);
audio_sound_gain(sound_instance, global.sfx_volume, 0);
has_liquid_lead = false;
liquid_lead_pool = noone;

global.bullet_damage = 10;
fx_trail_timer = 0;
fx_was_recalling = false;
fx_glow_phase = random(360);

has_liquid_lead = false;
liquid_trail_timer = 0;
liquid_trail_delay = 3;
liquid_lead_pool = noone;

if (has_liquid_lead && state == "fired") {

    liquid_trail_timer--;

    if (liquid_trail_timer <= 0) {

        var pool = instance_create_layer(
            x,
            y,
            "Instances",
            obj_creep_pool
        );

        liquid_trail_timer = liquid_trail_delay;
    }
}
