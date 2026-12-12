/// obj_input_manager - Begin Step Event

var _gamepad_connected =
    global.gamepad_active
    && gamepad_is_connected(global.gamepad_id);


// --------------------------------------------------
// CONFIRM
// --------------------------------------------------

global.input_confirm_available =
    keyboard_check_pressed(global.confirm)
    || keyboard_check_pressed(vk_enter);

if (_gamepad_connected)
{
    global.input_confirm_available |=
        gamepad_button_check_pressed(
            global.gamepad_id,
            global.gamepad_confirm
        );
}


// --------------------------------------------------
// CANCEL
// --------------------------------------------------

global.input_cancel_available =
    keyboard_check_pressed(global.cancel)
    || keyboard_check_pressed(vk_shift);

if (_gamepad_connected)
{
    global.input_cancel_available |=
        gamepad_button_check_pressed(
            global.gamepad_id,
            global.gamepad_cancel
        );
}


// --------------------------------------------------
// MENU
// --------------------------------------------------

global.input_menu_available =
    keyboard_check_pressed(global.menu)
    || keyboard_check_pressed(vk_control);

if (_gamepad_connected)
{
    global.input_menu_available |=
        gamepad_button_check_pressed(
            global.gamepad_id,
            global.gamepad_menu
        );
}