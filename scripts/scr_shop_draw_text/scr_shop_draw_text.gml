/// scr_shop_draw_text(_x, _y, _text, _disabled)

function scr_shop_draw_text(_x, _y, _text, _disabled = false)
{
    scr_draw_darkworld_character_text(
        _x,
        _y,
        _text,
        shop_text_foreground_top,
        shop_text_foreground_bottom,
        shop_text_background_top,
        shop_text_background_bottom,
        _disabled
    );
}