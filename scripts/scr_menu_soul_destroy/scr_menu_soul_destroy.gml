/// scr_menu_soul_destroy()
function scr_menu_soul_destroy(){
if (instance_exists(obj_soul))
{
    with (obj_soul)
    {
        instance_destroy();
    }
}
}