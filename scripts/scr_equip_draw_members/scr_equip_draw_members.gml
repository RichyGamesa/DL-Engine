/// scr_equip_draw_members(_camera_x, _camera_y, _font)

function scr_equip_draw_members(_camera_x, _camera_y, _font)
{
    var _party_count = array_length(global.party_order);

    var _face_x = _camera_x + ((_party_count <= 1) ? 160 : 110);
    var _face_y = _camera_y + 169;

    var _stats_x = _face_x + ((_party_count <= 1) ? 85 : 135);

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

        if (!global.member[_member_index])
            continue;

        // Portrait position.
        var _portrait_x;

        if (_member_name == "Kris")
        {
            _portrait_x = _face_x;
        }
        else if (_party_count == 2)
        {
            _portrait_x = _camera_x + 165;
        }
        else
        {
            _portrait_x = _camera_x + 100 + i * 50;
        }

        var _portrait_y = _face_y;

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
        if (i == selected_member_equip)
        {
            var _stats = scr_equip_get_member_stats(_member_name);

            if (is_undefined(_stats))
                continue;

            draw_set_color(c_white);

            // Character name.
            draw_text(_face_x + 35, _face_y - 45, _member_name);

            // Attack icon.
            draw_sprite_ext(
                _stats.attackIcon,
                0,
                _face_x + 183,
                _face_y - 45,
                1.9,
                1.9,
                0,
                c_white,
                1
            );

            // Equipment and abilities.
            scr_equip_draw_equipment(
                _face_x,
                _face_y,
                _font,
                _camera_x,
                _camera_y
            );

            // Stats.
            scr_equip_draw_stat_preview(
                _stats,
                _stats_x,
                _face_y
            );
        }
    }

    draw_set_color(c_white);
}