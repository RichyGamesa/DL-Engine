
/// scr_shop_draw_equipment_preview()

function scr_shop_draw_equipment_preview()
{
    var _party_count = array_length(global.party_order);

    for (var _member_index = 0; _member_index < _party_count; _member_index++)
    {
        var _member_name = global.party_order[_member_index];
        var _member_data = scr_get_member_data(_member_name);

        if (is_undefined(_member_data))
            continue;

        var _stats = scr_equip_get_member_stats(_member_name);

        if (is_undefined(_stats))
            continue;

        // ==================================================
        // PORTRAIT POSITION
        // ==================================================

        var _portrait_x = 220;
        var _portrait_y = 83 - menu_shop_pos;

        if (_party_count == 2)
        {
            _portrait_x = 220 + _member_index * 55;
        }
        else if (_party_count > 2)
        {
            if (_member_index < 2)
            {
                _portrait_x = 218 + _member_index * 47;
            }
            else
            {
                _portrait_x = 218 + (_member_index - 2) * 47;
                _portrait_y += 22;
            }
        }

        // ==================================================
        // EQUIPMENT COMPATIBILITY
        // ==================================================

        var _can_equip = false;

        if (shop_desc_type[selected_button] == "Weapon")
        {
            _can_equip = global.weapon_characters[_member_data.equipIndex];
        }
        else if (shop_desc_type[selected_button] == "Armor")
        {
            _can_equip = global.armor_characters[_member_data.equipIndex];
        }

        // ==================================================
        // PORTRAIT
        // ==================================================

        var _portrait_color = c_white;

        if (!_can_equip)
            _portrait_color = #404040;

        draw_sprite_ext(
            _member_data.face,
            0,
            _portrait_x,
            _portrait_y,
            0.6,
            0.6,
            0,
            _portrait_color,
            1
        );

        if (!_can_equip)
            continue;

        // ==================================================
        // WEAPON PREVIEW
        // ==================================================

        if (shop_desc_type[selected_button] == "Weapon")
        {
            var _preview_atk = _stats.atk - _stats.weaponAtk + global.weaponattemp;
            var _preview_mag = _stats.mag - _stats.weaponMag + global.weaponmagtemp;

            draw_sprite_ext(
                spr_symbol_mini_sword_shop,
                0,
                _portrait_x + 20,
                _portrait_y,
                0.6,
                0.6,
                0,
                c_white,
                1
            );

            draw_sprite_ext(
                spr_symbol_mini_star_shop,
                0,
                _portrait_x + 20,
                _portrait_y + 10,
                0.6,
                0.6,
                0,
                c_white,
                1
            );

            scr_equip_draw_stat_comparison(
                _portrait_x + 28,
                _portrait_y - 5,
                _stats.atk,
                _preview_atk,
                true
            );

            scr_equip_draw_stat_comparison(
                _portrait_x + 28,
                _portrait_y + 5,
                _stats.mag,
                _preview_mag,
                true
            );
        }

        // ==================================================
        // ARMOR PREVIEW
        // ==================================================

        if (shop_desc_type[selected_button] == "Armor")
        {
            var _preview_armor1_df = _stats.df - _stats.armor1Df + global.armordftemp;
            var _preview_armor2_df = _stats.df - _stats.armor2Df + global.armordftemp;

            draw_sprite_ext(
                spr_simbol_shield_I,
                0,
                _portrait_x + 20,
                _portrait_y - 3,
                0.5,
                0.5,
                0,
                c_white,
                1
            );

            draw_sprite_ext(
                spr_simbol_shield_II,
                0,
                _portrait_x + 20,
                _portrait_y + 5,
                0.5,
                0.5,
                0,
                c_white,
                1
            );

            scr_equip_draw_stat_comparison(
                _portrait_x + 28,
                _portrait_y - 3,
                _stats.df - _stats.armor1Df,
                _preview_armor1_df,
                true
            );

            scr_equip_draw_stat_comparison(
                _portrait_x + 28,
                _portrait_y + 5,
                _stats.df - _stats.armor2Df,
                _preview_armor2_df,
                true
            );
        }
    }

    draw_set_color(c_white);
}
