//step event oTextbox_none_2

// Play text sound
if (old_draw_char != draw_char)
{
    audio_play_sound(txtb_sound, 10, false);
}

old_draw_char = draw_char;


// Spawn echoes
if (text_echo && draw_char > 0)
{
    echo_timer++;

    if (echo_timer >= echo_interval)
    {
        echo_timer = 0;

        array_push(echoes, {
            timer: 0,
            duration: echo_duration
        });
    }
}
else
{
    echo_timer = 0;
}


// Update and remove echoes
for (var i = array_length(echoes) - 1; i >= 0; i--)
{
    echoes[i].timer++;

    if (echoes[i].timer >= echoes[i].duration)
    {
        array_delete(echoes, i, 1);
    }
}