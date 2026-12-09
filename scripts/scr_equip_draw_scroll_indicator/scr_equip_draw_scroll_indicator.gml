
/// scr_equip_draw_scroll_indicator()

function scr_equip_draw_scroll_indicator()
{
    if (!equip_menu_active)
        return;

    if (!(selecting_armor || selecting_weapon) || (selecting_person || selecting_bars))
        return;

    var _list_items = selecting_weapon
        ? global.weapons
        : global.armors;

    var _selected_index = selecting_weapon
        ? weapon_selected
        : armor_selected;

    var _indicator_count = array_length(_list_items);

    if (_indicator_count <= 0)
        return;

    // --------------------------------------------------
    // INDICATOR DIMENSIONS
    // --------------------------------------------------

    var _indicator_x = view_x + surface_get_width(viewport_surface) - 62;
    var _indicator_y = view_y + 25;
    var _indicator_width = 5;
    var _indicator_height = view_height * 0.72;
	
	// --------------------------------------------------
    // DRAW ARROWS 
    // --------------------------------------------------
	
	draw_set_colour(c_white)
	
	if _selected_index != 0
	draw_sprite(spr_arrow_up,image_index,_indicator_x + 2.5,_indicator_y - 16)
	
	if _selected_index != _indicator_count -1
	draw_sprite(spr_arrow_down,image_index,_indicator_x + 2.5,_indicator_y + _indicator_height+16)

    // --------------------------------------------------
    // DRAW GREY TRACK
    // --------------------------------------------------
       
    draw_set_color(#404040);

    draw_rectangle(
        _indicator_x,
        _indicator_y,
        _indicator_x + _indicator_width,
        _indicator_y + _indicator_height,
        false
    );

    // --------------------------------------------------
    // CALCULATE WHITE MARKER POSITION
    // --------------------------------------------------

    _selected_index = clamp(
        _selected_index,
        0,
        _indicator_count - 1
    );

    var _marker_height = 4;

    var _marker_y = _indicator_y;

    if (_indicator_count > 1)
    {
        _marker_y +=
            (_selected_index / (_indicator_count - 1))
            * (_indicator_height - _marker_height);
    }

    // --------------------------------------------------
    // DRAW WHITE MARKER
    // --------------------------------------------------

    draw_set_color(c_white);

    draw_rectangle(
        _indicator_x,
        _marker_y,
        _indicator_x + _indicator_width,
        _marker_y + _marker_height,
        false
    );

    draw_set_color(c_white);
}
