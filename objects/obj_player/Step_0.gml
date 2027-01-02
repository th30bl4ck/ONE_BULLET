if (instance_exists(obj_pause_machanic))
{
    if (obj_pause_machanic.game_pause)
    {
        exit;
    }
}

if (!variable_instance_exists(id, "state")) state = "alive";
if (!variable_instance_exists(id, "input_locked")) input_locked = false;

if (!variable_instance_exists(id, "invuln")) invuln = 0;

if (!variable_instance_exists(id, "hit_flash_timer")) hit_flash_timer = 0;
if (!variable_instance_exists(id, "move_bounce_active")) move_bounce_active = false;
move_bounce_active = false;

if (!variable_instance_exists(id, "is_dashing")) is_dashing = false;
if (!variable_instance_exists(id, "dash_timer")) dash_timer = 0;
if (!variable_instance_exists(id, "dash_cd_timer")) dash_cd_timer = 0;
if (!variable_instance_exists(id, "dash_dir")) dash_dir = 0;

if (!variable_instance_exists(id, "can_shoot")) can_shoot = true;
if (!variable_instance_exists(id, "bullet_id")) bullet_id = noone;
if (!variable_instance_exists(id, "bullet_pickup_shoot_delay")) bullet_pickup_shoot_delay = 8;
if (!variable_instance_exists(id, "bullet_pickup_shoot_timer")) bullet_pickup_shoot_timer = 0;
if (!variable_instance_exists(id, "has_creep_bullet_item")) has_creep_bullet_item = false;
if (!variable_global_exists("liquid_lead")) global.liquid_lead = false;

if (global.note_open) exit;

var player_spawn_layer = layer;
if (!layer_exists(player_spawn_layer) && layer_exists("Instances")) {
    player_spawn_layer = "Instances";
}



// =========================
// TILEMAP SETUP 
// =========================
scr_refresh_wall_tilemap();


// =========================
// DEATH SEQUENCE
// =========================
if (state == "dying") {

    input_locked = true;

    hspeed = 0;
    vspeed = 0;

    with (obj_enemy_walker) instance_destroy();
    with (obj_XP) instance_destroy();
    with (obj_XP_bar) instance_destroy();
    with (obj_enemy_dasher) instance_destroy();
    with (obj_enemy_shooter) instance_destroy();
    with (obj_enemy_splitter) instance_destroy();
    for (var i = 0; i < 5; i++)
    {
        with (obj_enemy_splitter_kids) instance_destroy();
    }
    for (var i = 0; i < 5; i++)
    {
        with (obj_enemy_splitter_kids_1) instance_destroy();
    }
    with (obj_enemy_shielder) instance_destroy();
    with (obj_enemy_shield) instance_destroy();

    var cam = view_camera[0];

    if (!death_cam_locked) {
        death_cam_x = camera_get_view_x(cam);
        death_cam_y = camera_get_view_y(cam);
        death_cam_locked = true;
    }

    var cam_w = camera_get_view_width(cam);
    var cam_h = camera_get_view_height(cam);

    var sw = sprite_get_width(sprite_index);
    var sh = sprite_get_height(sprite_index);

    var target_w = sw * 4;
    var target_h = sh * 4;

    if (cam_w > target_w) {
        cam_w *= 0.98;
        cam_h *= 0.98;
        camera_set_view_size(cam, cam_w, cam_h);
    }

    cam_w = camera_get_view_width(cam);
    cam_h = camera_get_view_height(cam);

    var target_x = x - cam_w * 0.45;
    var target_y = y - cam_h * 0.45;

    death_cam_x = lerp(death_cam_x, target_x, 0.2);
    death_cam_y = lerp(death_cam_y, target_y, 0.2);

    camera_set_view_pos(cam, death_cam_x, death_cam_y);

    if (image_index >= image_number - 1) {
        game_restart();
    }

    global.player_health.current = 0;
    hp_display = 0;

    exit;
}



