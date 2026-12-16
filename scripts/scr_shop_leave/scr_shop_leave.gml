
/// scr_shop_leave()

function scr_shop_leave()
{
    if (instance_exists(oWarp))
    {
        return;
    }

    var _warp = instance_create_depth(
        obj_mainchara.x,
        obj_mainchara.y,
        obj_mainchara.depth,
        oWarp
    );

    if (shop_config.exit.use_saved_position)
    {
        _warp.target_room = global.last_room;
        _warp.target_x = global.last_x;
        _warp.target_y = global.last_y;

        obj_mainchara.depth = global.last_depth;
    }
    else
    {
        _warp.target_room = shop_config.exit.room;
        _warp.target_x = shop_config.exit.x;
        _warp.target_y = shop_config.exit.y;
    }

    audio_stop_all();
}
