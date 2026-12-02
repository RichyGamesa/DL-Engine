/// scr_equip_draw_stat_labels(_x, _y, _font)

function scr_equip_draw_stat_labels(_x, _y, _font)
{
    var _face_x = _x + 160;
    var _face_y = _y + 169;

    draw_set_font(_font);
    draw_set_color(c_white);

    draw_text_transformed(_face_x - 35, _face_y + 58,  "Attack:  ", 1.05, 1.05, 0);
    draw_text_transformed(_face_x - 35, _face_y + 82,  "Defense: ", 1.05, 1.05, 0);
    draw_text_transformed(_face_x - 35, _face_y + 105, "Magic:   ", 1.05, 1.05, 0);

    draw_sprite_ext(spr_symbol_mini_sword, 0, _face_x - 55, _face_y + 58, 1.9, 1.9, 0, c_white, 1);
    draw_sprite_ext(spr_symbol_mini_shield, 0, _face_x - 55, _face_y + 82, 1.9, 1.9, 0, c_white, 1);
    draw_sprite_ext(spr_symbol_mini_mag, 0, _face_x - 55, _face_y + 105, 1.9, 1.9, 0, c_white, 1);
}