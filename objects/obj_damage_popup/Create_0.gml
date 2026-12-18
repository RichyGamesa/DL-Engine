// obj_damage_popup Create Event

value = 0;
popup_color = c_white;

// Timing
popup_delay = 0;
popup_timer = 0;
popup_lifetime = 35;

// Movement
popup_start_y = y;
popup_hspeed = 6;
popup_vspeed = -5 - random(2);
popup_gravity = 1;

popup_bounces = 0;

// Animation
popup_scale = 1;
popup_stretch = 0;
popup_stretching = true;

// Disappearance
popup_kill_timer = 0;
popup_kill_active = false;
popup_kill = 0;

// Appearance
popup_alpha = 1;

// Render in front of characters.
depth = -100000;

with (obj_Overworld_Camera)
{
    shakex = 4;
    shakey = 4;
    shakesign = 1;
    shaketimer = 0;
}