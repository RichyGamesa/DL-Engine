/// scr_equip_draw_reactions(_camera_x, _camera_y)

function scr_equip_draw_reactions(_camera_x, _camera_y)
{
	
    if (!selecting_armor && !selecting_weapon)
        return;

    if (!scr_input_check(global.confirm, global.gamepad_confirm))
        return;

    // Susie
    if (scr_is_member_active("Susie"))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage2temp
        );
    }

    // Ralsei
    if (scr_is_member_active("Ralsei"))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage3temp
        );
    }

    // Toriel
    if (scr_is_member_active("Toriel"))
    {
        draw_text(
            member_bar_x + 10,
            member_bar_y + 30,
            amessage4temp
        );
    }
}