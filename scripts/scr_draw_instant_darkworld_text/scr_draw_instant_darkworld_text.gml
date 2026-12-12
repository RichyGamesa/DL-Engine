
/// scr_draw_instant_darkworld_text(
///     _x, _y, _text, _max_width, _line_sep, _character_spacing, _disabled
/// )
///
/// Draws instant Dark World text with:
/// - Colored text using {color} tags
/// - & for manual line breaks
/// - Word wrapping
/// - Dark World text shadows
/// - Optional disabled appearance

function scr_draw_instant_darkworld_text(
    _x, _y, _text, _max_width = 999999, _line_sep = 32,
    _character_spacing = 0,
    _disabled = false
)
{
    // Parse colored text into segments.
    var _segments = parse_colored_text(_text);

    // Combine all segments for word wrapping.
    var _full_text = "";

    for (var _i = 0; _i < array_length(_segments); _i++)
    {
        _full_text += _segments[_i].text;
    }

    var _full_length = string_length(_full_text);

    // Starting position.
    var _line_start_x = _x;
    var _max_x = _x + _max_width;
	
	// Determine indentation based on the first character.
	var _line_indent = 0;

	if (string_char_at(_full_text, 1) == "*")
	{
	    _line_indent = 30;
	}

    var _draw_x = _x;
    var _draw_y = _y;

    var _drawn_chars = 0;

    draw_set_alpha(1);

    // Draw every segment immediately.
    for (var _i = 0; _i < array_length(_segments); _i++)
    {
        var _segment = _segments[_i];
        var _segment_text = _segment.text;
        var _segment_color = _segment.color;

        for (var _j = 1; _j <= string_length(_segment_text); _j++)
        {
            var _ch = string_char_at(_segment_text, _j);

            _drawn_chars++;

            // MANUAL LINE BREAK
			if (_ch == "&")
			{
			    var _next_char = string_char_at(
			        _full_text,
			        _drawn_chars + 1
			    );

			    if (_next_char == "*")
			        _draw_x = _line_start_x;
			    else
			        _draw_x = _line_start_x + _line_indent;

			    _draw_y += _line_sep;
			    continue;
			}

            // CHARACTER WIDTH
            var _char_width = string_width(_ch)
                + _character_spacing;

            // WORD WRAPPING
            if (_ch == " ")
            {
                var _next_word = "";
                var _look = _drawn_chars + 1;

                while (_look <= _full_length)
                {
                    var _next_char = string_char_at(
                        _full_text,
                        _look
                    );

                    if (_next_char == " " || _next_char == "&")
                        break;

                    _next_word += _next_char;
                    _look++;
                }

                var _next_word_width = string_width(_next_word)
                    + string_length(_next_word) * _character_spacing;

                if (_draw_x + _char_width + _next_word_width > _max_x)
                {
                    _draw_x = _line_start_x + _line_indent;
                    _draw_y += _line_sep;
                    continue;
                }
            }

            // LONG WORD FALLBACK
            if (_draw_x + _char_width > _max_x)
            {
                _draw_x = _line_start_x + _line_indent;
                _draw_y += _line_sep;
            }

            // DRAW CHARACTER
            scr_draw_darkworld_character_text(
		    _draw_x,
		    _draw_y,
		    _ch,
		    c_white,        // Foreground top
		    _segment_color, // Foreground bottom
		    #21215F,        // Background top
		    #03037D,        // Background bottom
		    _disabled
		);

            _draw_x += _char_width;
        }
    }

    // RESTORE DRAW SETTINGS
    draw_set_alpha(1);
    draw_set_color(c_white);
}
