
/// scr_equip_draw_stat_preview(_stats, _x, _y)

function scr_equip_draw_stat_preview(_stats, _x, _y)
{
    // ==================================================
    // CURRENT STATS
    // ==================================================

    var _base_atk = _stats.atk;
    var _base_df = _stats.df;
    var _base_mag = _stats.mag;

    var _preview_atk = _base_atk;
    var _preview_df = _base_df;
    var _preview_mag = _base_mag;

    var _can_equip = true;

    // ==================================================
    // SELECTED MEMBER
    // ==================================================

    var _member_name = global.party_order[selected_member_equip];
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return;

    var _member_index = _member_data.equipIndex;

    // ==================================================
    // WEAPON PREVIEW
    // ==================================================

    if (selecting_weapon)
    {
        _can_equip = global.weapon_characters[_member_index];

        if (_can_equip)
        {
            _preview_atk = _base_atk - _stats.weaponAtk + global.weaponattemp;
            _preview_df = _base_df - _stats.weaponDf + global.weapondftemp;
            _preview_mag = _base_mag - _stats.weaponMag + global.weaponmagtemp;
        }
    }

    // ==================================================
    // ARMOR PREVIEW
    // ==================================================

    if (selecting_armor)
    {
        _can_equip = global.armor_characters[_member_index];

        if (_can_equip)
        {
            var _old_atk;
            var _old_df;
            var _old_mag;

            if (selected_bar == 1)
            {
                _old_atk = _stats.armor1Atk;
                _old_df = _stats.armor1Df;
                _old_mag = _stats.armor1Mag;
            }
            else
            {
                _old_atk = _stats.armor2Atk;
                _old_df = _stats.armor2Df;
                _old_mag = _stats.armor2Mag;
            }

            _preview_atk = _base_atk - _old_atk + global.armorattemp;
            _preview_df = _base_df - _old_df + global.armordftemp;
            _preview_mag = _base_mag - _old_mag + global.armormagtemp;
        }
    }

    // ==================================================
	// DRAW STATS
	// ==================================================

	if (!selecting_weapon && !selecting_armor)
	{
	    draw_set_color(c_white);

	    draw_text_transformed(_x, _y + 58, string(_base_atk), 1.05, 1.05, 0);
	    draw_text_transformed(_x, _y + 82, string(_base_df), 1.05, 1.05, 0);
	    draw_text_transformed(_x, _y + 105, string(_base_mag), 1.05, 1.05, 0);
	}
	else if (!_can_equip)
	{
	    // Incompatible equipment: show current stats only.
	    draw_set_color(c_white);

	    draw_text_transformed(_x, _y + 58, string(_base_atk), 1.05, 1.05, 0);
	    draw_text_transformed(_x, _y + 82, string(_base_df), 1.05, 1.05, 0);
	    draw_text_transformed(_x, _y + 105, string(_base_mag), 1.05, 1.05, 0);
	}
	else
	{
	    // Compatible equipment: show preview and difference.
	    scr_equip_draw_stat_comparison(_x, _y + 58, _base_atk, _preview_atk, true);
	    scr_equip_draw_stat_comparison(_x, _y + 82, _base_df, _preview_df, true);
	    scr_equip_draw_stat_comparison(_x, _y + 105, _base_mag, _preview_mag, true);
	}

	draw_set_color(c_white);

}
