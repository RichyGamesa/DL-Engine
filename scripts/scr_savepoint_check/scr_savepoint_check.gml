/// scr_savepoint_check()
function scr_savepoint_check(){
	if (!place_meeting(x, y, obj_mainchara))
	    return;

	if (!obj_mainchara.can_move)
	    return;

	if (!scr_input_check_pressed(global.confirm, global.gamepad_confirm)
	&& !keyboard_check_pressed(vk_enter))
	    return;

	if (event != 0)
	    return;

	if (instance_exists(textbox))
	    return;

	// Clear input.
	keyboard_clear(global.confirm);
	keyboard_clear(vk_enter);

	// Start interaction.
	event = 1;

	with (obj_mainchara)
	{
	    Frozen = true;
	}

	// Create dialogue.
	scr_savepoint_dialogue();
}