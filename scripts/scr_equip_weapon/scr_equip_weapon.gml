/// scr_equip_weapon(_member_name)

function scr_equip_weapon(_member_name)
{
    scr_equip_apply_stats(
        _member_name,
        "weapon",
        global.weaponattemp,
        global.weapondftemp,
        global.weaponmagtemp
    );
}