
/// scr_power_draw_spells(_camera_x, _camera_y, _font)

function scr_power_draw_spells(_camera_x, _camera_y, _font)
{
    // ==================================================
    // INITIALIZATION
    // ==================================================

    draw_set_font(_font);

    // Get the selected member's spells.
    var _spell_array = scr_get_spells(name_selected);

    // Reset the description before checking the selection.
    spell_desc = "";

        // ==================================================
    // DRAW SPELL LIST
    // ==================================================

    var _spell_y = _camera_y + 234;

    for (var _spell_index = 0; _spell_index < array_length(_spell_array); _spell_index++)
    {
        var _spell = _spell_array[_spell_index];

        var _tp_cost = string(_spell.tpCost);
        var _spell_text = _tp_cost + "%";

        var _color = c_gray;

        if (global.tp >= _spell.tpCost && _spell.tpCost > 0)
            _color = c_white;

        draw_set_colour(_color);

        // Draw TP cost.
        draw_text(
            _camera_x + 339,
            _spell_y,
            _spell_text
        );

        // Draw spell name.
        draw_text_ext_transformed(
            _camera_x + 409,
            _spell_y,
            _spell.name,
            17,
            200,
            1,
            1,
            0
        );

        draw_set_colour(c_white);

        // Store the selected spell's description.
        if (_spell_index == selected_power)
        {
            spell_desc = _spell.description;
        }

        // Check whether the spell name wraps onto another line.
        var _spell_height = string_height_ext(_spell.name, 17, 200);
        var _normal_height = string_height(_spell.name);

        // Leave extra space after wrapped spells.
        if (_spell_height > _normal_height)
            _spell_y += 50;
        else
            _spell_y += 25;
    }
}
