global.cutscene = true


var ox = camera_get_view_x(view_camera[0])
var oy = camera_get_view_y(view_camera[0])

if instance_exists(obj_BLACK) != true and event = 1
{
	instance_create_depth(0,0, -7, obj_BLACK)
}

if instance_exists(oTextbox_none) != true and event = 1 {
instance_create_depth(18,28,-8, oTextbox_none)
oTextbox_none.text_echo = true;
oTextbox_none.txtb_sound = snd_txtecho
oTextbox_none.can_skip = false;
oTextbox_none.text[0] = "KRIS!"
oTextbox_none.text[1] = "WAKE UP KRIS!!"
oTextbox_none.text[2] = "KRIS!"
event = 2
}

if event = 2 and instance_exists(oTextbox_none) != true {
 event = 3	
}

if event = 3 {
if !instance_exists(oTransition_room) 
{
	
     instance_create_depth(0,0,-9999,oTransition_room)
	 oTransition_room.colorfade = c_white // make the transition white
	 oTransition_room.image_alpha = 1 // make the transition white fully visible
	 oTransition_room.target_room = rm_kris_home // set the target of the transition to Kris's home
	 oTransition_room.target_x = 486.5
	 oTransition_room.target_y = 146.5
	 oTransition_room.can_move_after = false; //Lock the mainchara in place
	 
  }
}










//this is for a random FUN
global.FUN = random_range(1,60)
