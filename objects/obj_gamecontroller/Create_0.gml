// ==================================================
// obj_gamecontroller - CREATE EVENT
// ==================================================

if (instance_number(obj_gamecontroller) > 1)
{
    instance_destroy();
    exit;
}

global.gamepad_active = false;
global.gamepad_id = 0;
global.gamepad_type = "N/A";