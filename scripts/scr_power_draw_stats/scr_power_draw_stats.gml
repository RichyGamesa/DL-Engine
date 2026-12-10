
/// scr_power_draw_stats(_camera_x, _camera_y, _font, _member_name)

function scr_power_draw_stats(_camera_x, _camera_y, _font, _member_name)
{
    // ==================================================
    // INITIALIZATION
    // ==================================================

    var _stats = scr_power_get_member_stats(_member_name);

    if (is_undefined(_stats))
        return;

    var _face_x = _camera_x + 135;
    var _face_y = _camera_y + 171;

    draw_set_font(_font);
    draw_set_color(c_white);


    // ==================================================
    // STAT VALUES
    // ==================================================

    draw_text_transformed(
        _face_x + 95,
        _face_y + 62,
        string(_stats.atk),
        1.05, 1.05, 0
    );

    draw_text_transformed(
        _face_x + 95,
        _face_y + 88,
        string(_stats.df),
        1.05, 1.05, 0
    );

    draw_text_transformed(
        _face_x + 95,
        _face_y + 113,
        string(_stats.mag),
        1.05, 1.05, 0
    );

    draw_set_color(c_white);
}
