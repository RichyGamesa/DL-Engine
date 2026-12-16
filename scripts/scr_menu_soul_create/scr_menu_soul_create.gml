
/// scr_menu_soul_create(_x, _y, _depth)

function scr_menu_soul_create(_x, _y, _depth)
{
    var _soul;

    if (instance_exists(obj_soul))
    {
        _soul = instance_find(obj_soul, 0);
    }
    else
    {
        _soul = instance_create_depth(_x, _y, _depth, obj_soul);
    }

    return _soul;
}
