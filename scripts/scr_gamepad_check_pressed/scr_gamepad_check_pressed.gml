/// scr_gamepad_check_pressed(_button)

function scr_gamepad_check_pressed(_button)
{
    if (!global.gamepad_active)
        return false;

    if (!gamepad_is_connected(global.gamepad_id))
        return false;

    return gamepad_button_check_pressed(global.gamepad_id, _button);
}