//obj_savepoint create event
file = "filech" + string(global.chapter) + "_" + string(global.filechoiche);


IBox = noone;
event = 0

ignore_textbox = true

textbox = oTextbox_light;

image_alpha = 0.5;

if global.darkworld
{
textbox = oTextbox_dark;
image_alpha = 1;
}

play_sound = true;