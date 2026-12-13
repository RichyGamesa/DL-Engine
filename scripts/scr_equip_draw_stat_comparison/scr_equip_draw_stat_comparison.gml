
/// scr_equip_draw_stat_comparison(_x, _y, _current, _preview, _can_equip)

function scr_equip_draw_stat_comparison(_x, _y, _current, _preview, _can_equip)
{
    draw_set_color(c_white);

    // Cannot equip: display only the current stat.
    if (!_can_equip || selecting_bars ||selecting_person)
    {
        draw_text_transformed(
            _x,
            _y,
            string(_current),
            1,
            1,
            0
        );

        return;
    }

    // Can equip: display the preview and its difference.
    var _current_value = real(_current);
    var _preview_value = real(_preview);
    var _difference = _preview_value - _current_value;

    var _display_text = string(_preview_value);
    var _color = c_white;

    if (_difference > 0)
    {
        _color = c_yellow;
        _display_text += " (+" + string(_difference) + ")";
    }
    else if (_difference < 0)
    {
        _color = c_red;
        _display_text += " (" + string(_difference) + ")";
    }

    draw_set_color(_color);

    draw_text_transformed(
        _x,
        _y,
        _display_text,
        1,
        1,
        0
    );

    draw_set_color(c_white);
}
