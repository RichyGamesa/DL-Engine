/// scr_input_check_pressed(_keyboard_key, _gamepad_button)

function scr_input_check_pressed(_keyboard_key, _gamepad_button)
{
    var _keyboard_pressed = keyboard_check_pressed(_keyboard_key);

    var _gamepad_pressed = false;

    if (global.gamepad_active
    && gamepad_is_connected(global.gamepad_id))
    {
        _gamepad_pressed = gamepad_button_check_pressed(
            global.gamepad_id,
            _gamepad_button
        );
    }

    return _keyboard_pressed || _gamepad_pressed;
}