//obj_chapter_select step even
global.fake = 0;

// Step Event
window_set_caption("Deltarune")
if !anim_start
{
if !confirmed_a_chapter
{
if (scr_input_check_pressed(global.up, global.gamepad_up)) 
{
    audio_play_sound(snd_menumove,10,false)
	if selected_chapter != 1
	{
		selected_chapter--;
	}
	else
	selected_chapter = button_count

} 
else if (scr_input_check_pressed(global.down, global.gamepad_down)) 
{
	audio_play_sound(snd_menumove,10,false)
   if selected_chapter != button_count
   {
		selected_chapter++
	}
    else
	selected_chapter = 1;

}

// Handle keyboard input for selecting the button
if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
{

	keyboard_clear(global.confirm)
	scr_sound_play(snd_select)
	
	if selected_chapter != button_count
	confirmed_a_chapter = true;
	else
	game_end()
	
}

}
else
{

if (scr_input_check_pressed(global.cancel, global.gamepad_cancel))
{
    confirmed_a_chapter = false;
    selected_button = 0;

    snd_play_no_repeat(snd_swing);
}



if scr_input_check_pressed(global.left, global.gamepad_left)  //YES
{

scr_sound_play(snd_menumove)
selected_button = 0;
keyboard_clear(global.left)
}
if scr_input_check_pressed(global.right, global.gamepad_right) //NO
{
scr_sound_play(snd_menumove)
selected_button = 1;
keyboard_clear(global.right)
}

if scr_input_check_pressed(global.confirm, global.gamepad_confirm)
{
    //keyboard_clear(vk_enter)
	keyboard_clear(global.confirm)

if selected_button == 0 //If yes
{
scr_sound_play(snd_select)
anim_start = true
global.chapter = selected_chapter
}
else    //if no
{
snd_play_no_repeat(snd_swing)
confirmed_a_chapter = false;
selected_button = 0;
}
}



}
}

else
{
  
    menu_stretch = max(0, menu_stretch - 0.035);

    _alpha = max(0, _alpha - 0.02);

    audio_stop_sound(AUDIO_DRONE);
	snd_play_no_repeat(_chapter_noise[selected_chapter])
}

// Transition when nearly collapsed
if (anim_start && menu_stretch <= 0.01)
{
	x =99999; //just  make it so that it doesn't appear again
    if (!instance_exists(oTransition_room))
    {
        // Restore normal rendering before changing rooms
        application_surface_draw_enable(true);

        var trans = instance_create_depth(
            x, y, depth, oTransition_room
        );

        trans.target_room = rm_LOGO;
        trans.depth = -100;
        trans.target_y = -10000000;
    }
}

