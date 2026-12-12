//create event oTextbix_none_2
textbox_width = 300;
textbox_height = 107;
border = 20;
line_sep = 15;
line_width = 230;
txtb_sprite = sTextbox_none;
txtb_image = 0;
txtb_image_spd = 0;
txtb_sound = snd_text;


//the text
page = 0;
page_number = 0;
text[0] = "text";

text_lenght[0] = string_length(text[0]);
draw_char = 0;
old_draw_char = 0;
text_speed = 1;

setup = false;

speaker_sprite[0] = noone;


text_echo = false;

echoes = [];
echo_timer = 0;

echo_interval = 3; // Frames between new echoes
echo_duration = 24;
echo_distance = 14;
echo_max_alpha = 0.3;

can_skip = true;