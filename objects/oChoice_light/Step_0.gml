//Setup
if scr_input_check(global.left, global.gamepad_left){
current_button = 1;	
}
if scr_input_check(global.right, global.gamepad_right){
current_button = 2;	
}
if scr_input_check(global.up, global.gamepad_up) and impossible3 != false{
current_button = 3;	
}
if scr_input_check(global.down, global.gamepad_down)and impossible4 != false{
current_button = 4;	
}
	
	if choices != 4
	{
		if choices = 3 {text[3] = " "; impossible4 = true}
		if choices = 2 {text[3] = " "; text[2] = " ";impossible3 = true;impossible4 = true}
	}
	
	
if impossible3 = true {impossible4 = true}


