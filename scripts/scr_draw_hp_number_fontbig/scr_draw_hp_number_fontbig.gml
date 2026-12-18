/// scr_draw_hp_number_fontbig(_x, _y, _number)

function scr_draw_hp_number_fontbig(_x, _y, _number, scale = 1, _rotation = 0, _color = c_white, _alpha = 1)
{
    var _number_string = string(_number);
    var _number_length = string_length(_number_string);
	
	var _number_sprite = spr_numbersfontbig
	var _draw_color = _color

    // Keep the number centered within a 3-digit space.
    var _draw_x = _x + ((3 - _number_length) * 4 * scale);

    for (var _i = 1; _i <= _number_length; _i++)
    {
        var _character = string_char_at(_number_string, _i);
        var _digit = -1;
		var _character_width = 11;
		_draw_x += _character_width * scale;

        switch (_character)
        {
            case "+":
                _digit = 10;
                break;

            case "-":
                _digit = 11;
                break;

            case "%":
                _digit = 12;
                break;

            case "/":
                _digit = 13;
                break;

            default:
                _digit = real(_character);
                break;
        }
		
		if _color == #FFC90E
		{
		_number_sprite = spr_numbersfontbig_gold
		_draw_color = c_white;
		}
		

        draw_sprite_ext(_number_sprite, _digit, _draw_x, _y, scale, scale, _rotation, _draw_color, _alpha);

        _draw_x += 8 * scale;
    }
}