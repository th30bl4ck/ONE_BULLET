start = true

move_speed = 1.5;

shoot_range = 400;

shoot_cd_max = room_speed * 1.2;
shoot_cd = irandom(shoot_cd_max); 

windup_max = round(room_speed * 0.7);
windup = 0;

state = 0; 

orbit_dir = choose(-1, 1);         
orbit_timer_max = room_speed * 2;  
orbit_timer = irandom(orbit_timer_max);

orbit_strength = 1.0;             
approach_strength = 0;           
desired_orbit_dist = 380;         


orbit_min = 140;
orbit_max = 260;


orbit_target = irandom_range(orbit_min, orbit_max);


orbit_dist_timer_max = room_speed * 2;   
orbit_dist_timer = irandom(orbit_dist_timer_max);

dist = 0;

orbit_dist_lerp = 0.04;

desired_orbit_dist = orbit_target;
// Alarm_0 can run before the first Step event assigns this threshold.
enter_range = desired_orbit_dist + 80;

image_xscale = 1.5;   
image_yscale = 1.3;

event_inherited();

event_inherited();

path = path_add();

px = obj_player.x;
py = obj_player.y;
shooter_dist = point_distance(x, y, px, py);

hp = 15;
