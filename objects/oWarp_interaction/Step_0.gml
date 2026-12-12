if place_meeting(x,y, obj_mainchara) and !instance_exists(oTransition_room)
{
	if keyboard_check(vk_enter) or scr_input_check(global.confirm, global.gamepad_confirm)
{
	keyboard_clear(global.confirm)
	keyboard_clear(vk_enter)
	var instantiated = instance_create_depth(0, 0, -9999, oTransition_room);
    instantiated.target_x = target_x;
	instantiated.target_y = target_y-16; //the -16 is just because i changed the origin from the feet to the head so it's temporary
	instantiated.target_room = target_room;
	instantiated.sound = sound;
	instantiated.can_move_after = can_move_after;
    instantiated.target_facing = target_facing;
	
	if instance_exists(mainchara)
	{
	instantiated.mainchara = mainchara
    instantiated.mainchara_image = mainchara_image
    if lock_character
	mainchara.can_move = false;
	}
	audio_play_sound(sound,1,false)



}
}