
/// scr_power_draw_descriptions(_camera_x, _camera_y, _font)

function scr_power_draw_descriptions(_camera_x, _camera_y, _font)
{
    // ==================================================
    // SELECTED SPELL DESCRIPTION
    // ==================================================

    if (selecting_magic && spell_desc != "")
    {
        draw_set_font(_font);

        scr_draw_instant_darkworld_text(
            _camera_x + 20,
            _camera_y + 10,
            spell_desc
        );

    }
}
