//obj_choice create event

snd_play(snd_select)

setup = false;

depth = -300;
textbox_width = 260;
textbox_height = 87;
border = 10;
line_sep = 13;
line_width = 237;
txtb_sprite = sTextbox_light;
txtb_image = 0;
txtb_image_spd = 0;


 textbox_x = obj_Overworld_Camera.x + 13;
 textbox_y = obj_Overworld_Camera.y + 165;

border_color = c_white;


textbox_only_up = false
textbox_only_down = false

choice_number = 4;
choice_1 = "Can you make me escape?"
choice_2 = "Kill me."
choice_3 = "Who are you? And why do you look like me?"
choice_4 = "Am i dead? Why am i underground?"
selected_choice = 0;

font = fnt_dt_mono;
color = c_white;

mainchara = obj_mainchara

get_choice_end = function(_text, _start_x, _start_y, _max_width, _line_sep)
{
    var _words = string_split(_text, " ");
    var _current_line = "";
    var _last_line = "";
    var _line_count = 1;

    for (var i = 0; i < array_length(_words); i++)
    {
        var _test_line = _current_line;

        if (_test_line != "")
            _test_line += " ";

        _test_line += _words[i];

        if (string_width(_test_line) > _max_width && _current_line != "")
        {
            _last_line = _current_line;
            _current_line = _words[i];
            _line_count++;
        }
        else
        {
            _current_line = _test_line;
        }
    }

    _last_line = _current_line;

    return [
        _start_x + string_width(_last_line) + 5,
        _start_y + (_line_count - 1) * _line_sep + 8
    ];
};