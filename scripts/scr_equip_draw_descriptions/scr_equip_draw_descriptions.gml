/// scr_equip_draw_descriptions(_camera_x, _camera_y)

function scr_equip_draw_descriptions(_camera_x, _camera_y)
{
	var font = fnt_dt_mono_text_dark
	
    if (line_1 && selecting_bars)
    {
        scr_weaponinfo(weapon);
		
		draw_set_font(font);

		scr_draw_instant_darkworld_text(
			_camera_x + 35,
            _camera_y + 15,
            global.weapondesctemp,
			435,
            30,
		);
    }
    else if (line_2 && selecting_bars)
    {
        scr_armorinfo(armor_I);
		
		draw_set_font(font);

		scr_draw_instant_darkworld_text(
			_camera_x + 35,
            _camera_y + 15,
            global.armordesctemp,
			435,
            30,
		);
    }
    else if (line_3 && selecting_bars)
    {
        scr_armorinfo(armor_II);

        draw_set_font(font);

		scr_draw_instant_darkworld_text(
			_camera_x + 35,
            _camera_y + 15,
            global.armordesctemp,
			435,
            30,
		);
    }
}