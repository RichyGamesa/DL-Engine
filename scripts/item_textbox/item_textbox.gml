
/// item_textbox(_texts, _speakers, _sound)
///
/// _texts: Array of dialogue pages.
/// _speakers: Array of portrait sprites. Defaults to noone.
/// _sound: Dialogue sound. Defaults to snd_text.

function item_textbox(_texts = [""], _speakers = [noone], _sound = [snd_text])
{
    // --------------------------------------------------
    // DEFAULT ARGUMENTS
    // --------------------------------------------------

    if (argument_count < 2) _speakers = [];
    if (argument_count < 3) _sound = snd_text;

    // --------------------------------------------------
    // GET OR CREATE TEXTBOX
    // --------------------------------------------------

    var _textbox;

    if (instance_exists(oTextbox_dark))
    {
        _textbox = instance_find(oTextbox_dark, 0);
    }
    else
    {
        _textbox = instance_create_depth(x, y, -999999, oTextbox_dark);
    }

    // --------------------------------------------------
    // PREPARE DIALOGUE
    // --------------------------------------------------

    var _page_count = array_length(_texts);

    if (_page_count <= 0)
    {
        _page_count = 1;
        _texts = [""];
    }

    _textbox.text = array_create(_page_count, "");
    _textbox.speaker_sprite = array_create(_page_count, noone);

    for (var _i = 0; _i < _page_count; _i++)
    {
        _textbox.text[_i] = _texts[_i];

        if (_i < array_length(_speakers))
        {
            _textbox.speaker_sprite[_i] = _speakers[_i];
        }
    }

    // --------------------------------------------------
    // SOUND
    // --------------------------------------------------

    _textbox.txtb_sound = _sound;

    // --------------------------------------------------
    // RESET STATE
    // --------------------------------------------------

    _textbox.page = 0;
    _textbox.page_number = _page_count;

    _textbox.draw_char = 0;
    _textbox.old_draw_char = 0;

    _textbox.punctuation_timer = 0;
    _textbox.speaker_sprite_index = 0;

    _textbox.echoes = [];
    _textbox.echo_timer = 0;

    _textbox.setup = false;

    // --------------------------------------------------
    // CLOSE MENU
    // --------------------------------------------------

    if (instance_exists(obj_menu_dark))
    {
        with (obj_menu_dark) instance_destroy();
    }

    if (instance_exists(obj_soul))
    {
        with (obj_soul) instance_destroy();
    }
}
