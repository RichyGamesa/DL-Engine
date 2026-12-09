/// scr_equip_draw_members(_camera_x, _camera_y, _font)

function scr_equip_draw_members(_camera_x, _camera_y, _font)
{
    var _party_count = array_length(global.party_order);

    // Main equipment panel position.
	var _face_x = _camera_x + 145;
	var _face_y = _camera_y + 165;

	// Stats position.
	var _stats_x = _camera_x + 230;

    draw_set_font(_font);
    draw_set_color(c_white);

    // Draw every active party member.
    for (var i = 0; i < _party_count; i++)
    {
        var _member_name = global.party_order[i];
        var _member = scr_get_member_data(_member_name);

        if (is_undefined(_member))
            continue;

        // Find this member's data index.
        var _member_index = -1;

        for (var j = 0; j < array_length(global.memberData); j++)
        {
            if (global.memberData[j].id == _member_name)
            {
                _member_index = j;
                break;
            }
        }

        if (_member_index < 0)
            continue;


        /*if (!global.member[_member_index])
            continue;*/

        // Portrait position.
        var _portrait_x;
		_portrait_x = _face_x;

        if (_party_count == 2)
		{
		    _portrait_x = _camera_x + 110 + i * 125;
		}
        else if (_party_count > 2)
        {
            _portrait_x = _camera_x + 114 + i * 50;
        }

        var _portrait_y = _face_y + 15;

        // Draw the character portrait.
        var _portrait_sprite = _member.face;

        draw_sprite_ext(
            _portrait_sprite,
            0,
            _portrait_x,
            _portrait_y,
            2,
            2,
            0,
            c_white,
            1
        );

        // Only draw the detailed stats for the selected character.
		show_debug_message(
    "DRAW LOOP | i: " + string(i)
    + " | selected: " + string(selected_member_equip)
    + " | member: " + string(_member_name)
);
		
		if (i == selected_member_equip)
		{
		    var _stats = scr_equip_get_member_stats(_member_name);

		    if (is_undefined(_stats))
		        continue;

		    draw_set_color(c_white);

		    // Character name.
		    draw_text(_face_x - 10, _face_y - 58, _member_name);

		    scr_equip_draw_equipment(
			    _face_x,
			    _face_y,
			    _font,
			    _camera_x,
			    _camera_y,
			    _member_name
			);

			// Stats.
			scr_equip_draw_stat_preview(
			    _stats,
			    _stats_x,
			    _face_y,
			    _member_name
			);
		}
    }

    draw_set_color(c_white);
}