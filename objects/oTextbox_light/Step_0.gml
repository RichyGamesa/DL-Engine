////oTextbox_light step event

if (txtb_sounds != snd_text)
{
    txtb_sound[page] = txtb_sounds;
}

if (old_draw_char != draw_char)
{
    audio_play_sound(txtb_sound[page], 10, false);
}

image_speed = 2;

if (audio_stop != noone)
{
    if (audio_is_playing(audio_stop))
    {
        skippable = false;
    }
    else
    {
        skippable = true;
    }
}

old_draw_char = draw_char;

// Spawn text echoes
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
        var _remaining = draw_char;

        for (var _i = 0; _i < array_length(text_segments[page]); _i++)
        {
            var _segment = text_segments[page][_i];
            var _visible = clamp(_remaining, 0, string_length(_segment.text));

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

// Update existing echoes
for (var _i = array_length(echoes) - 1; _i >= 0; _i--)
{
    echoes[_i].timer++;

    if (echoes[_i].timer >= echoes[_i].duration)
    {
        array_delete(echoes, _i, 1);
    }
}
