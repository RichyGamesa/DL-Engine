
/// obj_mainchara_mirror - Create Event

character = "mirror";



// --------------------------------------------------
// INITIAL SPRITE SETTINGS
// --------------------------------------------------

image_xscale = 1;
image_yscale = 1;

image_speed = 0;
image_index = 0;

_y = 0
mainchara = obj_mainchara
if instance_exists(mainchara)
{
x = mainchara.x
_y = mainchara.y;
}

