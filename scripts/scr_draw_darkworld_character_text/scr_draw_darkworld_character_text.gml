/// scr_draw_darkworld_character_text(_x, _y, _character, _text_color)


/// @param _x  The x of where to start writing the text  
/// @param _y  The y of where to start writing the text  
/// @param _character   The character to draw  
/// @param _text_color  The color of the text to draw
/// @description Create the text for the darkworld, by drawing the background and foreground, also handles colored text;

function scr_draw_darkworld_character_text(_x, _y, _character, _text_color)
{
    draw_set_alpha(1);

  //var _shadow_top = make_color_rgb(128, 128, 128);
    var _shadow_bottom = make_color_rgb(0, 0, 64);

    // SHADOW
    draw_text_color(
        _x + 1, _y + 1, _character,
        _shadow_bottom, _shadow_bottom,
        _shadow_bottom, _shadow_bottom,
        1
    );

    // FOREGROUND
    if (_text_color == c_white)
    {
        draw_set_color(c_white);
        draw_text(_x, _y, _character);
    }
    else
    {
        draw_text_color(
            _x, _y, _character,
            c_white, c_white,               //Creates the fade effect
            _text_color, _text_color,
            1
        );
    }

    draw_set_color(c_white);
    draw_set_alpha(1);
}