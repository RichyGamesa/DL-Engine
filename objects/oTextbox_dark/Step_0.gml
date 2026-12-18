
/// oTextbox_dark - Step Event

// --------------------------------------------------
// TEXTBOX ANIMATION
// --------------------------------------------------
/*
if (going_up)
{
    textbox_image_index = min(
        textbox_image_index + 0.3,
        4
    );

    if (textbox_image_index >= 4)
    {
        going_up = false;
        alarm[0] = 60;
    }
}
else
{
    textbox_image_index = max(
        textbox_image_index - 0.3,
        0
    );

    if (textbox_image_index <= 0)
    {
        going_up = true;
        alarm[1] = 60;
    }
}



*/

// --------------------------------------------------
// AUDIO STOP
// --------------------------------------------------

if (audio_stop != noone)
{
    if (audio_is_playing(audio_stop))
    {
        if (global.current_song != -1)
            audio_pause_sound(global.current_song);

        can_skip = false;
    }
    else
    {
        if (global.current_song != -1)
            audio_resume_sound(global.current_song);

        can_skip = true;
        audio_stop = noone;
    }
}


// --------------------------------------------------
// INITIALIZE DIALOGUE
// --------------------------------------------------

if (!setup)
{
    setup = true;

    if (instance_exists(mainchara))
    {
        mainchara.can_move = false;
    }

    page_number = array_length(text);

    for (var _p = 0; _p < page_number; _p++)
    {
        text_segments[_p] = parse_colored_text(text[_p]);

        var _length = 0;

        for (var _s = 0;
             _s < array_length(text_segments[_p]);
             _s++)
        {
            _length += string_length(
                text_segments[_p][_s].text
            );
        }

        text_length[_p] = _length;
    }
}



// --------------------------------------------------
// INPUT
// --------------------------------------------------

var confirm_key =
    scr_input_check_pressed(
        global.confirm,
        global.gamepad_confirm
    );

var skip_key =
    scr_input_check_pressed(
        global.cancel,
        global.gamepad_cancel
    );

// Held input: accelerate text reveal.
var skip_everything_key =
    scr_input_check(
        global.menu,
        global.gamepad_menu
    );

// Newly pressed input: advance dialogue.
var skip_everything_pressed =
    scr_input_check_pressed(
        global.menu,
        global.gamepad_menu
    );


// --------------------------------------------------
// REVEAL TEXT
// --------------------------------------------------

if (draw_char < text_length[page])
{
    if (skip_everything_key)
    {
        punctuation_timer = 0;

        draw_char = min(
            draw_char + text_speed_skip,
            text_length[page]
        );
    }
    else
    {
        if (punctuation_timer > 0)
        {
            punctuation_timer--;
        }
        else
        {
            draw_char = min(
                draw_char + text_speed,
                text_length[page]
            );

            var _revealed = floor(draw_char);
            var _count = 0;
            var _ch = "";

            if (_revealed > 0)
            {
                for (var _s = 0;
                     _s < array_length(text_segments[page]);
                     _s++)
                {
                    var _segment_text =
                        text_segments[page][_s].text;

                    var _len = string_length(_segment_text);

                    if (_revealed <= _count + _len)
                    {
                        _ch = string_char_at(
                            _segment_text,
                            _revealed - _count
                        );

                        break;
                    }

                    _count += _len;
                }

                if (_ch == ",")
                {
                    punctuation_timer = comma_pause;
                }
                else if (_ch == "."
                      || _ch == "!"
                      || _ch == "?")
                {
                    punctuation_timer = sentence_pause;
                }
                else if (_ch == "&")
                {
                    punctuation_timer = break_pause;
                }
            }
        }
    }

    speaker_sprite_index += 1;
}


// --------------------------------------------------
// SKIP / ADVANCE / CLOSE
// --------------------------------------------------

if (can_skip)
{
    if (skip_key && draw_char < text_length[page])
    {
        draw_char = text_length[page];
        punctuation_timer = 0;
    }

    if (confirm_key || skip_everything_pressed)
    {
		keyboard_clear(global.confirm);
		keyboard_clear(vk_enter);
        if (draw_char >= text_length[page])
        {
            if (page < page_number - 1)
            {
                page++;

                draw_char = 0;
                punctuation_timer = 0;
                speaker_sprite_index = 0;
				
				echoes = [];
				echo_timer = 0;
            }
            else
            {
                instance_destroy();
                exit;
            }
        }
    }
}


// --------------------------------------------------
// TEXT ECHO EFFECT
// --------------------------------------------------

if (text_echo && draw_char > 0)
{
    var _spawn_echo = false;

    // Mode 1: Spawn when a character is revealed.
    if (echo_mode == 1 && old_draw_char != draw_char)
    {
        _spawn_echo = true;
    }

    // Mode 2: Spawn continuously, even after typing finishes.
    if (echo_mode == 2)
    {
        echo_timer++;

        if (echo_timer >= echo_interval)
        {
            echo_timer = 0;
            _spawn_echo = true;
        }
    }

    if (_spawn_echo)
    {
        var _echo_text = [];
        var _remaining = floor(draw_char);

        for (var _i = 0; _i < array_length(text_segments[page]); _i++)
        {
            var _segment = text_segments[page][_i];
            var _visible = clamp(
                _remaining,
                0,
                string_length(_segment.text)
            );

            array_push(_echo_text, {
                text: string_copy(_segment.text, 1, _visible),
                color: _segment.color
            });

            _remaining -= _visible;
        }

        array_push(echoes, {
            segments: _echo_text,
            timer: 0,
            duration: echo_duration
        });
    }
}
else
{
    echo_timer = 0;
}

// Update and remove echoes.
for (var _i = array_length(echoes) - 1; _i >= 0; _i--)
{
    echoes[_i].timer++;

    if (echoes[_i].timer >= echoes[_i].duration)
    {
        array_delete(echoes, _i, 1);
    }
}