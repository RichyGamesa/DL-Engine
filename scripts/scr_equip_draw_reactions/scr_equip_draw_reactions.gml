/// scr_equip_draw_reactions(_camera_x, _camera_y)

function scr_equip_draw_reactions(_camera_x, _camera_y)
{
    if (!selecting_armor && !selecting_weapon)
        return;

    if (!keyboard_check(global.confirm))
        return;

    if (instance_exists(obj_follower_suzy))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage2temp
        );
    }

    if (instance_exists(obj_follower_ralsei))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage3temp
        );
    }

    if (instance_exists(obj_follower_Toriel_dark))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage4temp
        );
    }
}