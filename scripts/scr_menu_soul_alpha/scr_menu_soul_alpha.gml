
/// scr_menu_soul_alpha(_alpha)

function scr_menu_soul_alpha(_alpha)
{
    if (instance_exists(obj_soul))
    {
        obj_soul.image_alpha = _alpha;
    }
}
