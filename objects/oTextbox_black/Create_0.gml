textbox_width = 300;
textbox_height = 107;
border = 20;
line_sep = 15;
line_width = 230;
txtb_sprite = sTextbox_black;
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

can_skip = true;