if (invuln > 0) invuln -= 1;
if (hit_flash_timer > 0) hit_flash_timer -= 1;

global.player_health.current = clamp(global.player_health.current, 0, global.player_health.max);
player_health_sync_aliases();

if (hp <= 0 && state != "dying") {
    state = "dying";
    sprite_index = spr_player_death;
    image_index = 0;
    image_speed = 1;
    hp_display = 0;
    exit;
}


// =========================
// LEVEL UP MENU
// =========================
if (global.levelup_active)
{
    hspeed = 0;
    vspeed = 0;
    is_dashing = false;

    if (keyboard_check_pressed(ord("1")))
    {
        scr_apply_upgrade(global.choice_1);
        close_levelup_menu();
    }

    if (keyboard_check_pressed(ord("2")))
    {
        scr_apply_upgrade(global.choice_2);
        close_levelup_menu();
    }

    exit;
}


// =========================
// MOVEMENT LOCK
// =========================
if (input_locked) {
    hspeed = 0;
    vspeed = 0;
    exit;
}


// =========================
// INPUT
// =========================
var h = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var v = keyboard_check(ord("S")) - keyboard_check(ord("W"));

if (v == -1 && h == 1) sprite_index = spr_topright;
else if (v == 1 && h == 1) sprite_index = spr_downright;
else if (v == 1 && h == -1) sprite_index = spr_downleft;
else if (v == -1 && h == -1) sprite_index = spr_topleft;
else if (v == -1 && h == 0) sprite_index = spr_back;
else if (v == 0 && h == 1) sprite_index = spr_right;
else if (v == 1 && h == 0) sprite_index = spr_player;
else if (v == 0 && h == -1) sprite_index = spr_left;
else {
    sprite_index = spr_player_idle
}


// =========================
// MOVEMENT
// =========================
var move_x = 0;
var move_y = 0;

if (!is_dashing) {
    var dir = point_direction(0,0, h, v);
    if (h != 0 || v != 0) {
        move_x = lengthdir_x(move_speed, dir);
        move_y = lengthdir_y(move_speed, dir);
    }
}


// =========================
// DASH
// =========================
if (keyboard_check_pressed(vk_shift) && dash_cd_timer <= 0 && !is_dashing) {

    dash_dir = point_direction(0,0, h, v);
    if (h == 0 && v == 0) dash_dir = image_angle;

    is_dashing = true;
    dash_timer = dash_time;
    dash_cd_timer = dash_cooldown;
    dash_fx_was_dashing = true;
    dash_trail_timer = 0;
    dash_flash_timer = 3;
    if (layer_exists(player_spawn_layer)) {
        var dash_ring = instance_create_layer(x, y, player_spawn_layer, obj_dash_ring);
        dash_ring.depth = depth + 2;
        dash_ring.ring_colour = c_white;
    }
    scr_bullet_fx_emit(x, y, 8, dash_dir + 180, 180, 2.1, 9, c_white, layer);
    scr_bullet_fx_emit(x, y, 3, dash_dir + 180, 180, 3.0, 7, c_white, layer);
}

if (is_dashing) {
    move_x += lengthdir_x(dash_speed, dash_dir);
    move_y += lengthdir_y(dash_speed, dash_dir);

    dash_timer--;
    if (dash_timer <= 0) {
        is_dashing = false;
    }
}


// =========================
// COLLISION 
// =========================
function player_wall_collision(_x, _y) {
    var left   = bbox_left   + (_x - x);
    var right  = bbox_right  + (_x - x);
    var top    = bbox_top    + (_y - y);
    var bottom = bbox_bottom + (_y - y);

    return scr_wall_overlaps_rect(left, top, right, bottom);
}

