
function save_gamepad_config()
{
if file_exists("keyconfig_0.ini")
file_delete("keyconfig_0.ini")

ini_open("keyconfig_0.ini")
ini_write_real("GAMEPAD","down",global.gamepad_down)
ini_write_real("GAMEPAD","right",global.gamepad_right)
ini_write_real("GAMEPAD","up",global.gamepad_up)
ini_write_real("GAMEPAD","left",global.gamepad_left)
ini_write_real("GAMEPAD","confirm",global.gamepad_confirm)
ini_write_real("GAMEPAD","cancel",global.gamepad_cancel)
ini_write_real("GAMEPAD","menu",global.gamepad_menu)  
ini_close()
}