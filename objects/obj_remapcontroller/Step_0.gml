// ==================================================
// obj_remapcontroller - STEP EVENT
// ==================================================

if (!global.gamepad_active
|| !gamepad_is_connected(global.gamepad_id))
{
    exit;
}

var _buttons = [
    gp_face1, gp_face2, gp_face3, gp_face4,
    gp_padu, gp_padd, gp_padl, gp_padr,
    gp_shoulderl, gp_shoulderr,
    gp_shoulderlb, gp_shoulderrb,
    gp_stickl, gp_stickr,
    gp_select, gp_start
];


// --------------------------------------------------
// Wait until every button has been released
// --------------------------------------------------

if (waiting_for_release)
{
    var _all_released = true;

    for (var _i = 0; _i < array_length(_buttons); _i++)
    {
        if (gamepad_button_check(global.gamepad_id, _buttons[_i]))
        {
            _all_released = false;
            break;
        }
    }

    if (_all_released)
        waiting_for_release = false;

    exit;
}


// --------------------------------------------------
// Detect the newly pressed button
// --------------------------------------------------

for (var _i = 0; _i < array_length(_buttons); _i++)
{
    var _button = _buttons[_i];

    if (gamepad_button_check_pressed(global.gamepad_id, _button))
    {
        button = _button;
        break;
    }
}