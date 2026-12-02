/// scr_equip_draw_descriptions(_camera_x, _camera_y)

function scr_equip_draw_descriptions(_camera_x, _camera_y)
{
    if (selecting_weapon)
    {
        scr_weaponinfo(global.weapons[weapon_selected]);

        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            global.weapondesctemp,
            30,
            435,
            1,
            1,
            0
        );
    }
    else if (selecting_armor)
    {
        scr_armorinfo(global.armors[armor_selected]);

        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            global.armordesctemp,
            30,
            435,
            1,
            1,
            0
        );
    }
    else if (line_1 && !selecting_person)
    {
        scr_weaponinfo(weapon);

        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            global.weapondesctemp,
            30,
            435,
            1,
            1,
            0
        );
    }
    else if (line_2 && selecting_bars)
    {
        scr_armorinfo(armor_I);

        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            global.armordesctemp,
            30,
            435,
            1,
            1,
            0
        );
    }
    else if (line_3 && selecting_bars)
    {
        scr_armorinfo(armor_II);

        draw_text_ext_transformed(
            _camera_x + 35,
            _camera_y + 20,
            global.armordesctemp,
            30,
            435,
            1,
            1,
            0
        );
    }
}