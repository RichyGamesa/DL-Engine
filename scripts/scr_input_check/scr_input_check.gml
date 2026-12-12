
/// scr_input_check(_keyboard_key, _gamepad_button)

function scr_input_check(_keyboard_key, _gamepad_button)
{
    var _keyboard_pressed = keyboard_check(_keyboard_key);
    var _gamepad_pressed = false;
    var _axis_pressed = false;

    if (global.gamepad_active
    && gamepad_is_connected(global.gamepad_id))
    {
        // Check the controller button.
        _gamepad_pressed = gamepad_button_check(
            global.gamepad_id,
            _gamepad_button
        );

        // Check the left analog stick.
        var _axis_horizontal = gamepad_axis_value(
            global.gamepad_id,
            gp_axislh
        );

        var _axis_vertical = gamepad_axis_value(
            global.gamepad_id,
            gp_axislv
        );

        var _deadzone = 0.4;

        if (_gamepad_button == global.gamepad_up)
            _axis_pressed = _axis_vertical < -_deadzone;

        else if (_gamepad_button == global.gamepad_down)
            _axis_pressed = _axis_vertical > _deadzone;

        else if (_gamepad_button == global.gamepad_left)
            _axis_pressed = _axis_horizontal < -_deadzone;

        else if (_gamepad_button == global.gamepad_right)
            _axis_pressed = _axis_horizontal > _deadzone;
    }

    // Additional keyboard shortcuts.
    if (_gamepad_button == global.gamepad_confirm)
        _keyboard_pressed = _keyboard_pressed || keyboard_check(vk_enter);

    if (_gamepad_button == global.gamepad_cancel)
        _keyboard_pressed = _keyboard_pressed || keyboard_check(vk_shift);

    if (_gamepad_button == global.gamepad_menu)
        _keyboard_pressed = _keyboard_pressed || keyboard_check(vk_control);

    return _keyboard_pressed || _gamepad_pressed || _axis_pressed;
}
