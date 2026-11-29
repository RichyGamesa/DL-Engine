/// scr_menu_soul_create(_x, _y, _depth)
function scr_menu_soul_create(_x, _y, _depth){
if (!instance_exists(obj_soul))
{
    instance_create_depth(_x, _y, _depth, obj_soul);
}
}