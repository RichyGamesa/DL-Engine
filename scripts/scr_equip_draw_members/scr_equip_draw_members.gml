
/// scr_equip_draw_members(_camera_x, _camera_y, _font)

function scr_equip_draw_members(_camera_x, _camera_y, _font)
{
    // --------------------------------------------------
    // PARTY DATA
    // --------------------------------------------------

    var _party_count = array_length(global.party_order);

    // --------------------------------------------------
    // PANEL POSITIONS
    // --------------------------------------------------

    var _face_x = _camera_x + 145;
    var _face_y = _camera_y + 165;
    var _stats_x = _camera_x + 230;

    draw_set_font(_font);
    draw_set_color(c_white);

    // --------------------------------------------------
    // DRAW PARTY MEMBERS
    // --------------------------------------------------

    for (var _member_index = 0; _member_index < _party_count; _member_index++)
    {
        var _member_name = global.party_order[_member_index];
        var _member = scr_get_member_data(_member_name);

        if (is_undefined(_member))
            continue;

        // --------------------------------------------------
        // PORTRAIT POSITION
        // --------------------------------------------------

        var _portrait_x = _camera_x + 164;

        if (_party_count == 2)
        {
            _portrait_x = _camera_x + 114 + _member_index * 100;
        }
        else if (_party_count > 2)
        {
            _portrait_x = _camera_x + 114 + _member_index * 50;
        }

        var _portrait_y = _face_y + 15;
		
		var _portrait_color = c_white;
		
		 if (_member_index != selected_member_equip)
		 _portrait_color = #808080;

        // --------------------------------------------------
        // DRAW PORTRAIT
        // --------------------------------------------------

        draw_sprite_ext(
            _member.face,
            0,
            _portrait_x,
            _portrait_y,
            2,
            2,
            0,
            _portrait_color,
            1
        );

        // --------------------------------------------------
        // SELECTED MEMBER
        // --------------------------------------------------

        if (_member_index != selected_member_equip)
            continue;

        var _stats = scr_equip_get_member_stats(_member_name);

        if (is_undefined(_stats))
            continue;

        // Character name.
        draw_text(
            _face_x - 10,
            _face_y - 58,
            _member_name
        );

        // Equipment.
        scr_equip_draw_equipment(
            _face_x,
            _face_y,
            _font,
            _camera_x,
            _camera_y,
            _member_name
        );

        // Character stats and equipment comparison.
        scr_equip_draw_stat_preview(
            _stats,
            _stats_x,
            _face_y,
            _member_name
        );
    }

    draw_set_color(c_white);
}