function player_try_unstuck_from_wall() {
    if (!player_wall_collision(x, y)) return false;

    for (var r = 1; r <= 32; r++) {
        for (var dx = -r; dx <= r; dx++) {
            for (var dy = -r; dy <= r; dy++) {
                if (abs(dx) != r && abs(dy) != r) continue;

                if (!player_wall_collision(x + dx, y + dy)) {
                    x += dx;
                    y += dy;
                    is_dashing = false;
                    dash_timer = 0;
                    return true;
                }
            }
        }
    }

    return false;
}


// =========================
// APPLY MOVEMENT
// =========================
player_try_unstuck_from_wall();

var move_start_x = x;
var move_start_y = y;

if (move_x != 0) {
    var next_x = x + move_x;

    if (!player_wall_collision(next_x, y)) {
        x = next_x;
    } else {
        var step_x = sign(move_x);
        while (!player_wall_collision(x + step_x, y)) {
            x += step_x;
        }
        is_dashing = false;
        dash_timer = 0;
    }
}

if (move_y != 0) {
    var next_y = y + move_y;

    if (!player_wall_collision(x, next_y)) {
        y = next_y;
    } else {
        var step_y = sign(move_y);
        while (!player_wall_collision(x, y + step_y)) {
            y += step_y;
        }
        is_dashing = false;
        dash_timer = 0;
    }
}


var traveled = point_distance(move_start_x, move_start_y, x, y);
move_bounce_active = traveled > 0.01;
if (traveled > 0.01) {
    move_bounce_dir = point_direction(move_start_x, move_start_y, x, y);
    move_bounce_phase += traveled * 0.06;
}

if (is_dashing) {
    dash_trail_timer++;
    if (dash_trail_timer >= 2) {
        dash_trail_timer = 0;
        var trail_count = instance_number(obj_player_afterimage);
        if (trail_count < 10) {
            if (layer_exists(player_spawn_layer)) {
                var ghost = instance_create_layer(x, y, player_spawn_layer, obj_player_afterimage);
                ghost.sprite_index = sprite_index;
                ghost.image_index = image_index;
                ghost.image_xscale = image_xscale;
                ghost.image_yscale = image_yscale;
                ghost.image_angle = image_angle;
                ghost.depth = depth + 1;
            }
        }
        scr_bullet_fx_emit(x - lengthdir_x(5, dash_dir), y - lengthdir_y(5, dash_dir), 1, dash_dir + 180, 24, 1.3, 7, c_white, layer, true);
    }
}

if (dash_fx_was_dashing && !is_dashing) {
    if (layer_exists(player_spawn_layer)) {
        var end_ring = instance_create_layer(x, y, player_spawn_layer, obj_dash_ring);
        end_ring.depth = depth + 2;
        end_ring.ring_colour = c_yellow;
    }
    scr_bullet_fx_emit(x, y, 6, dash_dir + 180, 180, 1.8, 10, c_yellow, layer);
    scr_bullet_fx_emit(x, y, 2, dash_dir + 180, 180, 2.7, 8, c_white, layer);
    dash_fx_was_dashing = false;
}

if (dash_flash_timer > 0) dash_flash_timer--;
if (traveled > 0.01 && !is_dashing) {
    walk_dust_timer++;
    if (walk_dust_timer >= 8) {
        walk_dust_timer = 0;
        var dust_x = x - lengthdir_x(4, move_bounce_dir);
        var dust_y = y - lengthdir_y(4, move_bounce_dir);
        scr_bullet_fx_emit(dust_x, dust_y, 1, move_bounce_dir + 180, 32, 0.65, 5, make_color_rgb(120, 135, 105), layer, true);
    }
} else if (!is_dashing) walk_dust_timer = 0;


// =========================
// COOLDOWNS
// =========================
if (dash_cd_timer > 0) dash_cd_timer--;
if (bullet_pickup_shoot_timer > 0) {
    bullet_pickup_shoot_timer--;
    if (bullet_pickup_shoot_timer <= 0) {
        can_shoot = true;
    }
}


