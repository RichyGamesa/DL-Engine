/// scr_equip_draw_stat_labels(_x, _y, _font)

function scr_equip_draw_stat_labels(_x, _y, _font)
{
    var _face_x = _x + 135;
    var _face_y = _y + 171;

    draw_set_font(_font);
    draw_set_color(c_white);

    draw_text_transformed(_face_x - 35, _face_y + 58.2,  "Attack:  ", 1, 1.05, 0);
    draw_text_transformed(_face_x - 35, _face_y + 85.2,  "Defense: ", 1, 1.05, 0);
    draw_text_transformed(_face_x - 35, _face_y + 112.2, "Magic:   ", 1, 1.05, 0);

    draw_sprite_ext(spr_symbol_mini_sword, 0, _face_x - 60.5, _face_y + 65, 2, 2, 0, c_white, 1);
    draw_sprite_ext(spr_symbol_mini_shield, 0, _face_x - 60.5, _face_y + 92, 2, 2, 0, c_white, 1);
    draw_sprite_ext(spr_symbol_mini_mag, 0, _face_x - 60.5, _face_y + 119, 2, 2, 0, c_white, 1);
}