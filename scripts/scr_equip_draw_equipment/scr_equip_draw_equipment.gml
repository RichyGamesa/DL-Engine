/// scr_equip_draw_equipment(_x, _y, _font, _camera_x, _camera_y)

function scr_equip_draw_equipment(_x, _y, _font, _camera_x, _camera_y)
{
	    draw_set_font(_font);
	    draw_set_color(c_white);

	    // ==================================================
	    // SELECTION STATE
	    // ==================================================

	    var _member_name = global.party_order[selected_member_equip];
	    var _member_data = scr_get_member_data(_member_name);

	    if (is_undefined(_member_data))
	        return;

	    var _member_index = _member_data.equipIndex;

	    var _is_selecting_equipment = selecting_weapon || selecting_armor;

	    var _weapon_selected = selecting_weapon;
	    var _armor1_selected = selecting_armor && selected_bar == 1;
	    var _armor2_selected = selecting_armor && selected_bar == 2;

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
	            _stats.attackIcon,
	            0,
	            _x + 157,
	            _y - 57,
	            2,
	            2,
	            0,
	            c_white,
	            1
	        );
	    }

	    draw_text(
	        _x + 220,
	        _y - 52.5,
	        weapon == " " ? "-------" : weapon
	    );

	    // Armor 1.
		if (!selecting_bars || selected_bar != 1)
	    draw_sprite_ext(
	        spr_simbol_shield_I,
	        0,
	        _x + 157,
	        _y - 23,
	        2,
	        2,
	        0,
	        c_white,
	        1
	    );

	    draw_text(
	        _x + 220,
	        _y - 23,
	        armor_I == " " ? "-------" : armor_I
	    );

	    // Armor 2.
		if (!selecting_bars || selected_bar != 2)
	    draw_sprite_ext(
	        spr_simbol_shield_II,
	        0,
	        _x + 157,
	        _y + 7,
	        2,
	        2,
	        0,
	        c_white,
	        1
	    );

	    draw_text(
	        _x + 220,
	        _y + 7,
	        armor_II == " " ? "-------" : armor_II
	    );


    
	    // ==================================================
	    // WEAPON ABILITY
	    // ==================================================

	    // Retrieve the currently equipped weapon's ability.
	    scr_weaponinfo(weapon);

	    var _current_weapon_ability = global.weaponabilitytemp;

	    // Retrieve the weapon being previewed.
	    var _display_weapon = _weapon_selected
	        ? global.weapons[weapon_selected]
	        : weapon;

	    scr_weaponinfo(_display_weapon);

	    var _weapon_ability = global.weaponabilitytemp;
	    var _weapon_icon = global.weaponabilityicontemp;

	    // Compatibility of the displayed weapon.
	    var _weapon_can_equip = global.weapon_characters[_member_index];

	    // The weapon row is inactive when selecting armor.
	    var _weapon_active = !_is_selecting_equipment || _weapon_selected;

	    // When the previewed weapon is incompatible, show the currently
	    // equipped weapon's ability instead of hiding the entire row.
	    if (!_weapon_can_equip && _weapon_selected)
	    {
	        scr_weaponinfo(weapon);

	        _weapon_ability = global.weaponabilitytemp;
	        _weapon_icon = global.weaponabilityicontemp;
	    }

	    var _weapon_color = scr_equip_ability_color(
	        _current_weapon_ability,
	        _weapon_ability,
	        _weapon_selected && _weapon_can_equip,
	        true
	    );

	    if (!_weapon_active)
	        _weapon_color = c_gray;

	    draw_sprite_ext(
	        _weapon_icon,
	        0,
	        _x - 4,
	        _y + 133,
	        2, 2, 0,
	        _weapon_active ? c_orange : c_gray,
	        1
	    );

	    draw_set_color(_weapon_color);

	    draw_text_transformed(
	        _x + 15,
	        _y + 129,
	        (_weapon_ability == " " || _weapon_ability == "")
	            ? stringsetloc("(No ability.)")
	            : _weapon_ability,
	        1.15, 1.15, 0
	    );

	    draw_set_color(c_white);

	    // Weapon description.
	    if (_weapon_selected || (line_1 && !selecting_person))
	    {
	        if (!_weapon_selected || _weapon_can_equip)
        {
            draw_text_ext_transformed(
                _camera_x + 35,
                _camera_y + 20,
                global.weapondesctemp,
                30,
                435,
                1, 1, 0
            );
        }
	    }



	    // ==================================================
	    // ARMOR SLOT 1
	    // ==================================================

	    // Get the current Armor 1 ability first.
	    scr_armorinfo(armor_I);

	    var _current_armor1_ability = global.armorabilitytemp;

	    // Choose the item to display in this slot.
	    var _armor1 = _armor1_selected
	        ? global.armors[armor_selected]
	        : armor_I;

	    scr_armorinfo(_armor1);

	    var _armor1_ability = global.armorabilitytemp;
	    var _armor1_icon = global.armorabilityicontemp;
	    var _armor1_description = global.armordesctemp;

	    var _armor1_can_equip = global.armor_characters[_member_index];

	    var _armor1_active = !_is_selecting_equipment || _armor1_selected;


	    if (_armor1_can_equip)
	    {
	        var _armor1_color = scr_equip_ability_color(
	            _current_armor1_ability,
	            _armor1_ability,
	            _armor1_selected,
	            _armor1_can_equip
	        );

	        if (!_armor1_active)
	            _armor1_color = c_gray;

	        draw_sprite_ext(
	            _armor1_icon,
	            0,
	            _x - 4,
	            _y + 150,
	            1.9, 1.9, 0,
	            _armor1_active ? c_orange : c_gray,
	            1
	        );

	        draw_set_color(_armor1_color);

	        draw_text_transformed(
	            _x + 15,
	            _y + 149,
	            (_armor1_ability == " " || _armor1_ability == "")
	                ? stringsetloc("(No ability.)")
	                : _armor1_ability,
	            1.15, 1.15, 0
	        );
	    }

	    draw_set_color(c_white);


	    // ==================================================
	    // ARMOR SLOT 2
	    // ==================================================

	    // Get the current Armor 2 ability first.
	    scr_armorinfo(armor_II);

	    var _current_armor2_ability = global.armorabilitytemp;

	    // Choose the item to display in this slot.
	    var _armor2 = _armor2_selected
	        ? global.armors[armor_selected]
	        : armor_II;

	    scr_armorinfo(_armor2);

	    var _armor2_ability = global.armorabilitytemp;
	    var _armor2_icon = global.armorabilityicontemp;
	    var _armor2_description = global.armordesctemp;

	    var _armor2_can_equip = global.armor_characters[_member_index];

	    var _armor2_active = !_is_selecting_equipment || _armor2_selected;


	    if (_armor2_can_equip)
	    {
	        var _armor2_color = scr_equip_ability_color(
	            _current_armor2_ability,
	            _armor2_ability,
	            _armor2_selected,
	            _armor2_can_equip
	        );

	        if (!_armor2_active)
	            _armor2_color = c_gray;

	        draw_sprite_ext(
	            _armor2_icon,
	            0,
	            _x - 4,
	            _y + 170,
	            1.9, 1.9, 0,
	            _armor2_active ? c_orange : c_gray,
	            1
	        );

	        draw_set_color(_armor2_color);

	        draw_text_transformed(
	            _x + 15,
	            _y + 169,
	            (_armor2_ability == " " || _armor2_ability == "")
	                ? stringsetloc("(No ability.)")
	                : _armor2_ability,
	            1.15, 1.15, 0
	        );
	    }

	    draw_set_color(c_white);


	    // ==================================================
	    // SELECTED ARMOR DESCRIPTION
	    // ==================================================

	    if (selecting_armor)
	    {
	        var _selected_armor = global.armors[armor_selected];

	        scr_armorinfo(_selected_armor);

	        var _selected_armor_can_equip =
	            global.armor_characters[_member_index];

	        if (_selected_armor_can_equip)
	        {
	            draw_text_ext_transformed(
	                _camera_x + 35,
	                _camera_y + 20,
	                global.armordesctemp,
	                30,
	                435,
	                1, 1, 0
	            );
	        }
	    }
    draw_set_color(c_white);
}
