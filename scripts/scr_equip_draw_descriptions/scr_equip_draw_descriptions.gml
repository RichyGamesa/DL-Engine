
/// scr_equip_draw_descriptions(_camera_x, _camera_y)

function scr_equip_draw_descriptions(_camera_x, _camera_y, font = fnt_dt_mono_text_dark)
{
	if (selecting_person)
	return;
	
    var _description = "";

    // ==================================================
    // EQUIPMENT LIST DESCRIPTION
    // ==================================================

    if (selecting_weapon && !selecting_bars)
    {
        var _weapon_count = array_length(global.weapons);

        if (weapon_selected >= 0 && weapon_selected < _weapon_count)
        {
            var _selected_weapon = global.weapons[weapon_selected];

            scr_weaponinfo(_selected_weapon);

            _description = global.weapondesctemp;
        }
    }
    else if (selecting_armor && !selecting_bars)
    {
        var _armor_count = array_length(global.armors);

        if (armor_selected >= 0 && armor_selected < _armor_count)
        {
            var _selected_armor = global.armors[armor_selected];

            scr_armorinfo(_selected_armor);

            _description = global.armordesctemp;
        }
    }

    // ==================================================
    // EQUIPPED ITEM DESCRIPTION (BARS)
    // ==================================================

    else if (selecting_bars)
    {
        if (line_1)
        {
            scr_weaponinfo(weapon);
            _description = global.weapondesctemp;
        }
        else if (line_2)
        {
            scr_armorinfo(armor_I);
            _description = global.armordesctemp;
        }
        else if (line_3)
        {
            scr_armorinfo(armor_II);
            _description = global.armordesctemp;
        }
    }

    // ==================================================
    // DRAW DESCRIPTION
    // ==================================================

    if (_description != "")
    {
        draw_set_font(font);

        scr_draw_instant_darkworld_text(
            _camera_x + 20,
            _camera_y + 10,
            _description
        );
    }

    draw_set_color(c_white);
}
