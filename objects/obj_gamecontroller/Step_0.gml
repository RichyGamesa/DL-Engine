// ==================================================
// obj_gamecontroller - STEP EVENT
// ==================================================

var _found_controller = false;

for (var _controller_index = 0;
     _controller_index < gamepad_get_device_count();
     _controller_index++)
{
    if (gamepad_is_connected(_controller_index))
    {
        global.gamepad_id = _controller_index;
        global.gamepad_active = true;

        global.gamepad_type = gamepad_get_description(_controller_index);

        _found_controller = true;
        break;
    }
}

if (!_found_controller)
{
    global.gamepad_active = false;
    global.gamepad_type = "N/A";
}