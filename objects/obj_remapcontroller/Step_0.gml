// ==================================================
// obj_remapcontroller - STEP EVENT
// ==================================================

if (!global.gamepad_active)
    exit;

var _buttons = [
    gp_face1,
    gp_face2,
    gp_face3,
    gp_face4,

    gp_padu,
    gp_padd,
    gp_padl,
    gp_padr,

    gp_shoulderl,
    gp_shoulderr,
    gp_shoulderlb,
    gp_shoulderrb,

    gp_stickl,
    gp_stickr,

    gp_select,
    gp_start
];

for (var _button_index = 0; _button_index < array_length(_buttons); _button_index++)
{
    var _button = _buttons[_button_index];

    if (gamepad_button_check_pressed(global.gamepad_id, _button))
    {
        button = _button;
        break;
    }
}