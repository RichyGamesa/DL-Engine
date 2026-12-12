// ==================================================
// obj_savepoint - STEP EVENT
// ==================================================

depth = -y;

// Interaction check.
scr_savepoint_check();

// ==================================================
// 2. SAVEPOINT MENU
// ==================================================

if (event == 1)
{
    if (!instance_exists(textbox))
    {
        event = 2;
		
		if play_sound
		snd_play(snd_heal)

        if (!instance_exists(obj_SavePointMenu))
        {
            var _menu = instance_create_depth(
                x, y, -500, obj_SavePointMenu
            );

            _menu.ignore_textbox = ignore_textbox;
        }
    }
}