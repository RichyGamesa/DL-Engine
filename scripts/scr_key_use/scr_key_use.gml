function scr_key_use(argument0)
{

if (argument0 == "Cell Phone")
{
    var _sound_instance = audio_play_sound(snd_smile, 8, false);

    instance_destroy(obj_soul);
    instance_destroy(obj_menu_dark);

    draw_set_color(c_white);

    var _textbox = instance_create_depth(0, 0, -999999, oTextbox_dark);

    _textbox.text[0] = "* You tried calling on your cellphone.";
    _textbox.text[1] = "* Nothing but garbage noise.";
    _textbox.audio_stop = _sound_instance;
}

if argument0 == "Starwalker"
{
   scr_sound_play(snd_cantselect)
}
if argument0 == "Lancer"
{
 scr_sound_play(snd_splat)
}
if argument0 == "Rouxls Kaard"
{
   scr_sound_play(snd_cantselect)
}
if argument0 == "object"
{
	scr_sound_play(snd_doorclose)
	//the sound could be anything you want
}

//this are the various things that happen when you press Z or ENTER on the object
}