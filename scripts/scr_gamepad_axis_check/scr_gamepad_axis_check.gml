/// scr_gamepad_axis_check(_direction)

function scr_gamepad_axis_check(_direction)
{
    if (!global.gamepad_active)
        return false;

    if (!gamepad_is_connected(global.gamepad_id))
        return false;

    var _axis_value = 0.4;

    switch (_direction)
    {
        case 0: // DOWN
            return gamepad_axis_value(global.gamepad_id, gp_axislv) >= _axis_value;

        case 1: // RIGHT
            return gamepad_axis_value(global.gamepad_id, gp_axislh) >= _axis_value;

        case 2: // UP
            return gamepad_axis_value(global.gamepad_id, gp_axislv) <= -_axis_value;

        case 3: // LEFT
            return gamepad_axis_value(global.gamepad_id, gp_axislh) <= -_axis_value;
    }

    return false;
}