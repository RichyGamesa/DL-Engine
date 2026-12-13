/// scr_draw_hp_number(_x, _y, _number)

function scr_draw_hp_number(_x, _y, _number, scale = 1, _rotation = 0, _color = c_white, _alpha = 1)
{
    var _number_string = string(_number);
    var _number_length = string_length(_number_string);

    // Keep the number centered within a 3-digit space.
    var _draw_x = _x + ((3 - _number_length) * 4 * scale);

    for (var i = 1; i <= _number_length; i++)
    {
        var _digit = real(string_char_at(_number_string, i));

        draw_sprite_ext(spr_hp_numbers, _digit, _draw_x, _y, scale, scale, _rotation, _color, _alpha);

        _draw_x += 8 * scale;
    }
}