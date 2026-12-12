
/// scr_equip_draw_list()

function scr_equip_draw_list(font = fnt_dt_mono_text_dark)
{
    if (!surface_exists(viewport_surface))
        return;
	
	if (!equip_menu_active)
	    return;

    draw_set_font(font);

    // --------------------------------------------------
    // SELECT EQUIPMENT LIST
    // --------------------------------------------------

    var _list_items = [];

    if (line_1 || selecting_person || selecting_weapon)
    {
        _list_items = global.weapons;
    }
    else if (line_2 || line_3 || selecting_armor)
    {
        _list_items = global.armors;
    }

    // Get the currently selected character.
    var _member_name = global.party_order[selected_member_equip];
    var _member_data = scr_get_member_data(_member_name);

    if (is_undefined(_member_data))
        return;

    var _member_index = _member_data.equipIndex;


    // --------------------------------------------------
    // PREPARE VIEWPORT
    // --------------------------------------------------

    surface_set_target(viewport_surface);
    draw_clear_alpha(c_black, 0);

    var _item_count = array_length(_list_items);

    var _start_index = floor(scroll_y / item_height);

    var _end_index = min(
        _start_index + ceil(view_height / item_height) + 1,
        _item_count
    );


    // --------------------------------------------------
    // INITIALIZE WEAPON ICONS
    // --------------------------------------------------

    if (line_1 || selecting_person || selecting_weapon)
    {
        scr_init_weapon_icons();
    }


    // --------------------------------------------------
    // DRAW VISIBLE ITEMS
    // --------------------------------------------------

    for (var i = _start_index; i < _end_index; i++)
    {
        var _item_y = (i * item_height) - scroll_y;
        var _item_name = _list_items[i];

        var _can_equip = true;
        var _item_color = c_white;
        var _is_weapon = selecting_weapon;
        var _is_armor = selecting_armor || line_2 || line_3;


        // --------------------------------------------------
        // GET ITEM INFORMATION AND COMPATIBILITY
        // --------------------------------------------------

        if (_is_weapon)
        {
            scr_weaponinfo(_item_name);

            _can_equip = global.weapon_characters[_member_index];
        }
        else if (_is_armor)
        {
            if (_item_name != " ")
            {
                scr_armorinfo(_item_name);

                _can_equip = global.armor_characters[_member_index];
            }
        }


        // --------------------------------------------------
        // DETERMINE ITEM COLOR
        // --------------------------------------------------

        if (_item_name == " ")
        {
            _item_color = #404040;
        }
        else if (!selecting_weapon && !selecting_armor)
        {
            _item_color = c_gray;
        }
        else if (!_can_equip)
        {
            _item_color = c_gray;
        }
        else
        {
            _item_color = c_white;
        }


        // --------------------------------------------------
        // DRAW EQUIPMENT ICON
        // --------------------------------------------------

        draw_set_color(_item_color);

        if (_item_name == " ")
        {
            draw_sprite_ext(
                spr_symbol_mini_empty,
                0,
                0,
                _item_y,
                2,
                2,
                0,
                _item_color,
                1
            );

            _item_name = "---------";
        }
        else if (_is_armor)
        {
            draw_sprite_ext(
                global.armoricontemp,
                0,
                0,
                _item_y+5,
                2,
                2,
                0,
                _item_color,
                1
            );
        }
        else
        {
            var _weapon_icon = global.weapon_icons[? _item_name];

            draw_sprite_ext(
                _weapon_icon,
                0,
                1,
                _item_y +6,
                2,
                2,
                0,
                _item_color,
                1
            );
        }


        // --------------------------------------------------
        // DRAW ITEM NAME
        // --------------------------------------------------

        draw_text(21, _item_y-1, _item_name);
    }


    // --------------------------------------------------
    // RESTORE DRAWING TARGET
    // --------------------------------------------------

    surface_reset_target();

    draw_set_color(c_white);

    draw_surface(viewport_surface, view_x, view_y);

}