// =========================
// SHOOT / RECALL 
// =========================

if (can_shoot && bullet_pickup_shoot_timer <= 0 && (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space))) {
    var dir = point_direction(x, y, mouse_x, mouse_y);

    var bx = x + lengthdir_x(12, dir);
    var by = y + lengthdir_y(12, dir);

    // Brief barrel flash and a tight radioactive muzzle burst.
    scr_bullet_fx_emit(bx, by, 7, dir, 32, 2.4, 9, c_yellow, layer);
    scr_bullet_fx_emit(bx, by, 2, dir, 12, 1.1, 12, c_white, layer);

    var bullet_spawn_layer = shoot_layer;
    if (!layer_exists(bullet_spawn_layer)) bullet_spawn_layer = player_spawn_layer;
    if (!layer_exists(bullet_spawn_layer)) bullet_spawn_layer = "Instances";
    if (!layer_exists(bullet_spawn_layer)) exit;
    bullet_id = instance_create_layer(bx, by, bullet_spawn_layer, obj_bullet);
    bullet_id.direction = dir;
    bullet_id.speed = global.player_bullet_speed;
    bullet_id.owner = id;

 bullet_id.start_x = bullet_id.x;
bullet_id.start_y = bullet_id.y;
bullet_id.max_distance = global.bullet_max_distance;
bullet_id.state = "fired";

// Liquid Lead item effect
bullet_id.has_liquid_lead = global.liquid_lead;

can_shoot = false;
}

if (keyboard_check_pressed(ord("R"))) {
    if (instance_exists(bullet_id)) {
        if (bullet_id.state != "orbit") {
            bullet_id.state = "recall";
        }
    }
}


// =========================
// COMBO / VISUALS
// =========================
if (combo_timer > 0) combo_timer--;
else if (combo_count > 0) {
    combo_count = 0;
    combo_heat = 0;
    combo_ui_end = 1;
}

combo_ui_pop = max(0, combo_ui_pop - 0.14);
combo_ui_flash = max(0, combo_ui_flash - 0.09);
combo_ui_bar = max(0, combo_ui_bar - 0.12);
combo_ui_bar_flash = max(0, combo_ui_bar_flash - 0.16);
combo_ui_end = max(0, combo_ui_end - 0.08);
if (combo_ui_milestone > 0) {
    combo_ui_milestone_age++;
    if (combo_ui_milestone_age > room_speed * 0.8) combo_ui_milestone = 0;
}

if (combo_count == 5 || combo_count == 10) {
    camera_shake = 4;
}

if (combo_count >= 10) {
    game_speed = 0.9;
}

player_health_update_visuals();


// ==========================
// NPC DIALOGUE INTERACTION
// ==========================

if (keyboard_check_pressed(ord("E")))
{
    var shop = instance_nearest(x, y, obj_shopkeeper);
    var kyle = instance_nearest(x, y, obj_bandage_man_kyle);

    var chosen_npc = noone;
    var closest_distance = 48;

    // Check distance to shopkeeper
    if (shop != noone)
    {
        var shop_distance = point_distance(x, y, shop.x, shop.y);

        if (shop_distance < closest_distance)
        {
            closest_distance = shop_distance;
            chosen_npc = shop;
        }
    }

    // Check distance to Kyle
    if (kyle != noone)
    {
        var kyle_distance = point_distance(x, y, kyle.x, kyle.y);

        if (kyle_distance < closest_distance)
        {
            closest_distance = kyle_distance;
            chosen_npc = kyle;
        }
    }

    // Start the chosen NPC's dialogue
    if (chosen_npc != noone)
    {
        var d = instance_find(obj_dialouge_controller, 0);

        if (d != noone)
        {
            d.dialogue_lines = chosen_npc.dialogue;
            d.line_index = 0;
            d.text_pos = 0;
            d.portrait = chosen_npc.portrait;
            d.active = true;
        }
    }
}
