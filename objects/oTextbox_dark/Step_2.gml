//oTextbox_dark end step event

if (txtb_sounds != snd_text)
{
    txtb_sound[page] = txtb_sounds;
}

// Play sound whenever new characters are revealed.
if (old_draw_char != draw_char)
{
    audio_play_sound(txtb_sound[page], 10, false);
}

old_draw_char = draw_char;