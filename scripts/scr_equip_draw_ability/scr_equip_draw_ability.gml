/// scr_equip_draw_ability(_icon, _ability, _x, _y, _icon_color, _text_color)

function scr_equip_draw_ability(_icon, _ability, _x, _y, _icon_color, _text_color)
{
    var _has_ability = _ability != " " && _ability != "";

    var _display_icon_color = _has_ability ? _icon_color : _icon_color;
    var _display_text_color = _has_ability ? _text_color : _text_color;

    draw_sprite_ext(
        _icon, 0,
        _x, _y + 8,
        2, 2, 0,
        _display_icon_color,
        1
    );

    draw_set_color(_display_text_color);

    draw_text_transformed(
        _x + 26,
        _y,
        _has_ability ? _ability : stringsetloc("(No ability.)"),
        1, 1, 0
    );

    draw_set_color(c_white);
}