
/// scr_input_check_pressed(_keyboard_key, _gamepad_button)

function scr_input_check_pressed(_keyboard_key, _gamepad_button)
{
    // --------------------------------------------------
    // CONSUMABLE INPUTS
    // --------------------------------------------------

    var _consumable_pressed = false;

    if (_gamepad_button == global.gamepad_confirm)
    {
        if (global.input_confirm_available)
        {
            global.input_confirm_available = false;
            _consumable_pressed = true;
        }
    }
    else if (_gamepad_button == global.gamepad_cancel)
    {
        if (global.input_cancel_available)
        {
            global.input_cancel_available = false;
            _consumable_pressed = true;
        }
    }
    else if (_gamepad_button == global.gamepad_menu)
    {
        if (global.input_menu_available)
        {
            global.input_menu_available = false;
            _consumable_pressed = true;
        }
    }


    // --------------------------------------------------
    // KEYBOARD INPUT
    // --------------------------------------------------

    var _keyboard_pressed = keyboard_check_pressed(_keyboard_key);

    if (_keyboard_key == global.confirm)
        _keyboard_pressed = _keyboard_pressed || keyboard_check_pressed(vk_enter);

    if (_keyboard_key == global.cancel)
        _keyboard_pressed = _keyboard_pressed || keyboard_check_pressed(vk_shift);

    if (_keyboard_key == global.menu)
        _keyboard_pressed = _keyboard_pressed || keyboard_check_pressed(vk_control);


    // --------------------------------------------------
    // GAMEPAD BUTTON INPUT
    // --------------------------------------------------

    var _gamepad_pressed = false;

    // The input manager handles confirm, cancel and menu.
    // Other buttons are checked directly.
    if (
        _gamepad_button != global.gamepad_confirm
        && _gamepad_button != global.gamepad_cancel
        && _gamepad_button != global.gamepad_menu
    )
    {
        if (global.gamepad_active && gamepad_is_connected(global.gamepad_id))
        {
            _gamepad_pressed = gamepad_button_check_pressed(
                global.gamepad_id,
                _gamepad_button
            );
        }
    }


    // --------------------------------------------------
    // ANALOG STICK INPUT
    // --------------------------------------------------

    static _axis_was_pressed = [false, false, false, false];
    static _axis_just_pressed = [false, false, false, false];
    static _last_frame = -1;

    var _axis_pressed = false;

    if (current_time != _last_frame)
    {
        _last_frame = current_time;

        var _horizontal = 0;
        var _vertical = 0;

        var _connected = global.gamepad_active
            && gamepad_is_connected(global.gamepad_id);

        if (_connected)
        {
            _horizontal = gamepad_axis_value(
                global.gamepad_id, gp_axislh
            );

            _vertical = gamepad_axis_value(
                global.gamepad_id, gp_axislv
            );
        }

        var _deadzone = 0.4;

        var _axis_current = [
            _connected && _vertical < -_deadzone,
            _connected && _vertical > _deadzone,
            _connected && _horizontal < -_deadzone,
            _connected && _horizontal > _deadzone
        ];

        for (var _i = 0; _i < 4; _i++)
        {
            _axis_just_pressed[_i] =
                _axis_current[_i] && !_axis_was_pressed[_i];

            _axis_was_pressed[_i] = _axis_current[_i];
        }
    }

    if (_gamepad_button == global.gamepad_up)
        _axis_pressed = _axis_just_pressed[0];

    else if (_gamepad_button == global.gamepad_down)
        _axis_pressed = _axis_just_pressed[1];

    else if (_gamepad_button == global.gamepad_left)
        _axis_pressed = _axis_just_pressed[2];

    else if (_gamepad_button == global.gamepad_right)
        _axis_pressed = _axis_just_pressed[3];


    // --------------------------------------------------
    // RETURN INPUT
    // --------------------------------------------------

    return (
        _keyboard_pressed
        || _consumable_pressed
        || _gamepad_pressed
        || _axis_pressed
    );
}
