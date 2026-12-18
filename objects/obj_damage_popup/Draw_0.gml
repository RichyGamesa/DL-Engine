// obj_damage_popup Draw Event

var _scale_x = popup_scale * (2 - popup_stretch);
var _scale_y = popup_scale * (popup_stretch + popup_kill);


scr_draw_hp_number_fontbig(
    x,
    y,
    string(value),
    _scale_x,
    _scale_y,
    popup_color,
    popup_alpha
);

// Restore drawing state.
draw_set_alpha(1);
draw_set_color(c_white);