/// scr_menu_soul_position(_x, _y)
function scr_menu_soul_position(_x, _y){
if (instance_exists(obj_soul))
{
    obj_soul.x = _x;
    obj_soul.y = _y;
}
}