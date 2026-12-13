/// scr_power_draw_characteristics(_camera_x, _camera_y, _font, _member_name)

function scr_power_draw_characteristics(_camera_x, _camera_y, _font, _member_name)
{
    // ==================================================
    // INITIALIZATION
    // ==================================================

    draw_set_font(_font);

    var _characteristics = scr_power_get_characteristics(_member_name);

    var _face_x = _camera_x + 135;
    var _face_y = _camera_y + 171;

    var _empty_text = "---------";

    // ==================================================
    // DRAW CHARACTERISTICS
    // ==================================================

    for (var _characteristic_index = 0; _characteristic_index < 3; _characteristic_index++)
    {
        var _draw_y = _face_y + 134 + (_characteristic_index * 30);
		
		var _line_offset = 0;

		switch (_characteristic_index)
		{
		    case 0: _line_offset = 5;  break;
		    case 1: _line_offset = 0;  break;
		    case 2: _line_offset = -5; break;
		}

		_draw_y += _line_offset;


        // --------------------------------------------------
        // CHECK IF CHARACTERISTIC EXISTS
        // --------------------------------------------------

        if (_characteristic_index >= array_length(_characteristics))
        {
            draw_set_color(make_color_rgb(64, 64, 64));
            draw_text_transformed(_face_x - 35, _draw_y, "???", 1, 1, 0);
            continue;
        }

        var _characteristic = _characteristics[_characteristic_index];

		// --------------------------------------------------
		// CHECK CHARACTERISTIC DATA
		// --------------------------------------------------

		if (!is_struct(_characteristic)
		    || !variable_struct_exists(_characteristic, "name")
		    || _characteristic.name == ""
		    || _characteristic.name == " ")
		{
		    draw_set_color(make_color_rgb(64, 64, 64));
		    draw_text_transformed(_face_x - 35, _draw_y, "???", 1, 1, 0);
		    continue;
		}
		
		if (variable_struct_exists(_characteristic, "icon")
        && sprite_exists(_characteristic.icon))
				{
				    draw_sprite_ext(
				        _characteristic.icon, 0,
				        _face_x - 61, _draw_y + 5,
				        2, 2, 0, c_white, 1
				    );
				}

        // --------------------------------------------------
        // DRAW CHARACTERISTIC NAME
        // --------------------------------------------------

        draw_set_color(c_white);

		switch (_characteristic.name)
		{
		    case "Guts":
		        draw_text_transformed(
		            _face_x - 35, _draw_y,
		            "Guts:",
		            1, 1, 0
		        );
				
		// --------------------------------------------------
		// DRAW CHARACTERISTIC
		// --------------------------------------------------
		

		    for (var _guts_index = 0; _guts_index < _characteristic.value; _guts_index++)
		        {
		            draw_sprite_ext(
		                _characteristic.icon, 0,
		                _face_x + 55 + (_guts_index * 20), _draw_y + 5,
		                2, 2, 0, c_white, 1
		            );
		        }
		    break;

		    case "Dog":
		        draw_text_transformed(
		            _face_x - 35, _draw_y,
		            "Dog",
		            1, 1, 0
		        );

		        var _dog_frame = (current_time div 2000) mod 2;

		        draw_sprite_ext(
		            spr_dog_sleep, _dog_frame,
		            _face_x + 50, _draw_y + 5,
		            2, 2, 0, c_white, 1
		        );
		    break;

		    default:

			    var _name_x = _face_x - 35;
			    var _value_x = _face_x + 95;

			    var _name_scale = 1;

			    // Reduce the name's horizontal scale if it is too long.
			    if (string_length(_characteristic.name) >= 9)
			        _name_scale = 0.75;

			    draw_text_transformed(
			        _name_x, _draw_y,
			        _characteristic.name + ":",
			        _name_scale, 1, 0
			    );

			    draw_text_transformed(
			        _value_x, _draw_y,
			        string(_characteristic.value),
			        1, 1, 0
			    );

			break;
		}
    }

    draw_set_color(c_white);
}