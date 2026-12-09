/// scr_equip_draw_equipment(_x, _y, _font, _camera_x, _camera_y, _member_name)

function scr_equip_draw_equipment(_x, _y, _font, _camera_x, _camera_y, _member_name) 
{
    draw_set_font(_font);
    draw_set_color(c_white);

    // ==================================================
    // SELECTION STATE
    // ==================================================

    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return;

    var _member_index = _member_data.equipIndex;

	var _weapon_selected = selecting_weapon && !selecting_bars;

	var _armor1_selected =
	    selecting_armor && !selecting_bars && selected_bar == 1;

	var _armor2_selected =
	    selecting_armor && !selecting_bars && selected_bar == 2;

	var _is_selecting_equipment =
	    _weapon_selected || _armor1_selected || _armor2_selected;


    // ==================================================
    // CURRENT MEMBER EQUIPMENT
    // ==================================================

    scr_find_equipment(_member_name);

    var _stats = scr_equip_get_member_stats(_member_name);

    if (is_undefined(_stats))
        return;

    // ==================================================
    // EQUIPMENT ICON AND NAMES
    // ==================================================

    // Weapon icon.
    if (!selecting_bars || selected_bar != 0)
    {
        draw_sprite_ext(
            _stats.attackIcon, 0,
            _x + 157, _y - 57,
            2, 2, 0, c_white, 1
        );
    }

    draw_text(
        _x + 220,
        _y - 52.5,
        weapon == " " ? "-------" : weapon
    );

    // Armor 1.
    if (!selecting_bars || selected_bar != 1)
    {
        draw_sprite_ext(
            spr_simbol_shield_I, 0,
            _x + 157, _y - 23,
            2, 2, 0, c_white, 1
        );
    }

    draw_text(
        _x + 220,
        _y - 23,
        armor_I == " " ? "-------" : armor_I
    );

    // Armor 2.
    if (!selecting_bars || selected_bar != 2)
    {
        draw_sprite_ext(
            spr_simbol_shield_II, 0,
            _x + 157, _y + 7,
            2, 2, 0, c_white, 1
        );
    }

    draw_text(
        _x + 220,
        _y + 7,
        armor_II == " " ? "-------" : armor_II
    );


    // ==================================================
    // WEAPON ABILITY
    // ==================================================

    // Current weapon.
    scr_weaponinfo(weapon);

    var _current_weapon_ability = global.weaponabilitytemp;
    var _current_weapon_icon = global.weaponabilityicontemp;

    // Preview weapon.
    var _display_weapon = _weapon_selected
        ? global.weapons[weapon_selected]
        : weapon;

    scr_weaponinfo(_display_weapon);

    var _preview_weapon_ability = global.weaponabilitytemp;
    var _preview_weapon_icon = global.weaponabilityicontemp;
    var _preview_weapon_description = global.weapondesctemp;

    var _weapon_can_equip = global.weapon_characters[_member_index];

    var _weapon_ability = _current_weapon_ability;
    var _weapon_icon = _current_weapon_icon;

    var _weapon_icon_color = c_orange;
    var _weapon_text_color = c_white;

    var _current_weapon_has_ability =
        _current_weapon_ability != " "
        && _current_weapon_ability != "";

    var _preview_weapon_has_ability =
        _preview_weapon_ability != " "
        && _preview_weapon_ability != "";

    // Compatible weapon preview.
    if (_weapon_selected && _weapon_can_equip)
    {
        _weapon_ability = _preview_weapon_ability;
        _weapon_icon = _preview_weapon_icon;

        if (_preview_weapon_has_ability)
        {
            if (_preview_weapon_ability != _current_weapon_ability)
            {
                _weapon_icon_color = c_yellow;
                _weapon_text_color = c_yellow;
            }
        }
        else if (_current_weapon_has_ability)
        {
            _weapon_icon_color = c_red;
            _weapon_text_color = c_red;
        }
        else
        {
            _weapon_icon_color = c_white;
            _weapon_text_color = c_white;
        }
    }
    else if (!_current_weapon_has_ability)
    {
        _weapon_icon_color = #404040;
        _weapon_text_color = #404040;
    }

    // Inactive weapon row.
    var _weapon_active = !_is_selecting_equipment || _weapon_selected;

    if (!_weapon_active)
    {
        _weapon_icon_color = #404040;
        _weapon_text_color = #404040;
    }

    scr_equip_draw_ability(
        _weapon_icon,
        _weapon_ability,
        _x - 71,
        _y + 146,
        _weapon_icon_color,
        _weapon_text_color
    );

    // Weapon description.
    if (_weapon_selected || (line_1 && !selecting_person))
    {
        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            _preview_weapon_description,
            30, 435,
            1, 1, 0
        );
    }


    // ==================================================
    // ARMOR SLOT 1
    // ==================================================

    // Current armor.
    scr_armorinfo(armor_I);

    var _current_armor1_ability = global.armorabilitytemp;
    var _current_armor1_icon = global.armorabilityicontemp;

    // Preview armor.
    var _armor1 = _armor1_selected
        ? global.armors[armor_selected]
        : armor_I;

    scr_armorinfo(_armor1);

    var _preview_armor1_ability = global.armorabilitytemp;
    var _preview_armor1_icon = global.armorabilityicontemp;

    var _armor1_can_equip = global.armor_characters[_member_index];

    var _armor1_ability = _current_armor1_ability;
    var _armor1_icon = _current_armor1_icon;

    var _armor1_icon_color = c_orange;
    var _armor1_text_color = c_white;

    var _current_armor1_has_ability =
        _current_armor1_ability != " "
        && _current_armor1_ability != "";

    var _preview_armor1_has_ability =
        _preview_armor1_ability != " "
        && _preview_armor1_ability != "";

    // Compatible armor preview.
    if (_armor1_selected && _armor1_can_equip)
    {
        _armor1_ability = _preview_armor1_ability;
        _armor1_icon = _preview_armor1_icon;

        if (_preview_armor1_has_ability)
        {
            if (_preview_armor1_ability != _current_armor1_ability)
            {
                _armor1_icon_color = c_yellow;
                _armor1_text_color = c_yellow;
            }
        }
        else if (_current_armor1_has_ability)
        {
            _armor1_icon_color = c_red;
            _armor1_text_color = c_red;
        }
        else
        {
            _armor1_icon_color = c_white;
            _armor1_text_color = c_white;
        }
    }
    else if (!_current_armor1_has_ability)
    {
        _armor1_icon_color = #404040;
        _armor1_text_color = #404040;
    }

    // Inactive armor row.
    var _armor1_active = !_is_selecting_equipment || _armor1_selected;

    if (!_armor1_active)
    {
        _armor1_icon_color = #404040;
        _armor1_text_color = #404040;
    }

    scr_equip_draw_ability(
        _armor1_icon,
        _armor1_ability,
        _x - 71,
        _y + 173,
        _armor1_icon_color,
        _armor1_text_color
    );


    // ==================================================
    // ARMOR SLOT 2
    // ==================================================

    // Current armor.
    scr_armorinfo(armor_II);

    var _current_armor2_ability = global.armorabilitytemp;
    var _current_armor2_icon = global.armorabilityicontemp;

    // Preview armor.
    var _armor2 = _armor2_selected
        ? global.armors[armor_selected]
        : armor_II;

    scr_armorinfo(_armor2);

    var _preview_armor2_ability = global.armorabilitytemp;
    var _preview_armor2_icon = global.armorabilityicontemp;

    var _armor2_can_equip = global.armor_characters[_member_index];

    var _armor2_ability = _current_armor2_ability;
    var _armor2_icon = _current_armor2_icon;

    var _armor2_icon_color = c_orange;
    var _armor2_text_color = c_white;

    var _current_armor2_has_ability =
        _current_armor2_ability != " "
        && _current_armor2_ability != "";

    var _preview_armor2_has_ability =
        _preview_armor2_ability != " "
        && _preview_armor2_ability != "";

    // Compatible armor preview.
    if (_armor2_selected && _armor2_can_equip)
    {
        _armor2_ability = _preview_armor2_ability;
        _armor2_icon = _preview_armor2_icon;

        if (_preview_armor2_has_ability)
        {
            if (_preview_armor2_ability != _current_armor2_ability)
            {
                _armor2_icon_color = c_yellow;
                _armor2_text_color = c_yellow;
            }
        }
        else if (_current_armor2_has_ability)
        {
            _armor2_icon_color = c_red;
            _armor2_text_color = c_red;
        }
        else
        {
            _armor2_icon_color = c_white;
            _armor2_text_color = c_white;
        }
    }
    else if (!_current_armor2_has_ability)
    {
        _armor2_icon_color = #404040;
        _armor2_text_color = #404040;
    }

    // Inactive armor row.
    var _armor2_active = !_is_selecting_equipment || _armor2_selected;

    if (!_armor2_active)
    {
        _armor2_icon_color = #404040;
        _armor2_text_color = #404040;
    }

    scr_equip_draw_ability(
        _armor2_icon,
        _armor2_ability,
        _x - 71,
        _y + 200,
        _armor2_icon_color,
        _armor2_text_color
    );


    
    // ==================================================
    // SELECTED ARMOR DESCRIPTION
    // ==================================================

    if (
        _armor1_selected
        || _armor2_selected
        || (line_2 && !selecting_person)
        || (line_3 && !selecting_person)
    )
    {
        var _selected_armor;

        // Preview the inventory armor.
        if (_armor1_selected || _armor2_selected)
        {
            var _armor_count = array_length(global.armors);

            if (armor_selected < 0 || armor_selected >= _armor_count)
                return;

            _selected_armor = global.armors[armor_selected];
        }
        // Display the currently equipped armor.
        else if (line_2)
        {
            _selected_armor = armor_I;
        }
        else
        {
            _selected_armor = armor_II;
        }

        scr_armorinfo(_selected_armor);

        var _selected_armor_can_equip =
            global.armor_characters[_member_index];

        if (!_is_selecting_equipment || _selected_armor_can_equip)
        {
            draw_text_ext_transformed(
                _camera_x + 35,
                _camera_y + 20,
                global.armordesctemp,
                30, 435,
                1, 1, 0
            );
        }
    }


    draw_set_color(c_white);
}
