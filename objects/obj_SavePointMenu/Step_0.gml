depth = -900

if !instance_exists(textbox) or ignore_textbox 
{
if SaveState == 0 
{
	if !instance_exists(obj_heart)
	{
	instance_create_depth(obj_Overworld_Camera.x + 80, obj_Overworld_Camera.y + 115,-901,obj_heart)
	obj_heart.image_xscale = 0.5
	obj_heart.image_yscale = 0.5
	}
	if scr_input_check_pressed(global.left, global.gamepad_left)
	{
	selected = 0
	obj_heart.x = obj_Overworld_Camera.x + 80
	}
	if scr_input_check_pressed(global.right, global.gamepad_right)
	{
	selected = 1	
	obj_heart.x = obj_Overworld_Camera.x + 170
	}
	
	if scr_input_check_pressed(global.confirm, global.gamepad_confirm) or keyboard_check_pressed(vk_enter)
	{
	keyboard_clear(global.confirm)
	keyboard_clear(vk_enter)
	if selected == 0
	{
	global.PlayerLastName = global.PlayerName
    global.PlayerLastLv = global.PlayerLV
	global.PlayerLastTime = global.PlayerTime	
	
    global.PlayerLastZone = global.PlayerZone
	global.PlayerLastRoom = global.PlayerRoom
   
	SaveState = 1
	SAVE();
	audio_play_sound(Save, 20, false);
	}
	if selected == 1
	{
	if instance_exists(obj_heart)
    instance_destroy(obj_heart)
	instance_destroy();
	if instance_exists(obj_mainchara)
	obj_mainchara.can_move = true;
	if instance_exists(obj_savepoint)
	obj_savepoint.event = 0	
	}
	}
	
	if scr_input_check_pressed(global.cancel, global.gamepad_cancel)
	{
	keyboard_clear(global.cancel)
	keyboard_clear(vk_shift)
	
	if instance_exists(obj_heart)
    instance_destroy(obj_heart)
	
	instance_destroy();
	if instance_exists(obj_mainchara)
	obj_mainchara.can_move = true;
	if instance_exists(obj_savepoint)
	obj_savepoint.event = 0	
	}
}
if SaveState == 1
{

border_color = c_yellow	
	
if instance_exists(obj_heart)
instance_destroy(obj_heart)

if scr_input_check_pressed(global.confirm, global.gamepad_confirm) or scr_input_check_pressed(global.cancel, global.gamepad_cancel)
{
	keyboard_clear(global.cancel)
	keyboard_clear(vk_shift)
	keyboard_clear(global.confirm)
	keyboard_clear(vk_enter)
	if instance_exists(obj_heart)
    instance_destroy(obj_heart)
	instance_destroy();
	if instance_exists(obj_mainchara)
	obj_mainchara.can_move = true;
	if instance_exists(obj_savepoint)
	obj_savepoint.event = 0		
}
}
}