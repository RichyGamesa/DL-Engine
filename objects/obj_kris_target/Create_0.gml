//obj_kris_target create event
x = 0;
y = 0;

mainchara = obj_mainchara

if (instance_exists(mainchara))
{
    x = mainchara.x - 1.2;
    y = mainchara.y - 0.5;
}

// Main character directional sprites
sprite_down_main = mainchara.sprite_down_dark;
sprite_right_main = mainchara.sprite_right_dark;
sprite_up_main = mainchara.sprite_up_dark;
sprite_left_main = mainchara.sprite_left_dark;
sprite_slide_main = mainchara.sprite_slide_dark;

// Target directional sprites
sprite_down_target = spr_Kris_heartD;
sprite_right_target = spr_Kris_heartR;
sprite_up_target = spr_Kris_heartU;
sprite_left_target = spr_Kris_heartL;
sprite_slide_target = spr_kris_heart_slide;

depth = -9999;

xspd = 0;
yspd = 0;
move_spd = 1;

image_alpha = 1;
walk_spd = 1.2;
run_spd = 2.4;



hp_start = global.total_hp;
show_bar = false;

down_value = sprite_get_height(sMenu_dark);
down_speed = 15;