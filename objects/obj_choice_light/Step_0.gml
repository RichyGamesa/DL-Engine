//step event

depth = -902

 textbox_x = obj_Overworld_Camera.x + 13;
 
 

//move the soul and change the selected variable
if choice_number != 1
{
if !instance_exists(obj_heart)
{
var soul = instance_create_depth(textbox_x + 140,textbox_y + 28,-903,obj_heart)
soul.image_xscale = 0.5;
soul.image_yscale = 0.5;
}
else
{
var soul = obj_heart	
}

if choice_number > 1
{
if scr_input_check_pressed(global.left, global.gamepad_left)
{
	keyboard_clear(global.left)
	var _pos = get_choice_end(
    choice_1,
    textbox_x + 8,
    textbox_y + 28,
    75,
    10
	);

	soul.x = _pos[0];
	soul.y = textbox_y + 28;
	selected_choice = 1;
	snd_play(snd_menumove)
}
if scr_input_check_pressed(global.right, global.gamepad_right)
{
	keyboard_clear(global.right)

	soul.x = 225;
	soul.y = textbox_y + 28;
	selected_choice = 2;
	snd_play(snd_menumove)
}
if choice_number > 2
{
if scr_input_check_pressed(global.up, global.gamepad_up)
{
	keyboard_clear(global.up)
	var _pos = get_choice_end(
    choice_3,
    textbox_x + 125 - string_length(choice_3),
    textbox_y + 1,
    200,
    10
	);

	soul.x = textbox_x + 140;
	soul.y = _pos[1];
	selected_choice = 3
	snd_play(snd_menumove)
}
}
if choice_number > 3
{
if scr_input_check_pressed(global.down, global.gamepad_down)
{
	keyboard_clear(global.down)
    var _pos = get_choice_end(
    choice_4,
    textbox_x + 125 - string_length(choice_4),
    textbox_y + (string_width(choice_4) > 200 ? 33 : 45),
    200,
    10
	);

	soul.x = textbox_x + 140;
	soul.y = textbox_y + 35;
	selected_choice = 4;
	snd_play(snd_menumove)
}
}
}
}
else
{
if !instance_exists(obj_heart)
{
var soul = instance_create_depth(textbox_x + 140,textbox_y + 28,-1000,obj_heart)
soul.image_xscale = 0.5;
soul.image_yscale = 0.5;
}
else
{
var soul = obj_heart	
}	
selected_choice = 1;
}

//confirming the choice
if selected_choice != 0
{
if keyboard_check(vk_enter) or scr_input_check(global.confirm, global.gamepad_confirm)
{
	keyboard_clear(vk_enter)
	keyboard_clear(global.confirm)
	

global.selected_choice = selected_choice;

snd_play(snd_select)

if instance_exists(obj_heart)
instance_destroy(obj_heart)

instance_destroy()
}
}

/*if global.selected_choice != 0
{

instance_destroy(obj_heart)
instance_destroy()
}