
/// scr_draw_darkworld_character_text(
///     _x, _y, _character,
///     _foreground_top, _foreground_bottom,
///     _background_top, _background_bottom,
///     _disabled
/// )
///
/// @param _x                 The x position where the text starts.
/// @param _y                 The y position where the text starts.
/// @param _character         The text or character string to draw.
/// @param _foreground_top    The top colour of the text foreground.
/// @param _foreground_bottom The bottom colour of the text foreground.
/// @param _background_top    The top colour of the text background/shadow.
/// @param _background_bottom The bottom colour of the text background/shadow.
/// @param _disabled          Whether the text should use the disabled foreground colour.
/// @description Draws Dark World text with independently customizable foreground
///              and background colours, including an optional disabled appearance.

function scr_draw_darkworld_character_text(
    _x,
    _y,
    _character,
    _foreground_top = c_white,
    _foreground_bottom = _foreground_top,
    _background_top = #21215F,
    _background_bottom = #03037D,
    _disabled = false
)
{
    draw_set_alpha(1);

    // Override the foreground colours if the text is disabled.
    // The background colours remain unchanged.
    if (_disabled)
    {
        _foreground_top = #808080;
        _foreground_bottom = #808080;
		
		_background_top = #332033;
		_background_bottom = #332033;
    }

    // Draw the background / shadow.
    draw_text_color(
        _x + 2,
        _y + 2,
        _character,
        _background_top,
        _background_top,
        _background_bottom,
        _background_bottom,
        1
    );

    // Draw the foreground.
    draw_text_color(
        _x,
        _y,
        _character,
        _foreground_top,
        _foreground_top,
        _foreground_bottom,
        _foreground_bottom,
        1
    );

    // Restore drawing defaults.
    draw_set_color(c_white);
    draw_set_alpha(1);
}
