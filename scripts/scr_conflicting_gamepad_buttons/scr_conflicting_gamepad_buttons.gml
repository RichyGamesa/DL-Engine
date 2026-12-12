/// scr_conflicting_gamepad_buttons(_control_name, _new_button)

function scr_conflicting_gamepad_buttons(_control_name, _new_button)
{
    // Get the previous button assigned to this control.
    var _old_button;

    switch (_control_name)
    {
        case "down":    _old_button = global.gamepad_down;    break;
        case "right":   _old_button = global.gamepad_right;   break;
        case "up":      _old_button = global.gamepad_up;      break;
        case "left":    _old_button = global.gamepad_left;    break;
        case "confirm": _old_button = global.gamepad_confirm; break;
        case "cancel":  _old_button = global.gamepad_cancel;  break;
        case "menu":    _old_button = global.gamepad_menu;    break;
    }

    // Check whether another control already uses the new button.
    var _controls = [
        "down",
        "right",
        "up",
        "left",
        "confirm",
        "cancel",
        "menu"
    ];

    for (var _i = 0; _i < array_length(_controls); _i++)
    {
        var _other_control = _controls[_i];

        if (_other_control == _control_name)
            continue;

        var _other_button = variable_global_get(
            "gamepad_" + _other_control
        );

        if (_other_button == _new_button)
        {
            // Give the other control the previous button.
            variable_global_set(
                "gamepad_" + _other_control,
                _old_button
            );

            break;
        }
    }

    // Assign the new button to the selected control.
    variable_global_set(
        "gamepad_" + _control_name,
        _new_button
    );
}